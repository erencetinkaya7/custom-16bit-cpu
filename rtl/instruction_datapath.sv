module instruction_datapath (
	input logic clk,
	input logic reset,
	input logic [15:0] instruction,

	output logic [7:0] alu_result,
	output logic fetch,

	output logic branch_taken,
	output logic [7:0] branch_address,
	
	output logic jump_taken,
	output logic [7:0] jump_address,
	
	output logic halted
);

logic [2:0] rd;
logic [2:0] rs1;
logic [2:0] rs2;

logic [2:0] alu_op;

logic decoder_reg_write;

logic decode;
logic execute;
logic writeback;

logic write_enable;

logic [7:0] read_data1;
logic [7:0] read_data2;

logic [7:0] immediate;
logic immediate_select;

logic [7:0] write_data;

logic memory_select;
logic memory_state;

logic [7:0] memory_read_data;
logic memory_write_enable;

logic branch_enable;

logic [2:0] branch_rs1;
logic [2:0] branch_rs2;
logic [5:0] branch_target;

logic [2:0] read_addr1;
logic [2:0] read_addr2;

logic jump_enable;
logic [7:0] jump_target;

logic halt_request;


assign branch_taken =  branch_enable && equal && execute;

assign branch_address = {2'b00, branch_target};
assign jump_taken = jump_enable && execute;

assign jump_address = jump_target;

instruction_unit instruction_inst (
	.instruction(instruction),
	
	.rd(rd),
	.rs1(rs1),
	.rs2(rs2),

	.alu_op(alu_op),
	.reg_write(decoder_reg_write),
	.immediate(immediate),
	.immediate_select(immediate_select),
	.memory_select(memory_select),
	.memory_write(memory_write),
	.branch_rs1(branch_rs1),
	.branch_rs2(branch_rs2),
	.branch_target(branch_target),
	.branch_enable(branch_enable),
	.jump_target(jump_target),
	.jump_enable(jump_enable),
	.halt_request(halt_request)
);

always_comb begin
    if (branch_enable) begin
        read_addr1 = branch_rs1;
        read_addr2 = branch_rs2;
    end
    else begin
        read_addr1 = rs1;
        read_addr2 = rs2;
    end
end

cpu_controller controller_inst (
    .clk(clk),
    .reset(reset),

    .fetch(fetch),
    .decode(decode),
    .execute(execute),
    .writeback(writeback),
    .halt_request(halt_request),
    .halted(halted)
);

assign write_enable = decoder_reg_write && writeback;
assign memory_write_enable = memory_write && writeback;

always_comb begin
	if (memory_select)
		write_data = memory_read_data;
	else if (immediate_select)
		write_data = immediate;
	else
		write_data = alu_result;
end

register_file register_file_inst (
	.clk(clk),
	.reset(reset),
	
	.read_addr1(read_addr1),
	.read_addr2(read_addr2),

	.write_addr(rd),
	.write_data(write_data),
	.write_enable(write_enable),

	.read_data1(read_data1),
	.read_data2(read_data2)
);

logic zero;
logic equal;
logic carry;
logic overflow;

alu #( .WIDTH(8) ) alu_inst (
	.a(read_data1),
	.b(read_data2),
	.op(alu_op),

	.result(alu_result),
	.zero(zero),
	.equal(equal),
	.carry(carry),
	.overflow(overflow)
);

data_memory data_memory_inst (
    .clk(clk),
    .write_enable(memory_write_enable),
    .address(read_data1),
    .write_data(read_data2),
    .read_data(memory_read_data)
);

endmodule
