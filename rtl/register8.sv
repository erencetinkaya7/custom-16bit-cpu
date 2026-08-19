module register8 (
	input logic clk,
	input logic reset,
	input logic enable,
	input logic [7:0] d,
	output logic [7:0] q
);

always_ff @(posedge clk) begin
	if (reset) begin
		q <= '0;
	end else if (enable) begin
		q <= d;
	end
end
endmodule
