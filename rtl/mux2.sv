module mux2 (
	input logic [7:0] a,
	input logic [7:0] b,
	input logic select,
	output logic [7:0] y
);

always_comb begin
	if (select == 1'b0) begin
		y = a;
	end else begin
		y = b;
	end
end

endmodule
