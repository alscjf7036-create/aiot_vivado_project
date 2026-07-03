## Clock signal (100MHz)
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports sys_clock]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports sys_clock]

## 리셋을 SW0으로 (V17)
set_property -dict { PACKAGE_PIN V17 IOSTANDARD LVCMOS33 } [get_ports reset]

## USB-RS232 Interface (Basys3 PC 통신용 - FTDI)  [완료]
set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports usb_uart_rxd] ;# RsRx
set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports usb_uart_txd] ;# RsTx

## ESP32-S3 UART (Pmod JB1, JB2)  [완료]
set_property -dict { PACKAGE_PIN A14  IOSTANDARD LVCMOS33 } [get_ports esp_uart_rxd] ;# JB1 <- ESP32 TX
set_property -dict { PACKAGE_PIN A16  IOSTANDARD LVCMOS33 } [get_ports esp_uart_txd] ;# JB2 -> ESP32 RX

## ===== 아래부터 GPIO 추가 =====

## GPIO 채널1 (gpio_led, 5비트 출력)
##   bit 0,1 = LED (온보드 LED0, LED1)
##   bit 2,3,4 = 액추에이터 (TB6612FNG: AIN1, AIN2, PWMA)
# --- LED (온보드) ---
set_property -dict { PACKAGE_PIN U16  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[0]}] ;# LED0
set_property -dict { PACKAGE_PIN E19  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[1]}] ;# LED1
# --- 액추에이터 (TB6612FNG, Pmod JB) ---
set_property -dict { PACKAGE_PIN B16  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[2]}] ;# JB4 = AIN1
set_property -dict { PACKAGE_PIN A15  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[3]}] ;# JB7 = AIN2
set_property -dict { PACKAGE_PIN A17  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[4]}] ;# JB8 = PWMA

## 빗물감지센서 DO (gpio_rain, 입력) - Pmod JB3
# NS-RSM/FC-37 TTL: 평상시 H(1), 물 감지시 L(0)
# 배선: 센서 VCC->JB6(3.3V), GND->JB5, DO->JB3(B15)
set_property -dict { PACKAGE_PIN B15  IOSTANDARD LVCMOS33 } [get_ports {gpio_rain_tri_i[0]}] ;# JB3

## Configuration options
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]