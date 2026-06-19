`timescale 1ns / 1ps

import params::*;

module clock_divider
   #(parameter TARGET_FREQ_HZ = 1000)(
    input clk,
    input reset,
    output q);
    
    localparam CLK_DIV = (CLK_FREQ_HZ / TARGET_FREQ_HZ) - 1;
    
    logic [$clog2(CLK_DIV) - 1:0] clk_ctr = '0;
    
    always_ff @(posedge clk) begin
        if (reset) clk_ctr <= '0;
        else clk_ctr <= (clk_ctr >= CLK_DIV ? '0 : clk_ctr + 1);     
    end
        
    assign q = (clk_ctr == CLK_DIV);    
    
endmodule
