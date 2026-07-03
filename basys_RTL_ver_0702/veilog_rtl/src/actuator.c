/* =====================================================================
 *  actuator.c - FSM 상태 읽기 [FSM 버전]
 *  기존의 actuator_open/close, AIN1/AIN2/PWMA 제어 코드는 전부 삭제.
 *  -> 그 로직은 fsm_cover.v 가 하드웨어로 수행 중.
 * ===================================================================== */
#include "actuator.h"

static XGpio *fsm_gpio;   /* axi_gpio_1 (state_out[1:0]) */

int actuator_init(XGpio *gpio_fsm)
{
    fsm_gpio = gpio_fsm;
    int st = XGpio_Initialize(fsm_gpio, XPAR_AXI_GPIO_1_DEVICE_ID);
    if (st != XST_SUCCESS) return st;
    XGpio_SetDataDirection(fsm_gpio, 1, 0x3);   /* 채널1, 2비트 입력 */
    return XST_SUCCESS;
}

uint8_t actuator_get_state(void)
{
    return (uint8_t)(XGpio_DiscreteRead(fsm_gpio, 1) & 0x3);
}
