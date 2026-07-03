#include "protocol.h"
#include "xuartlite.h"
#include "xgpio.h"
#include "xil_printf.h"

// 전역 변수 선언
static int32_t g_device_registers[16] = {0};
extern XUartLite UartESP; // main.c에서 선언된 객체 참조
extern XGpio Gpio;        // main.c에서 선언된 객체 참조

// 체크섬 계산 함수 (기존 로직 유지)
uint8_t calculate_checksum(const uint8_t *buffer, uint8_t length) {
    uint8_t sum = 0;
    for (uint8_t i = 0; i < length; i++) sum += buffer[i];
    return sum;
}

// 응답 전송 함수
void send_response(uint8_t slave_id, uint8_t cmd, uint8_t addr, uint8_t data) {
    uint8_t response[FRAME_LEN_W];
    response[0] = '$';
    response[1] = slave_id;
    response[2] = cmd;
    response[3] = addr;
    response[4] = data;
    response[5] = calculate_checksum(&response[1], 4);
    response[6] = '\n';

    // XUartLite는 블로킹 전송 함수 사용
    for(int i = 0; i < FRAME_LEN_W; i++) {
        XUartLite_Send(&UartESP, &response[i], 1);
    }
}

// 패킷 처리 로직
void process_packet(const uint8_t *buffer, uint8_t length) {
    if (length < FRAME_LEN_R || buffer[1] != MY_SLAVE_ID) return;

    uint8_t cmd = buffer[2];
    uint8_t addr = buffer[3];
    uint8_t data_len_for_checksum = (cmd == 'W') ? 4 : 3;

    // 체크섬 검증
    if (buffer[data_len_for_checksum + 1] != calculate_checksum(&buffer[1], data_len_for_checksum)) {
        xil_printf("Checksum Error!\r\n");
        return;
    }

    if (cmd == 'W') {
        uint8_t data = buffer[4];
        g_device_registers[addr] = data;

        // Basys3 GPIO 출력 실행
        XGpio_DiscreteWrite(&Gpio, 1, data);
        xil_printf("Cmd:W, Addr:0x%02X, Data:0x%02X\r\n", addr, data);

        send_response(MY_SLAVE_ID, cmd, addr, data);
    } else if (cmd == 'R') {
        uint8_t data = (addr < 16) ? g_device_registers[addr] : 0;
        send_response(MY_SLAVE_ID, cmd, addr, data);
    }
}
