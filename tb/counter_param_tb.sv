`timescale 1ns/1ps

module counter_param_tb();

logic clk;
logic reset;
logic enable;
logic [7:0] count;
logic [3:0] count4;
logic overflow;
logic overflow4;

counter_param #( 
	.MAX_VALUE(99),
	.WIDTH(8)
) dut (
	.clk(clk),
	.reset(reset),
	.enable(enable),
	.overflow(overflow),
	.count(count)
);

counter_param #(.MAX_VALUE(9)) dut4 (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .count(count4),
    .overflow(overflow4)
);

initial begin
	clk = 1'b0;
	forever #5 clk = ~clk;
end

initial begin
    $dumpfile("counter_param_dump.vcd");
    $dumpvars(0, counter_param_tb);

    reset  = 1'b1;
    enable = 1'b0;

    @(posedge clk);
    #1;

    if (count !== 8'b00000000) begin
        $display("HATA: reset sonrasi count sifir degil: %b", count);
        $finish;
    end

    reset  = 1'b0;
    enable = 1'b1;

    repeat (5) begin
        @(posedge clk);
    end
    #1;

    if (count !== 8'd5) begin
        $display("HATA: 5 clock sonrasi count=5 olmali: %d", count);
        $finish;
    end

    enable = 1'b0;

    repeat (2) begin
        @(posedge clk);
    end
    #1;

    if (count !== 8'd5) begin
        $display("HATA: enable=0 iken count=5 kalmali: %d", count);
        $finish;
    end

	enable = 1'b1;

	repeat (15) begin
	    @(posedge clk);
	end
	#1;

	if (count !== 8'd20) begin
	    $display("HATA: 8 bit sayac 20 olmali: %d", count);
	    $finish;
	end

	if (count4 !== 4'd0) begin
	    $display("HATA: MAX_VALUE=9 olan sayac 0 olmali: %d", count4);
	    $finish;
	end

	
	$display("PASS: Farkli MAX_VALUE parametreleri dogru calisiyor.");	
	

	if (overflow !== 1'b0) begin
	    $display("HATA: 8 bit sayac tasma yapmamali.");
	    $finish;
	end

	if (overflow4 !== 1'b1) begin
	    $display("HATA: 4 bit sayac sifira donerken overflow=1 olmali.");
	    $finish;
	end

	@(posedge clk);
	#1;

	if (count4 !== 4'd1 || overflow4 !== 1'b0) begin
	    $display(
	        "HATA: Sonraki clockta count4=1 ve overflow4=0 olmali. count=%d overflow=%b",
	        count4,
	        overflow4
	    );
	    $finish;
	end

	$display("PASS: Overflow darbesi dogru calisiyor.");
	$finish;

end

endmodule
