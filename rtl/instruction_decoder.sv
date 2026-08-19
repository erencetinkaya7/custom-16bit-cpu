module instruction_decoder (
	input logic [3:0] opcode,

	output logic [2:0] alu_op,
	output logic reg_write,
	
	output logic memory_select,
	output logic memory_write,

	output logic immediate_select,
	
	output logic branch_enable,

	output logic jump_enable,
	output logic halt_request
);

localparam logic [3:0] OP_ADD   = 4'b0000;
localparam logic [3:0] OP_SUB   = 4'b0001;
localparam logic [3:0] OP_AND   = 4'b0010;
localparam logic [3:0] OP_OR    = 4'b0011;
localparam logic [3:0] OP_XOR   = 4'b0100;
localparam logic [3:0] OP_LDI   = 4'b0101;
localparam logic [3:0] OP_LOAD  = 4'b0110;
localparam logic [3:0] OP_STORE = 4'b0111;
localparam logic [3:0] OP_BEQ   = 4'b1000;
localparam logic [3:0] OP_JMP   = 4'b1001;
localparam logic [3:0] OP_HALT  = 4'b1010;
localparam logic [3:0] OP_NOP   = 4'b1011;
always_comb begin
    halt_request = 1'b0;
    jump_enable = 1'b0;
    branch_enable = 1'b0;
    memory_select = 1'b0;
    memory_write  = 1'b0;
    alu_op    = 3'b000;
    reg_write = 1'b0;
    immediate_select = 1'b0;

    case (opcode)
        OP_ADD: begin
            alu_op    = 3'b000;
            reg_write = 1'b1;
        end

        OP_SUB: begin
            alu_op    = 3'b001;
            reg_write = 1'b1;
        end

        OP_AND: begin
            alu_op    = 3'b010;
            reg_write = 1'b1;
        end

        OP_OR: begin
            alu_op    = 3'b011;
            reg_write = 1'b1;
        end

        OP_XOR: begin
            alu_op    = 3'b100;
            reg_write = 1'b1;
        end
	
	OP_LDI: begin
	    alu_op = 3'b000;
	    reg_write = 1'b1;
	    immediate_select = 1'b1;
	end

	OP_LOAD: begin
	    alu_op = 3'b000;
	    reg_write = 1'b1;
	    immediate_select = 1'b0;
	    memory_select = 1'b1;
	    memory_write = 1'b0;
	end

	OP_STORE: begin
	    alu_op = 3'b000;
	    reg_write = 1'b0;
	    immediate_select = 1'b0;
	    memory_select = 1'b0;
	    memory_write = 1'b1;
	end

	OP_BEQ: begin
	    alu_op = 3'b000;
	    reg_write = 1'b0;
	    immediate_select = 1'b0;
	    memory_select = 1'b0;
	    memory_write = 1'b0;
	    branch_enable = 1'b1;
	end

	OP_JMP: begin
	    alu_op = 3'b000;
	    reg_write = 1'b0;
	    immediate_select = 1'b0;
	    memory_select = 1'b0;
	    memory_write = 1'b0;
	    branch_enable = 1'b0;
	    jump_enable = 1'b1;
	end

	OP_HALT: begin
	    halt_request = 1'b1;
	end
        
	OP_NOP: begin
	    // No operation
	end

	default: begin
            // geçersiz opcode → hiçbir register'a yazma
        end
    endcase
end

endmodule
