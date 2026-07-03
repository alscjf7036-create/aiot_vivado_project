#include "protocol.h"
#include "xuartlite.h"
#include "xgpio.h"
#include "xil_printf.h"

// 전역 변수 (레지스터 흉내: 받은 데이터 저장용)
static int32_t g_device_registers[16] = {0};

// main 에서 선언된 인스턴스 참조 (extern)
extern XUartLite UartESP;   // ESP 통신
extern XGpio     Gpio;      // GPIO (LED + 액추에이터)

// ---------------------------------------------------------------------
//  체크섬 계산 (단순 합산)
// ---------------------------------------------------------------------
uint8_t calculate_checksum(const uint8_t *buffer, uint8_t length) {
    uint8_t sum = 0;
    for (uint8_t i = 0; i < length; i++) sum += buffer[i];
    return sum;
}

// ---------------------------------------------------------------------
//  응답/프레임 전송 (7바이트)
// ---------------------------------------------------------------------
void send_response(uint8_t slave_id, uint8_t cmd, uint8_t addr, uint8_t data) {
    uint8_t response[FRAME_LEN_W];
    response[0] = '$';
    response[1] = slave_id;
    response[2] = cmd;
    response[3] = addr;
    response[4] = data;
    response[5] = calculate_checksum(&response[1], 4);
    response[6] = '\n';

    // XUartLite 블로킹 전송
    for (int i = 0; i < FRAME_LEN_W; i++) {
        XUartLite_Send(&UartESP, &response[i], 1);
    }
}

// ---------------------------------------------------------------------
//  받은 패킷 처리 (ESP -> Basys 명령)
// ---------------------------------------------------------------------
void process_packet(const uint8_t *buffer, uint8_t length) {
    if (length < FRAME_LEN_R || buffer[1] != MY_SLAVE_ID) return;
    uint8_t cmd  = buffer[2];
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
        // [주의] 채널1은 LED(bit0,1) + 액추에이터(bit2,3,4) 공용.
        //   ESP 명령이 LED를 덮어쓰면 센서/액추에이터 LED와 충돌하므로
        //   지금은 주석 처리 (센서->액추에이터 LED만 깨끗이 확인).
        //   나중에 실제 통합 시 LED 비트만 건드리도록 조정 후 되살리기.
        // XGpio_DiscreteWrite(&Gpio, 1, data);
        xil_printf("Cmd:W, Addr:0x%02X, Data:0x%02X\r\n", addr, data);
        send_response(MY_SLAVE_ID, cmd, addr, data);
    } else if (cmd == 'R') {
        uint8_t data = (addr < 16) ? g_device_registers[addr] : 0;
        send_response(MY_SLAVE_ID, cmd, addr, data);
    }
}

// ---------------------------------------------------------------------
//  이벤트 전송 (Basys -> ESP, 센서/액추에이터 상태 알림)
// ---------------------------------------------------------------------
void send_event(uint8_t addr, uint8_t data) {
    send_response(MY_SLAVE_ID, 'W', addr, data);   // 같은 프레임 구조 재활용
    xil_printf("[EVENT->ESP] Addr:0x%02X Data:0x%02X\r\n", addr, data);
}
