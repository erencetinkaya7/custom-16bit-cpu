module latch_demo (
	input logic [7:0] data,
	input logic enable,
	output logic [7:0] y
);

always_comb begin
	y = '0;
	
	if (enable) begin
		y = data;
	end
end

endmodule
