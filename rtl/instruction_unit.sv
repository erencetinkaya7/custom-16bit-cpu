module instruction_unit (
	input logic [15:0] instruction,

	output logic memory_select,
	output logic memory_write,

	output logic [2:0] rd,
	output logic [2:0] rs1,
	output logic [2:0] rs2,

	output logic [2:0] alu_op,
	output logic reg_write,
	
	output logic [7:0] immediate,
	output logic immediate_select,

	output logic branch_enable,
	output logic [2:0] branch_rs1,
	output logic [2:0] branch_rs2,
	output logic [5:0] branch_target,
	
	output logic [7:0] jump_target,
	output logic jump_enable,

	output logic halt_request
);

logic [3:0] opcode;

instruction_fields fields_inst (
	.instruction(instruction),
	.opcode(opcode),
	.rd(rd),
	.rs1(rs1),
	.rs2(rs2),
	.immediate(immediate),
	.branch_rs1(branch_rs1),
	.branch_rs2(branch_rs2),
	.branch_target(branch_target),
	.jump_target(jump_target)
);

instruction_decoder decoder_inst (
	.opcode(opcode),
	.alu_op(alu_op),
	.reg_write(reg_write),
	.immediate_select(immediate_select),
	.memory_select(memory_select),
	.memory_write(memory_write),
	.branch_enable(branch_enable),
	.jump_enable(jump_enable),
	.halt_request(halt_request)
);

endmodule
