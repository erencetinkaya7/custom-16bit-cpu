`timescale 1ns/1ps

module counter4_tb ();

logic clk;
logic reset;
logic enable;
logic [3:0] count;

counter4 dut (
	.clk(clk),
	.reset(reset),
	.enable(enable),
	.count(count)
);

initial begin
	clk = 1'b0;
	forever #5 clk = ~clk;
end

initial begin 
	$dumpfile("counter4_dump.vcd");
	$dumpvars(0, counter4_tb);

	reset = 1'b1;
	enable = 1'b1;
	
	@(posedge clk);
	#1;

	if (count !== 4'b0000) begin
		$display("HATA: reset sonrasi count=0 olmali, gelen=%b", count);
		$finish;
	end
	
	reset = 1'b0;
	enable = 1'b1;

	@(posedge clk);
	#1;
	
        if (count !== 4'b0001) begin
            $display("HATA: ilk artistan sonra count=1 olmali, gelen=%b", count);
            $finish;
        end

    enable = 1'b0;

    @(posedge clk);
    #1;

    if (count !== 4'b0001) begin
        $display("HATA: enable=0 iken count=1 kalmali, gelen=%b", count);
        $finish;
    end

    enable = 1'b1;

    repeat (15) begin
        @(posedge clk);
    end
    #1;

    if (count !== 4'b0000) begin
        $display("HATA: 15 sonrasi sayac 0'a donmeli, gelen=%b", count);
        $finish;
    end

    $display("PASS: counter4 dogru calisiyor.");
    $finish;
end

endmodule
