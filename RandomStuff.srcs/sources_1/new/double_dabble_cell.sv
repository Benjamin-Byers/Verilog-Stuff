`timescale 1ns / 1ps

module double_dabble_cell(
    input clk,
    input reset,
    input add,
    input shift,
    input shift_in,
    output shift_out,
    output reg [3:0] value = 4'b0);
    
    always @(posedge clk) begin
        if (reset) value <= 4'b0;
        else if (add) value <= value >= 5 ? value + 3 : value;
        else if (shift) value <= { value[2:0], shift_in };
    end
    
    assign shift_out = value[3];
    
endmodule
