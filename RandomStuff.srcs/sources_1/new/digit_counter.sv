`timescale 1ns / 1ps

module digit_counter(
    input clk,
    input reset,
    input enable,
    output reg [2:0] ctr = '0);
    
    always_ff @(posedge clk) begin
        if (reset) ctr <= '0;
        else if (enable) ctr <= ctr + 1; 
    end
    
endmodule
