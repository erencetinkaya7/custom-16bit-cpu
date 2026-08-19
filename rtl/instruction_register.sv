module instruction_register (
	input logic clk,
	input logic reset,
	input logic load,
	input logic [15:0] instruction_in,
	output logic [15:0] instruction_out
);

always_ff @(posedge clk) begin
	if (reset)
		instruction_out <= '0;
	else if (load)
		instruction_out <= instruction_in;
end

endmodule
