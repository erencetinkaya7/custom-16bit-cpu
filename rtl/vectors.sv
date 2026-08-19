module vectors (
	input logic [7:0] a,
	input logic [7:0] b,
	
	output logic [7:0] and_y,
	output logic [7:0] or_y,
	output logic [7:0] xor_y,
	output logic [7:0] not_a
);

assign and_y = a & b;
assign or_y = a | b;
assign xor_y = a ^ b;
assign not_a = ~a;

endmodule

