module max2 (
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] max_y,
    output logic       equal
);

always_comb begin
	equal = '0;
	
	if (a>b) begin
		max_y = a;
	end else if (b>a) begin
		max_y = b;
	end else begin
		equal = 1'b1;
		max_y = a;
	end
end

endmodule
