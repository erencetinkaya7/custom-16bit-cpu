module vector_select (
	input logic [7:0] data,

	output logic bit_3,	
	output logic [3:0] upper_nibble,
	output logic [3:0] lower_nibble,
	output logic [7:0] swapped_nibbles
);

assign bit_3 = data[3];
assign upper_nibble = data[7:4];
assign lower_nibble = data[3:0];
assign swapped_nibbles = {data[3:0], data[7:4]};

endmodule
