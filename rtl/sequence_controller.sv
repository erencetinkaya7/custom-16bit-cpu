module sequence_controller (
	input logic clk,
	input logic reset,
	input logic start,

	output logic load_a,
	output logic load_b,
	output logic execute,
	output logic done );

typedef enum logic [2:0] {
	IDLE,
	LOAD_A,
	LOAD_B,
	EXECUTE,
	DONE
} state_t;

state_t state, next_state;

always_ff @(posedge clk) begin
	if (reset)
		state <= IDLE;
	else
		state <= next_state;
end

always_comb begin
    next_state = state;

    case (state)
        IDLE: begin
            if (start)
                next_state = LOAD_A;
        end

        LOAD_A: begin
            next_state = LOAD_B;
        end

        LOAD_B: begin
            next_state = EXECUTE;
        end

        EXECUTE: begin
            next_state = DONE;
        end

        DONE: begin
            next_state = IDLE;
        end

        default: begin
            next_state = IDLE;
        end
    endcase
end

always_comb begin
    load_a  = 1'b0;
    load_b  = 1'b0;
    execute = 1'b0;
    done    = 1'b0;

    case (state)
        LOAD_A: begin
            load_a = 1'b1;
        end

        LOAD_B: begin
            load_b = 1'b1;
        end

        EXECUTE: begin
            execute = 1'b1;
        end

        DONE: begin
            done = 1'b1;
        end

        default: begin
            // IDLE: hepsi 0
        end
    endcase
end
endmodule
