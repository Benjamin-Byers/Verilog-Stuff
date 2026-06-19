`timescale 1ns / 1ps

module uart_tx_fsm(
    input clk,
    input reset,
    input enable,
    input send,
    output idle,
    output start,
    output write,
    output next,
    output stop);
    
    localparam IDLE = 2'b00, START = 2'b01, WRITE = 2'b10, STOP = 2'b11;
    
    reg [1:0] state, next_state;
    reg [2:0] bit_ctr;
    reg [3:0] tick_ctr;
    
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            bit_ctr <= 0;
            tick_ctr <= 0;
        end
        else if (enable) begin
            if (state == START) tick_ctr <= (tick_ctr == 7 ? 0 : tick_ctr + 1);
            else if (state == WRITE) begin
                bit_ctr <= (tick_ctr == 15 ? bit_ctr + 1 : bit_ctr);
                tick_ctr <= tick_ctr + 1;
            end
            else if (state == IDLE) tick_ctr <= 0;
            else tick_ctr <= tick_ctr + 1;
            
            state <= next_state;
        end
    end
    
    always_comb begin
        case (state)
            IDLE: next_state = (send ? START : IDLE);
            START: next_state = (tick_ctr == 7 ? WRITE : START);
            WRITE: next_state = ((bit_ctr == 7 && tick_ctr == 15) ? STOP : WRITE);
            STOP: next_state = ((tick_ctr == 15) ? IDLE : STOP);
        endcase
    end
    
    assign idle = (state == IDLE);
    assign start = (state == START);
    assign write = (state == WRITE);
    assign next = ((state == WRITE) && (tick_ctr == 15) && enable);
    assign stop = (state == STOP);
    
endmodule
