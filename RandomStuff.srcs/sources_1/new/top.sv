`timescale 1ns / 1ps

module top(
    input CLK100MHZ,
    input CPU_RESETN,
    input UART_TXD_IN,
    output UART_RXD_OUT,
    output [7:0] AN,
    output [7:0] C);
    
    wire rxd_ready;
    wire reset = ~CPU_RESETN;
    wire [3:0] bcd_value [7:0];
    wire [7:0] rxd;
    wire [31:0] dd32_out;
    
    double_dabble_32 dd32 (.clk(CLK100MHZ), .reset(reset), .read(rxd_ready), .binary_in({ {19{0}}, rxd }), .bcd_out(dd32_out));
    digit_display dd (.clk(CLK100MHZ), .reset(reset), .bcd_in(bcd_value), .anode(AN), .cathode(C));
    uart_rx rx (.clk(CLK100MHZ), .reset(reset), .rxd(UART_TXD_IN), .ready(rxd_ready), .value_out(rxd));
    uart_tx tx (.clk(CLK100MHZ), .reset(reset), .send(rxd_ready), .value_in(rxd), .txd(UART_RXD_OUT));
    
    assign bcd_value = {>> 8 {dd32_out}};
    
endmodule
