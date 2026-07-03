## 1. Clock Signal (100MHz)
set_property PACKAGE_PIN W5 [get_ports sys_clock]
set_property IOSTANDARD LVCMOS33 [get_ports sys_clock]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports sys_clock]

## 2. Reset Button (Center Button)
set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## 3. GPIO (예: LED 16개로 설정했을 경우)
# 이 부분은 실제 블록 디자인에서 GPIO 포트가 몇 비트인지에 따라 조정하세요.
# 지금은 예시로 LED 0~15번을 할당했습니다.
set_property PACKAGE_PIN U16 [get_ports {gpio_tri_o[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {gpio_tri_o[0]}]
set_property PACKAGE_PIN E19 [get_ports {gpio_tri_o[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {gpio_tri_o[1]}]
# ... (필요한 만큼 gpio_0[2]~[15]까지 추가)

## 4. USB UART (Basys3 PC 통신용 - FTDI)
set_property PACKAGE_PIN B18 [get_ports usb_uart_rxd]
set_property IOSTANDARD LVCMOS33 [get_ports usb_uart_rxd]
set_property PACKAGE_PIN A18 [get_ports usb_uart_txd]
set_property IOSTANDARD LVCMOS33 [get_ports usb_uart_txd]

## 5. ESP32-S3 UART (직접 연결)
# FPGA A14 (RX) <- ESP32 TX
set_property PACKAGE_PIN A14 [get_ports esp_uart_rxd]
set_property IOSTANDARD LVCMOS33 [get_ports esp_uart_rxd]

# FPGA A16 (TX) -> ESP32 RX
set_property PACKAGE_PIN A16 [get_ports esp_uart_txd]
set_property IOSTANDARD LVCMOS33 [get_ports esp_uart_txd]