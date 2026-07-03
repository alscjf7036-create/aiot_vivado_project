//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Mon Jun 29 13:53:21 2026
//Host        : SmST05 running 64-bit major release  (build 9200)
//Command     : generate_target actu2_wrapper.bd
//Design      : actu2_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module actu2_wrapper
   (esp_uart_rxd,
    esp_uart_txd,
    gpio_tri_o,
    reset,
    sys_clock,
    usb_uart_rxd,
    usb_uart_txd);
  input esp_uart_rxd;
  output esp_uart_txd;
  output [1:0]gpio_tri_o;
  input reset;
  input sys_clock;
  input usb_uart_rxd;
  output usb_uart_txd;

  wire esp_uart_rxd;
  wire esp_uart_txd;
  wire [1:0]gpio_tri_o;
  wire reset;
  wire sys_clock;
  wire usb_uart_rxd;
  wire usb_uart_txd;

  actu2 actu2_i
       (.esp_uart_rxd(esp_uart_rxd),
        .esp_uart_txd(esp_uart_txd),
        .gpio_tri_o(gpio_tri_o),
        .reset(reset),
        .sys_clock(sys_clock),
        .usb_uart_rxd(usb_uart_rxd),
        .usb_uart_txd(usb_uart_txd));
endmodule
