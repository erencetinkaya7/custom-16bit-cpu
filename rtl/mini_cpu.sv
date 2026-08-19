module mini_cpu (
	input logic clk,
	input logic reset,
	output logic [7:0] alu_result,
	
	output logic halted
);

logic [7:0] pc;
logic [15:0] instruction_from_memory;
logic [15:0] current_instruction;
logic fetch;
logic branch_taken;
logic [7:0] branch_address;
logic jump_taken;
logic [7:0] jump_address;

logic pc_jump;
logic [7:0] pc_jump_address;

instruction_memory instruction_memory_inst (
	.address(pc),
	.instruction(instruction_from_memory)
);

program_counter #( .WIDTH(8) ) pc_inst (
	.clk(clk),
	.reset(reset),
	.enable(fetch),
	.pc(pc),
	.jump_addr(pc_jump_address),
	.jump(pc_jump)
);

instruction_register instruction_register_inst (
	.clk(clk),
	.reset(reset),
	.load(fetch),
	.instruction_in(instruction_from_memory),
	.instruction_out(current_instruction)
);

instruction_datapath datapath_inst (
	.clk(clk),
	.reset(reset),
	.instruction(current_instruction),
	.alu_result(alu_result),
	.fetch(fetch),
	.branch_taken(branch_taken),
	.branch_address(branch_address),
	.jump_taken(jump_taken),
	.jump_address(jump_address),
	.halted(halted)
);

assign pc_jump = branch_taken || jump_taken;
assign pc_jump_address = jump_taken ? jump_address : branch_address;
endmodule
