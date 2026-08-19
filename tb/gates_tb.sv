`timescale 1ns/1ps

module gates_tb();

logic a;
logic b;

logic and_y;
logic or_y;
logic xor_y;
logic not_a;

gates dut (
	.a(a),
	.b(b),
	.and_y(and_y),
	.or_y(or_y),
	.xor_y(xor_y),
	.not_a(not_a)
);

initial begin
	$dumpfile("dump.vcd");
	$dumpvars(0, gates_tb);
	
	a = 0;
	b = 0;
	#10;
	if ({and_y, or_y, xor_y, not_a} !== 4'b0001) begin
		$display("HATA: a=0, b=0");
		$finish;
	end
  
        a = 0;
        b = 1;
        #10;

        if ({and_y, or_y, xor_y, not_a} !== 4'b0111) begin
            $display("HATA: a=0, b=1");
            $finish;
        end

        a = 1;
        b = 0;
        #10;

        if ({and_y, or_y, xor_y, not_a} !== 4'b0110) begin
            $display("HATA: a=1, b=0");
            $finish;
        end
        a = 1;
        b = 1;
        #10;

        if ({and_y, or_y, xor_y, not_a} !== 4'b1100) begin
            $display("HATA: a=1, b=1");
            $finish;
        end

        $display("PASS: Tum giris kombinasyonlari dogru.");
        $finish;
end
endmodule
