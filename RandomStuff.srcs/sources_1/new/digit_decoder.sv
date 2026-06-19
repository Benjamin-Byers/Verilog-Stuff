`timescale 1ns / 1ps

module digit_decoder(
    input [3:0] bcd_in,
    output reg [7:0] digit_out);
    
    always_comb begin
        case (bcd_in)
            4'b0000: digit_out = 8'b11000000;
            4'b0001: digit_out = 8'b11111001;
            4'b0010: digit_out = 8'b10100100;
            4'b0011: digit_out = 8'b10110000;
            4'b0100: digit_out = 8'b10011001;
            4'b0101: digit_out = 8'b10010010;
            4'b0110: digit_out = 8'b10000010;
            4'b0111: digit_out = 8'b11111000;
            4'b1000: digit_out = 8'b10000000;
            4'b1001: digit_out = 8'b10010000;
            default: digit_out = 8'b11111111;
        endcase
    end
    
endmodule
