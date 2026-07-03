/* =====================================================================
 *  actuator.c - 액추에이터 제어 구현
 * ---------------------------------------------------------------------
 *  ★ 나중에 실제 TB6612 붙일 때: 각 함수 안의 [지금] 부분을 지우고
 *    [나중] 주석의 코드로 바꾸면 됨. hello.c 는 그대로.
 * ===================================================================== */
#include "xgpio.h"
#include "xil_printf.h"
#include "actuator.h"

/* 현재 액추에이터 상태 (LED 비트 유지용) */
static u32 g_led_state = 0x00;

/* ---------------------------------------------------------------------
 *  초기화 : 닫힘 상태로 시작
 * ------------------------------------------------------------------- */
void actuator_init(XGpio *gpio)
{
    /* [지금] LED 끄고 시작 */
    g_led_state = 0x00;
    XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, g_led_state);

    /* [나중] TB6612 정지 상태로 시작
     * XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, 0x00);  // AIN1=AIN2=PWMA=0
     */

    xil_printf("[ACTUATOR] init (closed)\r\n");
}

/* ---------------------------------------------------------------------
 *  덮개 열기
 * ------------------------------------------------------------------- */
void actuator_open(XGpio *gpio)
{
    /* [지금] LED 켜기 (bit0 ON) */
    g_led_state |= ACT_LED_BIT;
    XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, g_led_state);

    /* [나중] TB6612 정방향 (열기) : AIN1=1, AIN2=0, PWMA=1
     * u32 val = TB_AIN1 | TB_PWMA;           // bit2 + bit4
     * XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, val);
     */

    xil_printf("[ACTUATOR] OPEN (cover up)\r\n");
}

/* ---------------------------------------------------------------------
 *  덮개 닫기
 * ------------------------------------------------------------------- */
void actuator_close(XGpio *gpio)
{
    /* [지금] LED 끄기 (bit0 OFF) */
    g_led_state &= ~ACT_LED_BIT;
    XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, g_led_state);

    /* [나중] TB6612 역방향 (닫기) : AIN1=0, AIN2=1, PWMA=1
     * u32 val = TB_AIN2 | TB_PWMA;           // bit3 + bit4
     * XGpio_DiscreteWrite(gpio, GPIO_ACT_CH, val);
     */

    xil_printf("[ACTUATOR] CLOSE (cover down)\r\n");
}
