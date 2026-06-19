`timescale 1ns / 1ps

module bcd_counter(
    input clk,
    input reset,
    input enable,
    output next_enable,
    output reg [3:0] ctr = 4'b0);
    
    always @(posedge clk) begin
        if (reset) ctr <= 4'b0;
        else if (enable) ctr <= (ctr == 4'b1001 ? 4'b0 : ctr + 4'b1);
    end
    
    assign next_enable = (ctr == 4'b1001) && enable;
    
endmodule
