module shift_register #(
	parameter int WIDTH = 4
 ) (
	input logic clk,
	input logic reset,
	input logic enable,
	input logic load,
	input logic serial_in,
	input logic [WIDTH-1:0] parallel_in,
	output logic [WIDTH-1:0] q,
	output logic serial_out
);

assign serial_out = q[WIDTH-1];

always_ff @(posedge clk) begin
	if (reset) begin
		q <= '0;
	end else if (load) begin
		q <= parallel_in;
	end else if (enable) begin
		q <= {q[WIDTH-2:0], serial_in};
	end
end

endmodule
