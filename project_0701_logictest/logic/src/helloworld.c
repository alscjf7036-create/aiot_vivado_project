/* =====================================================================
 *  스마트 빗물받이 - Basys3(MicroBlaze) 메인
 * ---------------------------------------------------------------------
 *  [모듈 구조]
 *   - protocol.c/.h   : UART 통신 (프레임/체크섬/이벤트)
 *   - rain_sensor.c/.h: 빗물센서 (읽기/판별)
 *   - actuator.c/.h   : 액추에이터 (지금 LED 흉내, 나중 TB6612)
 *
 *  [동작 흐름]
 *   빗물센서 감지 -> 액추에이터 동작 + ESP로 이벤트 전송
 *                 -> ESP가 MQTT 발행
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
#define GPIO_ID       XPAR_AXI_GPIO_0_DEVICE_ID      // GPIO (LED + 센서 + 액추에이터)
#define GPIO_LED_CH   1                              // 채널1 = LED/액추에이터 (출력)

/* ----- 인스턴스 (protocol.c, actuator.c 등에서 extern 공유) ----- */
XUartLite UartPC;
XUartLite UartESP;
XGpio     Gpio;

int main(void)
{
    /* UART 2개 초기화 */
    XUartLite_Initialize(&UartPC,  UART_PC_ID);
    XUartLite_Initialize(&UartESP, UART_ESP_ID);

    /* GPIO 초기화 */
    XGpio_Initialize(&Gpio, GPIO_ID);
    XGpio_SetDataDirection(&Gpio, GPIO_LED_CH, 0x00000000);  // 채널1 전부 출력

    /* 모듈 초기화 */
    rain_sensor_init(&Gpio);   // 센서 채널(2) 입력 설정
    actuator_init(&Gpio);      // 액추에이터 닫힘 상태로 시작

    xil_printf("=== Basys3 Smart Drain Ready ===\r\n");
    xil_printf("UART(ESP) + Rain sensor + Actuator\r\n");

    /* 수신 버퍼 */
    uint8_t frame[PROTOCOL_BUFFER_SIZE];
    uint8_t byte;
    int idx = 0;

    while (1) {
        /* ===== 1) ESP UART 수신 (명령 처리) ===== */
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

        /* ===== 2) 빗물센서 확인 -> 액추에이터 + ESP 이벤트 ===== */
        int rain_state = rain_sensor_check(&Gpio);

        if (rain_state == RAIN_DETECTED) {          /* 비 오기 시작 */
            actuator_open(&Gpio);                    /* 덮개 열기 */
            send_event(ADDR_RAIN, 0x01);             /* ESP로 "비옴" */
            send_event(ADDR_ACTUATOR, 0x01);         /* ESP로 "열림" */
        }
        else if (rain_state == RAIN_DRY) {           /* 비 그침(마름) */
            actuator_close(&Gpio);                   /* 덮개 닫기 */
            send_event(ADDR_RAIN, 0x00);             /* ESP로 "그침" */
            send_event(ADDR_ACTUATOR, 0x00);         /* ESP로 "닫힘" */
        }
    }

    return 0;
}
