module cpu_controller (
    input  logic clk,
    input  logic reset,
    input  logic halt_request,

    output logic fetch,
    output logic decode,
    output logic execute,
    output logic writeback,
    output logic halted
);

typedef enum logic [2:0] {
    FETCH,
    DECODE,
    EXECUTE,
    WRITEBACK,
    HALTED
} state_t;

state_t state, next_state;


// State register
always_ff @(posedge clk) begin
    if (reset)
        state <= FETCH;
    else
        state <= next_state;
end


// Next-state logic
always_comb begin
    case (state)

        FETCH: begin
            next_state = DECODE;
        end

        DECODE: begin
            if (halt_request)
                next_state = HALTED;
            else
                next_state = EXECUTE;
        end

        EXECUTE: begin
            next_state = WRITEBACK;
        end

        WRITEBACK: begin
            next_state = FETCH;
        end

        HALTED: begin
            next_state = HALTED;
        end

        default: begin
            next_state = FETCH;
        end

    endcase
end


// Output logic
always_comb begin
    fetch     = 1'b0;
    decode    = 1'b0;
    execute   = 1'b0;
    writeback = 1'b0;
    halted    = 1'b0;

    case (state)

        FETCH: begin
            fetch = 1'b1;
        end

        DECODE: begin
            decode = 1'b1;
        end

        EXECUTE: begin
            execute = 1'b1;
        end

        WRITEBACK: begin
            writeback = 1'b1;
        end

        HALTED: begin
            halted = 1'b1;
        end

        default: begin
            // tum cikislar zaten 0
        end

    endcase
end

endmodule
