`timescale 1ns/1ps

module vectors_tb ();

logic [7:0] a;
logic [7:0] b;

logic [7:0] and_y;
logic [7:0] or_y;
logic [7:0] xor_y;
logic [7:0] not_a;

vectors dut (
	.a(a),
	.b(b),
	.and_y(and_y),
	.or_y(or_y),
	.xor_y(xor_y),
	.not_a(not_a)
);

initial begin 
	$dumpfile("vectors_dump.vcd");
	$dumpvars(0, vectors_tb);

	a = 8'hB2;
	b = 8'hCA;
	#10;
	
	if (and_y !== 8'h82) begin
		$display("HATA: AND beklenen=82, gelen=%h", and_y);
		$finish;
	end

        if (or_y !== 8'hFA) begin
		$display("HATA: OR beklenen=FA, gelen=%h", or_y);
		$finish;
        end
	
        if (xor_y !== 8'h78) begin
                $display("HATA: XOR beklenen=78, gelen=%h", xor_y);
		$finish;
        end

        if (not_a !== 8'h4D) begin
		$display("HATA: NOT beklenen=4D, gelen=%h", not_a);
		$finish;
        end
	
	$display("PASS: Tum vektor islemleri dogru.");
	$finish;
end               
endmodule
