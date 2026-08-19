`timescale 1ns/1ps

module program_counter_tb;

logic clk;
logic reset;
logic enable;

logic jump;
logic [7:0] jump_addr;

logic [7:0] pc;

program_counter #(
    .WIDTH(8)
) dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .pc(pc),
    .jump(jump),
    .jump_addr(jump_addr)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("program_counter.vcd");
    $dumpvars(0, program_counter_tb);

    reset = 1;
    enable = 0;

    #12;
    reset = 0;

    // Saymaya başla
    enable = 1;
    #40;

    // Durdur
    enable = 0;
    #20;

    // Tekrar devam et
    enable = 1;
    #30;

	// PC'yi başka bir adrese zıplat
	@(negedge clk);
	jump = 1;
	jump_addr = 8'd20;

	@(posedge clk);
	#1;

	if (pc == 20)
	    $display("PASS: jump -> pc = 20");
	else
	    $display("FAIL: jump sonrasi pc = %0d", pc);

	// Jump'i bırak, normal saymaya devam et
	@(negedge clk);
	jump = 0;
	enable = 1;

	@(posedge clk);
	#1;

	if (pc == 21)
	    $display("PASS: jump sonrasi pc = 21");
	else
	    $display("FAIL: pc = %0d", pc);

    $finish;
end

initial begin
    $monitor(
        "t=%0t reset=%b enable=%b pc=%0d",
        $time,
        reset,
        enable,
        pc
    );
end

endmodule
