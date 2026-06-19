`timescale 1ns / 1ps

module uart_rx_fsm(
    input clk,
    input reset,
    input enable,
    input data,
    output start,
    output read,
    output stop,
    output ready,
    output error);
    
    localparam IDLE = 3'b000, START = 3'b001, READ = 3'b010, STOP = 3'b011, READY = 3'b100, ERROR = 3'b111;
    
    reg [2:0] state, next_state;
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
            else if (state == READ) begin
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
            IDLE: next_state = (data ? IDLE : START);
            START: next_state = ((tick_ctr == 7) ? (data ? IDLE : READ) : START);
            READ: next_state = (((bit_ctr == 7) && (tick_ctr == 15)) ? STOP : READ);
            STOP: next_state = ((tick_ctr == 15) ? (data ? READY : ERROR) : STOP);
            READY: next_state = IDLE;
            ERROR: next_state = (data ? IDLE : ERROR);
        endcase
    end
    
    assign start = (state == STOP && (tick_ctr == 15) && enable);
    assign read = (state == READ && (tick_ctr == 15) && enable);
    assign stop = (state == STOP && (tick_ctr == 15) && enable);
    assign ready = (state == READY && enable);
    assign error = (state == ERROR && enable);
    
endmodule
