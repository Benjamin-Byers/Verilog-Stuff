`timescale 1ns / 1ps

import params::*;

module ClockDivider
   #(parameter TARGET_FREQ_HZ = 1_000)(
    input clk,
    input reset,
    output clk_out);
    
    localparam CLK_DIV = CLK_FREQ_HZ / TARGET_FREQ_HZ;
    
    reg [$clog2(CLK_DIV) - 1:0] clk_counter;
        
endmodule
