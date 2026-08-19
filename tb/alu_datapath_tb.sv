`timescale 1ns/1ps

module alu_datapath_tb;

logic clk;
logic reset;
logic load_a;
logic load_b;
logic [7:0] data_in;
logic [2:0] op;

logic [7:0] result;
logic zero;
logic equal;
logic carry;
logic overflow;
logic result_select;

alu_datapath #(
    .WIDTH(8)
) dut (
    .clk(clk),
    .reset(reset),
    .load_a(load_a),
    .load_b(load_b),
    .data_in(data_in),
    .op(op),
    .result_select(result_select),
    .result(result),
    .zero(zero),
    .equal(equal),
    .carry(carry),
    .overflow(overflow)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("alu_datapath_dump.vcd");
    $dumpvars(0, alu_datapath_tb);

    reset   = 1;
    load_a  = 0;
    load_b  = 0;
    data_in = 0;
    op      = 3'b000;
    result_select = 0;

    #12;
    reset = 0;

    // A = 5
    data_in = 8'd5;
    load_a  = 1;
    #10;
    load_a  = 0;

    // B = 3
    data_in = 8'd3;
    load_b  = 1;
    #10;
    load_b  = 0;

    // ADD: 5 + 3 = 8
    op = 3'b000;
    #1;

    if (result !== 8'd8) begin
        $display("HATA: ADD result=%d, beklenen=8", result);
        $finish;
    end

	// ALU sonucunu A'ya geri yaz: A = 8
	result_select = 1;
	load_a = 1;

	#10;

	load_a = 0;
	result_select = 0;

	// Artik A=8, B=3
	// SUB: 8 - 3 = 5
	op = 3'b001;
	#1;

	if (result !== 8'd5) begin
	    $display("HATA: feedback sonrasi result=%d, beklenen=5", result);
	    $finish;
	end

    // Register'lar veriyi tutuyor mu?
    data_in = 8'd99;
    #1;

    if (result !== 8'd5) begin
        $display("HATA: register degeri beklenmedik sekilde degisti");
        $finish;
    end

    $display("PASS: ALU datapath dogru calisiyor.");
    $finish;
end

endmodule
