/* =====================================================================
 *  actuator.h - 덮개 상태 인터페이스 [FSM 버전]
 *  제어는 fsm_cover.v(하드웨어)가 담당. C는 상태만 읽는다.
 * ===================================================================== */
#ifndef ACTUATOR_H
#define ACTUATOR_H

#include "xgpio.h"

/* fsm_cover.v 의 state_out 정의와 동일 */
#define COVER_CLOSED   0x00
#define COVER_OPENING  0x01
#define COVER_OPEN     0x02
#define COVER_CLOSING  0x03

int     actuator_init(XGpio *gpio_fsm);   /* axi_gpio_1 초기화 */
uint8_t actuator_get_state(void);          /* FSM 상태 읽기 (2비트) */

#endif
