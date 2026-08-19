module alu_datapath #(
	parameter int WIDTH = 8
) (
	input logic clk,
	input logic reset,
	input logic load_a,
	input logic load_b,
	input logic [WIDTH-1:0] data_in,
	input logic [2:0] op,
	input logic result_select,

	output logic [WIDTH-1:0] result,
	output logic zero,
	output logic equal,
	output logic carry,
	output logic overflow
);

logic [WIDTH-1:0] reg_a;
logic [WIDTH-1:0] reg_b;
logic [WIDTH-1:0] write_data;

always_comb begin
	if (result_select)
		write_data = result;
	else
		write_data = data_in;
end

always_ff @(posedge clk) begin
	if (reset) begin
		reg_a <= '0;
		reg_b <= '0;
	end
	else begin
		if (load_a) 
			reg_a <= write_data;
		if (load_b)
			reg_b <= write_data;
	end
end

alu #( .WIDTH(WIDTH) ) alu_inst (
	.a(reg_a),
	.b(reg_b),
	.op(op),
	.result(result),
	.zero(zero),
	.equal(equal),
	.carry(carry),
	.overflow(overflow)
);

endmodule
