module program_counter #( parameter int WIDTH = 8 )( 
	input logic clk,
	input logic reset,
	input logic enable,
	
	input logic jump,
	input logic [WIDTH-1:0] jump_addr,
	
	output logic [WIDTH-1:0] pc
);

always_ff @(posedge clk) begin
	if (reset)
		pc <= '0;
	else if (jump)
		pc <= jump_addr;
	else if (enable)
		pc <= pc + 1'b1;
end

endmodule
