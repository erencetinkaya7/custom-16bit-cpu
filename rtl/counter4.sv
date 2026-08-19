module counter4 (
	input logic clk,
	input logic reset,
	input logic enable,
	output logic [3:0] count
);

always_ff @(posedge clk) begin
	if (reset) begin
		count <= 4'b0000;
	end else if (enable) begin
		count <= count + 1'b1;
	end
end

endmodule

