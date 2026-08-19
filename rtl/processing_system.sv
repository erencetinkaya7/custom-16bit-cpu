module processing_system #( parameter int WIDTH = 8) (
	input logic clk,
	input logic reset,
	input logic start,

	input logic [WIDTH-1:0] a_in,
	input logic [WIDTH-1:0] b_in,
	input logic [2:0] op,

	output logic [WIDTH-1:0] result_out,
	output logic done
);

logic load_a;
logic load_b;
logic execute;

logic [WIDTH-1:0] data_in;
logic [WIDTH-1:0] alu_result;

logic zero;
logic equal;
logic carry;
logic overflow;

sequence_controller controller_inst (
	.clk(clk),
	.reset(reset),
	.start(start),

	.load_a(load_a),
	.load_b(load_b),
	.execute(execute),
	.done(done)
);

always_comb begin
	data_in = '0;
	
	if (load_a)
		data_in = a_in;
	else if (load_b)
		data_in = b_in;
end

alu_datapath #( .WIDTH(WIDTH) ) datapath_inst (
	.clk(clk),
	.reset(reset),

	.load_a(load_a),
	.load_b(load_b),

	.data_in(data_in),
	.op(op),
	
	.result_select(1'b0),

	.result(alu_result),
	.zero(zero),
	.equal(equal),
	.carry(carry),
	.overflow(overflow)
);

always_ff @(posedge clk) begin
	if (reset)
		result_out <= '0;
	else if (execute)
		result_out <= alu_result;
end

endmodule
