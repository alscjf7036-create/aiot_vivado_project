//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Thu Jul  2 15:04:40 2026
//Host        : SmST14 running 64-bit major release  (build 9200)
//Command     : generate_target basys_RTL_ver_wrapper.bd
//Design      : basys_RTL_ver_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module basys_RTL_ver_wrapper
   (ain1_0,
    ain2_0,
    esp_uart_rxd,
    esp_uart_txd,
    gpio_led_tri_o,
    pwma_0,
    rain_in,
    reset,
    sys_clock,
    usb_uart_rxd,
    usb_uart_txd);
  output ain1_0;
  output ain2_0;
  input esp_uart_rxd;
  output esp_uart_txd;
  output [1:0]gpio_led_tri_o;
  output pwma_0;
  input rain_in;
  input reset;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire ain1_0;
  wire ain2_0;
  wire esp_uart_rxd;
  wire esp_uart_txd;
  wire [1:0]gpio_led_tri_o;
  wire pwma_0;
  wire rain_in;
  wire reset;
  wire sys_clock;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  basys_RTL_ver basys_RTL_ver_i
       (.ain1_0(ain1_0),
        .ain2_0(ain2_0),
        .esp_uart_rxd(esp_uart_rxd),
        .esp_uart_txd(esp_uart_txd),
        .gpio_led_tri_o(gpio_led_tri_o),
        .pwma_0(pwma_0),
        .rain_in(rain_in),
        .reset(reset),
        .sys_clock(sys_clock),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
