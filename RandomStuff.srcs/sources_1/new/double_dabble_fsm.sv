`timescale 1ns / 1ps

module double_dabble_fsm(
    input clk,
    input reset,
    input start,
    output add,
    output shift,
    output done);
    
    localparam IDLE = 3'b000, READ = 3'b001, ADD = 3'b010, SHIFT = 3'b011, DONE = 3'b100;
    
    reg [2:0] state;
    reg [2:0] next_state;
    reg [4:0] ctr;
    
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            ctr <= 0;
        end
        else begin 
            if (ctr == 27) ctr <= 0;
            if (state == SHIFT) begin
                ctr <= ctr + 1;
            end
            
            state <= next_state;
        end
    end
    
    always_comb begin
        case (state)
            IDLE: next_state = (start ? READ : IDLE);
            READ: next_state = (start ? READ : ADD);
            ADD: next_state = SHIFT;
            SHIFT: next_state = (ctr == 26) ? DONE : ADD;
            DONE: next_state = IDLE;
        endcase
    end
    
    assign add = (state == ADD);
    assign shift = (state == SHIFT);
    assign done = (state == DONE);
    
endmodule
