/* =====================================================================
 *  rain_sensor.c - 빗물감지센서 모듈 구현
 * ---------------------------------------------------------------------
 *  GPIO 채널2의 DO 1비트를 읽어 high/low 판별.
 *  로그는 xil_printf -> STDOUT(debug_uart) -> PC ComPortMaster
 * ===================================================================== */
#include "xgpio.h"
#include "xil_printf.h"
#include "rain_sensor.h"

/* 이전 상태 저장 (상태 변화 감지용) */
static u32 prev_rain = 0xFF;   // 처음엔 강제로 출력되게

/* ---------------------------------------------------------------------
 *  센서 채널을 입력으로 설정
 * ------------------------------------------------------------------- */
void rain_sensor_init(XGpio *gpio)
{
    XGpio_SetDataDirection(gpio, GPIO_RAIN_CH, 0x00000001);  // 1=입력
}

/* ---------------------------------------------------------------------
 *  센서 DO 값 읽기 (평상시 1, 감지시 0)
 * ------------------------------------------------------------------- */
u32 rain_sensor_read(XGpio *gpio)
{
    return XGpio_DiscreteRead(gpio, GPIO_RAIN_CH) & 0x01;
}

/* ---------------------------------------------------------------------
 *  상태 변화 확인
 *  - 상태가 바뀌면 로그 출력하고 현재 상태(0/1) 반환
 *  - 안 바뀌었으면 -1 반환 (아무 일 없음)
 * ------------------------------------------------------------------- */
int rain_sensor_check(XGpio *gpio)
{
    u32 rain = rain_sensor_read(gpio);

    if (rain != prev_rain) {
        if (rain == RAIN_DETECTED) {
            xil_printf(">>> RAIN DETECTED! (DO=L)\r\n");
        } else {
            xil_printf(">>> Dry (DO=H)\r\n");
        }
        prev_rain = rain;
        return (int)rain;   // 바뀐 상태 반환
    }
    return -1;   // 변화 없음
}
