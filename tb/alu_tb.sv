`timescale 1ns/1ps

module alu_tb;

logic [7:0] a;
logic [7:0] b;
logic [2:0] op;
logic [7:0] result;
logic zero;
logic equal;
logic carry;
logic overflow;

alu #(
    .WIDTH(8)
) dut (
    .a(a),
    .b(b),
    .op(op),
    .result(result),
    .zero(zero),
    .equal(equal),
    .carry(carry),
    .overflow(overflow)
);

task check_alu(
    input logic [7:0] test_a,
    input logic [7:0] test_b,
    input logic [2:0] test_op,
    input logic [7:0] expected,
    input logic       expected_zero,
    input logic       expected_equal,
    input logic expected_carry,
    input logic expected_overflow
);
begin
    a  = test_a;
    b  = test_b;
    op = test_op;

    #1;

    if (result !== expected ||
        zero   !== expected_zero ||
        equal  !== expected_equal ||
	carry  !== expected_carry ||
        overflow !== expected_overflow) begin
	$display(
            "HATA: a=%d b=%d op=%b result=%d zero=%b equal=%b carry=%b overflow=%b",
            a, b, op, result, zero, equal, carry, overflow
        );
        $finish;
    end
end
endtask

initial begin
    $dumpfile("alu_dump.vcd");
    $dumpvars(0, alu_tb);

	check_alu(8'd5,   8'd3, 3'b000, 8'd8, 1'b0, 1'b0, 1'b0, 1'b0);
	check_alu(8'd255, 8'd1, 3'b000, 8'd0, 1'b1, 1'b0, 1'b1, 1'b0);
	check_alu(8'd127, 8'd1, 3'b000, 8'd128, 1'b0, 1'b0, 1'b0, 1'b1);
	check_alu(8'd9,   8'd4, 3'b001, 8'd5, 1'b0, 1'b0, 1'b0, 1'b0);
	check_alu(
    8'b10000000,  // -128
    8'b00000001,  // +1
    3'b001,       // SUB
    8'b01111111,  // +127
    1'b0,         // zero
    1'b0,         // equal
    1'b0,         // carry
    1'b1          // overflow
);
    $display("PASS: ALU tum islemleri dogru.");
    $finish;
end

endmodule
