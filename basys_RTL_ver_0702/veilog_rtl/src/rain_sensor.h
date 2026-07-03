/* =====================================================================
 *  rain_sensor.h - 빗물감지센서 모듈 (NS-RSM/FC-37, 디지털 DO)
 * ---------------------------------------------------------------------
 *  센서 DO(TTL) : 평상시 H(1), 물 감지시 L(0)
 *  Basys 연결   : Pmod JB 3번(B15) -> AXI GPIO 채널2 (입력)
 *  ※ 셀프메이드 전극센서로 교체 시 이 파일만 수정하면 됨
 * ===================================================================== */
#ifndef RAIN_SENSOR_H
#define RAIN_SENSOR_H

#include "xgpio.h"

/* GPIO 채널 (AXI GPIO 채널2 = 센서 입력) */
#define GPIO_RAIN_CH   2

/* 센서 상태 */
#define RAIN_DETECTED  0   // 물 감지 (DO=L)
#define RAIN_DRY       1   // 평상시  (DO=H)

/* ----- 공개 함수 ----- */
void rain_sensor_init(XGpio *gpio);      // 센서 채널 입력 설정
u32  rain_sensor_read(XGpio *gpio);      // 현재 DO 값 읽기 (0/1)
int  rain_sensor_check(XGpio *gpio);     // 상태 바뀌면 로그+반환, 아니면 -1

#endif // RAIN_SENSOR_H
