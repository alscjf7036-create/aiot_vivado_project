//slave 없는 기본동작 코드
/*#include "xparameters.h"
#include "xuartlite.h"
#include "xil_printf.h"
#include "xgpio.h"

// 장치 ID (xparameters.h에서 정의된 이름 확인 필요)
#define UART_PC_ID    XPAR_AXI_UARTLITE_0_DEVICE_ID  // PC 연결
#define UART_ESP_ID   XPAR_AXI_UARTLITE_1_DEVICE_ID  // ESP32 연결
#define GPIO_ID       XPAR_AXI_GPIO_0_DEVICE_ID      // LED 제어용

XUartLite UartPC;
XUartLite UartESP;
XGpio Gpio;

int main() {
    u8 recv_data;

    // 1. 초기화
    XUartLite_Initialize(&UartPC, UART_PC_ID);
    XUartLite_Initialize(&UartESP, UART_ESP_ID);
    XGpio_Initialize(&Gpio, GPIO_ID);

    // LED 핀을 출력으로 설정 (Bit 0번 예시)
    XGpio_SetDataDirection(&Gpio, 1, 0x00000000);

    xil_printf("--- Basys3 UART Bridge Ready ---\r\n");

    while (1) {
        // 2. ESP32(UART1)로부터 데이터 수신 시도
        // 1바이트를 읽을 때까지 기다리지 않고(Non-blocking), 수신된 게 있으면 읽음
        if (XUartLite_Recv(&UartESP, &recv_data, 1) > 0) {

            // PC 터미널로 수신 데이터 출력
            xil_printf("ESP32(0) sent: 0x%02X\r\n", recv_data);

            // 3. 수신값에 따른 Basys3 동작 (테스트 로직)
            if (recv_data == 0x01) {
                xil_printf("-> Motor Command Received!\r\n");
                XGpio_DiscreteWrite(&Gpio, 1, 0x01); // LED 0번 ON
            }
            else if (recv_data == 0x02) {
                xil_printf("-> LED Command Received!\r\n");
                XGpio_DiscreteWrite(&Gpio, 1, 0x02); // LED 1번 ON
            }
        }
    }

    return 0;
}*/
#include "xparameters.h"
#include "xuartlite.h"
#include "xgpio.h"
#include "xil_printf.h"
#include "protocol.h"

// 장치 ID 설정 (xparameters.h와 일치해야 함)
#define UART_PC_ID    XPAR_AXI_UARTLITE_0_DEVICE_ID  // PC 연결
#define UART_ESP_ID   XPAR_AXI_UARTLITE_1_DEVICE_ID  // ESP32 연결
#define GPIO_ID       XPAR_AXI_GPIO_0_DEVICE_ID      // LED 제어용


XUartLite UartPC;
XUartLite UartESP;
XGpio Gpio;

int main() {

	XUartLite_Initialize(&UartPC, UART_PC_ID);
    XUartLite_Initialize(&UartESP, UART_ESP_ID);

    XGpio_Initialize(&Gpio, GPIO_ID);
    XGpio_SetDataDirection(&Gpio, 1, 0x00000000);

    uint8_t frame[16];
    uint8_t byte;
    int idx = 0;

    xil_printf("--- Basys3 Debug Mode Ready ---\r\n");
    xil_printf("Waiting for ESP32 data...\r\n");

    while(1) {

    	// 1바이트 수신 시도
        if (XUartLite_Recv(&UartESP, &byte, 1) > 0) {

            // [디버깅] 들어온 모든 데이터를 터미널에 실시간 출력
            xil_printf("Recv: 0x%02X\r\n", byte);

            // '$'가 들어오면 새로운 프레임 시작
            if (byte == '$') {
                idx = 0;
            }

            if (idx < 16) {
                frame[idx++] = byte;
            }

            // '\n'이 들어오면 패킷 처리 함수 호출
            if (byte == '\n') {
                xil_printf("End of frame found, processing...\r\n");
                process_packet(frame, idx);
                idx = 0;
            }
        }
    }
    return 0;
}
