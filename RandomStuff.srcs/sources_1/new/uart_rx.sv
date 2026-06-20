`timescale 1ns / 1ps

module uart_rx #(parameter BAUD_RATE = 9600)(
    input clk,
    input reset,
    input rxd,
    output ready,
    output reg [7:0] value_out);
    
    wire fsm_enable;
    wire read, stop, error;
    reg [7:0] value;
    
    clock_divider #(.TARGET_FREQ_HZ(BAUD_RATE * 16)) cd (.clk(clk), .reset(reset), .q(fsm_enable));
    uart_rx_fsm fsm (.clk(clk), .reset(reset), .enable(fsm_enable), .data(rxd), .read(read), .stop(stop), .ready(ready), .error(error));
    
    always @(posedge clk) begin
        if (reset) value <= 0;
        else if (read) value <= { rxd, value[7:1] };
        else if (stop) value_out <= value;
    end
    
endmodule
