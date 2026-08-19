module control_unit (
	input logic [2:0] command,

	output logic load_a,
	output logic load_b,
	output logic result_select,
	output logic [2:0] op
);

localparam logic [2:0] CMD_IDLE     = 3'b000;
localparam logic [2:0] CMD_LOAD_A   = 3'b001;
localparam logic [2:0] CMD_LOAD_B   = 3'b010;
localparam logic [2:0] CMD_ADD      = 3'b011;
localparam logic [2:0] CMD_SUB      = 3'b100;
localparam logic [2:0] CMD_ADD_TO_A = 3'b101;

always_comb begin
	load_a = 1'b0;
	load_b = 1'b0;
	result_select = 1'b0;
	op = 3'b000;

	case (command)

	        CMD_LOAD_A: begin
	            load_a = 1'b1;
	        end

	        CMD_LOAD_B: begin
	            load_b = 1'b1;
	        end

	        CMD_ADD: begin
	            op = 3'b000;
	        end

	        CMD_SUB: begin
	            op = 3'b001;
	        end

	        CMD_ADD_TO_A: begin
	            op            = 3'b000;
	            result_select = 1'b1;
	            load_a        = 1'b1;
	        end

	        default: begin
	            // IDLE: default degerler zaten yeterli
	        end
	endcase
end
endmodule
