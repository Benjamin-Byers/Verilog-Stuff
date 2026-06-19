`timescale 1ns / 1ps

module uart_rx(
    input clk,
    input reset,
    input rxd,
    output ready,
    output reg [7:0] value_out);
    
    wire fsm_enable;
    wire read, last, stop, error;
    reg [7:0] value;
    
    clock_divider #(.TARGET_FREQ_HZ(153600)) cd (.clk(clk), .reset(reset), .q(fsm_enable));
    uart_fsm fsm (.clk(clk), .reset(reset), .enable(fsm_enable), .data(rxd), .read(read), .stop(stop), .ready(ready), .error(error));
    
    always @(posedge clk) begin
        if (reset) value <= 0;
        else if (read) value <= { rxd, value[7:1] };
        else if (stop) value_out <= value;
    end
    
endmodule
