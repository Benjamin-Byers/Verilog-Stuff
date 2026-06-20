`timescale 1ns / 1ps

module uart_tx #(parameter BAUD_RATE = 9600)(
    input clk,
    input reset,
    input send,
    input [7:0] value_in,
    output txd);
    
    wire fsm_enable;
    wire idle, start, write, next, stop;
    reg [7:0] value;
    
    clock_divider #(.TARGET_FREQ_HZ(BAUD_RATE * 16)) cd (.clk(clk), .reset(reset), .q(fsm_enable));
    uart_tx_fsm fsm (.clk(clk), .reset(reset), .enable(fsm_enable), .send(send), .idle(idle), .start(start), .write(write), .next(next), .stop(stop));
    
    always @(posedge clk) begin
        if (reset) value <= 0;
        else if (send) value <= value_in;
        else if (next) value <= { 1'b0, value[7:1] };
    end
    
    assign txd = idle || (write && value[0]) || stop;
    
endmodule