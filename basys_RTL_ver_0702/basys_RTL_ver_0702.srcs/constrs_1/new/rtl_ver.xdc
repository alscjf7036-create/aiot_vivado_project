## Clock signal (100MHz)
set_property -dict { PACKAGE_PIN W5   IOSTANDARD LVCMOS33 } [get_ports sys_clock]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports sys_clock]

## 리셋 = SW0 (V17)
set_property -dict { PACKAGE_PIN V17 IOSTANDARD LVCMOS33 } [get_ports reset]

## USB-RS232 (PC 디버그)
set_property -dict { PACKAGE_PIN B18  IOSTANDARD LVCMOS33 } [get_ports usb_uart_rxd] ;# RsRx
set_property -dict { PACKAGE_PIN A18  IOSTANDARD LVCMOS33 } [get_ports usb_uart_txd] ;# RsTx

## ESP32-S3 UART (Pmod JB1, JB2)
set_property -dict { PACKAGE_PIN A14  IOSTANDARD LVCMOS33 } [get_ports esp_uart_rxd] ;# JB1 <- ESP TX
set_property -dict { PACKAGE_PIN A16  IOSTANDARD LVCMOS33 } [get_ports esp_uart_txd] ;# JB2 -> ESP RX

## LED (온보드, GPIO 채널1 - 2비트 출력)
set_property -dict { PACKAGE_PIN U16  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[0]}] ;# LED0
set_property -dict { PACKAGE_PIN E19  IOSTANDARD LVCMOS33 } [get_ports {gpio_led_tri_o[1]}] ;# LED1

## 빗물센서 DO - Pmod JB3 (GPIO2 입력 + FSM rain_n 공용)
set_property -dict { PACKAGE_PIN B15  IOSTANDARD LVCMOS33 } [get_ports rain_in] ;# JB3

## ===== 액추에이터 (TB6612FNG) - FSM 직접 제어 =====
set_property -dict { PACKAGE_PIN B16  IOSTANDARD LVCMOS33 } [get_ports ain1_0] ;# JB4 = AIN1
set_property -dict { PACKAGE_PIN A15  IOSTANDARD LVCMOS33 } [get_ports ain2_0] ;# JB7 = AIN2
set_property -dict { PACKAGE_PIN A17  IOSTANDARD LVCMOS33 } [get_ports pwma_0] ;# JB8 = PWMA

## ===== Pmod JC : 확장 =====
set_property -dict { PACKAGE_PIN K17  IOSTANDARD LVCMOS33 PULLUP true } [get_ports float_in]  ;# JC1 플로트
set_property -dict { PACKAGE_PIN M18  IOSTANDARD LVCMOS33 } [get_ports rain2_in]              ;# JC2 자작센서
set_property -dict { PACKAGE_PIN N17  IOSTANDARD LVCMOS33 } [get_ports ledbar_out]            ;# JC3 LED바(릴레이)


## Configuration
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]

