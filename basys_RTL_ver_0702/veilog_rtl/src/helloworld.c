/* =====================================================================
 *  스마트 빗물받이 - Basys3(MicroBlaze) 메인  [FSM 버전]
 * ---------------------------------------------------------------------
 *  [모듈 구조]
 *   - protocol.c/.h   : UART 통신 (프레임/체크섬/이벤트)  <- 그대로
 *   - rain_sensor.c/.h: 빗물센서 (읽기/판별)              <- 그대로
 *   - actuator.c/.h   : FSM 상태 읽기 (제어는 하드웨어가)  <- 간소화
 *
 *  [역할 분담 - 이번 버전의 핵심]
 *   덮개 개폐 제어 = fsm_cover.v (Verilog RTL, 하드웨어가 직접)
 *   MicroBlaze(C) = 상태 감시 + ESP 통신만
 *
 *  [동작 흐름]
 *   빗물센서 -> (하드웨어 FSM이 알아서 덮개 개폐)
 *   C는 비 상태/덮개 상태 "변화를 감지"해서 ESP로 이벤트 전송
 *
 *  [UART 2개]
 *   - esp_uart   (uartlite_1, Pmod A14/A16) : ESP 통신
 *   - debug_uart (uartlite_0, 보드 USB)     : PC 로그 (STDOUT)
 * ===================================================================== */
#include "xparameters.h"
#include "xuartlite.h"
#include "xgpio.h"
#include "xil_printf.h"
#include "protocol.h"
#include "rain_sensor.h"
#include "actuator.h"

/* ----- 장치 ID (xparameters.h 와 일치) ----- */
#define UART_PC_ID    XPAR_AXI_UARTLITE_0_DEVICE_ID  // PC 디버그
#define UART_ESP_ID   XPAR_AXI_UARTLITE_1_DEVICE_ID  // ESP 통신
#define GPIO_ID       XPAR_AXI_GPIO_0_DEVICE_ID      // GPIO0 (LED출력 + 센서입력)
#define GPIO_FSM_ID   XPAR_AXI_GPIO_1_DEVICE_ID      // GPIO1 (FSM 상태 읽기)
#define GPIO_LED_CH   1                              // GPIO0 채널1 = LED (출력)

/* ----- 인스턴스 (protocol.c 등에서 extern 공유) ----- */
XUartLite UartPC;
XUartLite UartESP;
XGpio     Gpio;      // axi_gpio_0 : LED + 빗물센서
XGpio     GpioFsm;   // axi_gpio_1 : FSM state_out 읽기

int main(void)
{
    /* UART 2개 초기화 */
    XUartLite_Initialize(&UartPC,  UART_PC_ID);
    XUartLite_Initialize(&UartESP, UART_ESP_ID);

    /* GPIO 초기화 */
    XGpio_Initialize(&Gpio, GPIO_ID);
    XGpio_SetDataDirection(&Gpio, GPIO_LED_CH, 0x00000000); // 채널1 LED 출력

    /* 모듈 초기화 */
    rain_sensor_init(&Gpio);      /* 센서 채널(2) 입력 설정  - 그대로 */
    actuator_init(&GpioFsm);      /* FSM 상태 GPIO 초기화    - 새 방식 */

    xil_printf("=== Basys3 Smart Drain Ready (HW FSM) ===\r\n");
    xil_printf("Cover control = Verilog FSM / C = monitor+comm\r\n");

    /* 수신 버퍼 */
    uint8_t frame[PROTOCOL_BUFFER_SIZE];
    uint8_t byte;
    int idx = 0;

    /* 상태 변화 감지용 (0xFF = 아직 모름 -> 첫 루프에 현재값 전송됨) */
    uint8_t prev_open = 0xFF;

    while (1) {
        /* ===== 1) ESP UART 수신 (명령 처리) - 그대로 ===== */
        if (XUartLite_Recv(&UartESP, &byte, 1) > 0) {
            xil_printf("Recv: 0x%02X\r\n", byte);
            if (byte == '$') {
                idx = 0;
            }
            if (idx < PROTOCOL_BUFFER_SIZE) {
                frame[idx++] = byte;
            }
            if (byte == '\n') {
                xil_printf("End of frame, processing...\r\n");
                process_packet(frame, idx);
                idx = 0;
            }
        }

        /* ===== 2) 빗물센서 -> ESP 이벤트 (0x10) - 거의 그대로 =====
         *  주의: 이제 actuator_open/close 호출 없음!
         *        덮개는 하드웨어 FSM이 알아서 움직임             */
        int rain_state = rain_sensor_check(&Gpio);
        if (rain_state == RAIN_DETECTED) {           /* 비 오기 시작 */
            send_event(ADDR_RAIN, 0x01);             /* ESP로 "비옴" */
        }
        else if (rain_state == RAIN_DRY) {           /* 비 그침 */
            send_event(ADDR_RAIN, 0x00);             /* ESP로 "그침" */
        }

        /* ===== 3) FSM 덮개 상태 -> ESP 이벤트 (0x11) + LED 표시 ===== */
                uint8_t s = actuator_get_state();
                uint8_t open_now = (s == COVER_OPEN) ? 1 : 0;

                /* LED 표시: LED0 = 열림완료, LED1 = 이동중(OPENING/CLOSING) */
                uint8_t moving = (s == COVER_OPENING || s == COVER_CLOSING) ? 1 : 0;
                XGpio_DiscreteWrite(&Gpio, GPIO_LED_CH, (moving << 1) | open_now);

                if (open_now != prev_open) {
                    send_event(ADDR_ACTUATOR, open_now);
                    xil_printf("Cover state: %d (fsm=%d)\r\n", open_now, s);
                    prev_open = open_now;
                }
    }
    return 0;
}
