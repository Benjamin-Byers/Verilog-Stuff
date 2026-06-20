`timescale 1ns / 1ps

module noise_filter(
    input clk,
    input reset,
    input signal_in,
    output signal_out);
    
    reg s0, s1;
    reg [4:0] signal;
    
    always @(posedge clk) begin
        if (reset) signal <= 0;
        else begin
            s0 <= signal_in;
            s1 <= s0;
            signal <= { signal[3:0], s1 };
        end
    end
    
    assign signal_out = ((signal[0] + signal[1] + signal[2] + signal[3] + signal[4]) >= 3);
    
endmodule
