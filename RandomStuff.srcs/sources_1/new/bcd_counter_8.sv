`timescale 1ns / 1ps

module bcd_counter_8(
    input clk,
    input reset,
    input enable,
    output next_enable,
    output [3:0] bcd_out [7:0]);
    
    wire [8:0] dgt_en;
    
    genvar i;
    generate
        for (i = 0; i < 8; i++) begin 
            bcd_counter ctr (.clk(clk), .reset(reset), .enable(dgt_en[i]), .next_enable(dgt_en[i + 1]), .ctr(bcd_out[i]));
        end
    endgenerate
    
    assign dgt_en[0] = enable;
    assign next_enable = dgt_en[8];
    
endmodule
