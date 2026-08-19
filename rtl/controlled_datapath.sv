module controlled_datapath #( parameter int WIDTH = 8 )(
	
	input logic clk,
	input logic reset,
	input logic [2:0] command,
	input logic [WIDTH-1:0] data_in,

	output logic [WIDTH-1:0] result,
	output logic zero,
	output logic carry,
	output logic equal,
	output logic overflow);

logic load_a;
logic load_b;
logic result_select;
logic [2:0] op;

control_unit control_inst (
	.command(command),
	
	.load_a(load_a),
	.load_b(load_b),
	.result_select(result_select),
	.op(op)
);


alu_datapath #(
    .WIDTH(WIDTH)
) datapath_inst (
    .clk(clk),
    .reset(reset),

    .load_a(load_a),
    .load_b(load_b),
    .data_in(data_in),
    .op(op),
    .result_select(result_select),

    .result(result),
    .zero(zero),
    .equal(equal),
    .carry(carry),
    .overflow(overflow)
);

endmodule
