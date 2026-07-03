/* =====================================================================
 *  actuator.h - 액추에이터(덮개) 제어 모듈
 * ---------------------------------------------------------------------
 *  [지금] 실물 액추에이터 대신 LED로 흉내 (뼈대)
 *  [나중] TB6612FNG + 리니어 액추에이터
 *         -> actuator.c 의 함수 "안"만 교체하면 됨
 *         -> hello.c, Vivado 는 안 바꿔도 됨!
 *
 *  GPIO 채널1 (출력) 비트 배정:
 *    bit 0,1 = LED (온보드, 지금 흉내용)
 *    bit 2   = AIN1  (TB6612 방향1)   ← Vivado/XDC 이미 준비됨
 *    bit 3   = AIN2  (TB6612 방향2)
 *    bit 4   = PWMA  (TB6612 구동)
 * ===================================================================== */
#ifndef ACTUATOR_H
#define ACTUATOR_H

#include "xgpio.h"

/* GPIO 채널 (LED/액추에이터 공용 출력 채널) */
#define GPIO_ACT_CH        1

/* ----- 지금: LED 흉내용 비트 ----- */
#define ACT_LED_BIT        0x01   // bit0 = 액추에이터 상태 표시 LED

/* ----- 나중: TB6612 제어 비트 (미리 정의만) ----- */
#define TB_AIN1            0x04   // bit2
#define TB_AIN2            0x08   // bit3
#define TB_PWMA            0x10   // bit4

/* 액추에이터 상태 */
#define ACTUATOR_CLOSED    0
#define ACTUATOR_OPEN      1

/* ----- 공개 함수 (이 인터페이스는 안 바뀜) ----- */
void actuator_init(XGpio *gpio);    // 초기화 (닫힘 상태)
void actuator_open(XGpio *gpio);    // 덮개 열기
void actuator_close(XGpio *gpio);   // 덮개 닫기

#endif // ACTUATOR_H
