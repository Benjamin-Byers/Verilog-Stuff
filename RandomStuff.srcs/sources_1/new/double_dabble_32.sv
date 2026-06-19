`timescale 1ns / 1ps

module double_dabble_32(
    input clk,
    input reset,
    input read,
    input [26:0] binary_in,
    output reg [31:0] bcd_out);
    
    wire add, shift, done;
    wire [8:0] shift_bits;
    reg [26:0] value;
    reg [3:0] bcd_values [7:0];
    
    double_dabble_fsm fsm (.clk(clk), .reset(reset), .start(read), .add(add), .shift(shift), .done(done));
    
    genvar i;
    generate
        for (i = 0; i < 8; i++) begin
            double_dabble_cell ddc (.clk(clk), .reset(reset | read), .add(add), .shift(shift), .shift_in(shift_bits[i]), .shift_out(shift_bits[i + 1]), .value(bcd_values[i]));
        end
    endgenerate
    
    always @(posedge clk) begin
        if (reset) value <= 0;
        else if (read) value <= binary_in;
        else if (done) bcd_out <= {>>{bcd_values}};
        else if (shift) value <= (value << 1);
    end
    
    assign shift_bits[0] = value[26];
    
endmodule
