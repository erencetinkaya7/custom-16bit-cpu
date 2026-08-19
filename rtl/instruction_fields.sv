module instruction_fields (
	input logic [15:0] instruction,

	output logic [3:0] opcode,
	output logic [2:0] rd,
	output logic [2:0] rs1,
	output logic [2:0] rs2,

	output logic [7:0] immediate,

	output logic [2:0] branch_rs1,
	output logic [2:0] branch_rs2,
	output logic [5:0] branch_target,

	output logic [7:0] jump_target
);

assign opcode = instruction[15:12];

assign rd = instruction[11:9];
assign rs1 = instruction[8:6];
assign rs2 = instruction[5:3];

assign immediate = instruction[8:1];

assign branch_rs1    = instruction[11:9];
assign branch_rs2    = instruction[8:6];
assign branch_target = instruction[5:0];

assign jump_target = instruction[11:4];

endmodule
