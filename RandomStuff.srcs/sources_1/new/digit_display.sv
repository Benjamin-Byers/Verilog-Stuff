`timescale 1ns / 1ps

module digit_display(
    input clk,
    input reset,
    input [3:0] bcd_in [7:0],
    output [7:0] anode,
    output [7:0] cathode);
    
    wire ctr_en;
    wire [2:0] digit_ctr;
    
    clock_divider cd (.clk(clk), .reset(reset), .q(ctr_en));
    digit_counter dc (.clk(clk), .reset(reset), .enable(ctr_en), .ctr(digit_ctr));
    digit_decoder dd (.bcd_in(bcd_in[digit_ctr]), .digit_out(cathode));
    
    assign anode = ~(8'b1 << digit_ctr);
    
endmodule
