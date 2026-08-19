module counter_param #(
	parameter int WIDTH = 4,
	parameter int MAX_VALUE = 15
)(
	input logic clk,
	input logic reset,
	input logic enable,
	output logic [WIDTH-1:0] count,
	output logic overflow
);

always_ff @(posedge clk) begin
	if (reset) begin
		count <= '0;
		overflow <= 1'b0;
	end else if (enable) begin
		if (count == MAX_VALUE) begin
			count <= '0;
			overflow <= 1'b1;
		end else begin
			count <= count + 1'b1;
			overflow <= 1'b0;
		end
	end else begin
		overflow <= 1'b0;
	end
end

endmodule
