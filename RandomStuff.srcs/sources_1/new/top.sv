`timescale 1ns / 1ps

module top(
    input CLK100MHZ,
    input CPU_RESETN,
    input UART_TXD_IN,
    output UART_RXD_OUT,
    output [7:0] AN,
    output [7:0] C);
    
    localparam BAUD_RATE = 115200;
    
    wire rxd, rxd_ready;
    wire reset = ~CPU_RESETN;
    wire [3:0] bcd_value [7:0];
    wire [7:0] rx_value;
    wire [31:0] dd32_out;
    
    reg [26:0] sum = '0;
    wire [26:0] next_sum = sum + rx_value;
    
    always @(posedge CLK100MHZ) begin
        if (reset) sum <= '0;
        else if (rxd_ready) sum <= next_sum;
    end
    
    double_dabble_32 dd32 (.clk(CLK100MHZ), .reset(reset), .read(rxd_ready), .binary_in(next_sum), .bcd_out(dd32_out));//.binary_in({ {19{0}}, rx_value }), .bcd_out(dd32_out));
    digit_display dd (.clk(CLK100MHZ), .reset(reset), .bcd_in(bcd_value), .anode(AN), .cathode(C));
    uart_rx #(.BAUD_RATE(BAUD_RATE)) rx (.clk(CLK100MHZ), .reset(reset), .rxd(rxd), .ready(rxd_ready), .value_out(rx_value));
    uart_tx #(.BAUD_RATE(BAUD_RATE)) tx (.clk(CLK100MHZ), .reset(reset), .send(rxd_ready), .value_in(rx_value), .txd(UART_RXD_OUT));
    noise_filter nf (.clk(CLK100MHZ), .reset(reset), .signal_in(UART_TXD_IN), .signal_out(rxd));
    
    assign bcd_value = {>> 8 {dd32_out}};
    
endmodule
