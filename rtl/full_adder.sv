module full_adder (
	input logic a,
	input logic b,
	input logic carry_in,

	output logic sum,
	output logic carry_out
);

logic sum_1;
logic carry_1;
logic carry_2;

half_adder ha1 (
	.a(a),
	.b(b),
	.sum(sum_1),
	.carry(carry_1)
);

half_adder ha2 (
	.a(sum_1),
	.b(carry_in),
	.sum(sum),
	.carry(carry_2)
);

assign carry_out = carry_1 | carry_2; 

endmodule
