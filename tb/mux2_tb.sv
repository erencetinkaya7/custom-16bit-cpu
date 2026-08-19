`timescale 1ns/1ps

module mux2_tb ();

logic [7:0] a;
logic [7:0] b;
logic select;

logic [7:0] y;

mux2 dut (
	.a(a),
	.b(b),
	.select(select),
	.y(y)
);

initial begin
	$dumpfile("mux2_dump.vcd");
	$dumpvars(0, mux2_tb);
	
	a = 8'hA5;
	b = 8'h3C;

	select = 1'b0;
	#10;

	if (y !== a) begin
		$display("HATA: select=0 iken y=a olmali. y=%h", y);
		$finish;
	end
	
	select = 1'b1;
	#10;
	
	if (y !== b) begin
		$display("HATA: select=1 iken y=b olmali. y=%h", y);
		$finish;
	end

	$display("PASS: mux2 dogru calisiyor.");
	$finish;
end

endmodule
