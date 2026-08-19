`timescale 1ns/1ps

module processing_system_tb;

parameter int WIDTH = 8;

logic clk;
logic reset;
logic start;

logic [WIDTH-1:0] a_in;
logic [WIDTH-1:0] b_in;
logic [2:0] op;

logic [WIDTH-1:0] result_out;
logic done;

localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;

processing_system #(
    .WIDTH(WIDTH)
) dut (
    .clk(clk),
    .reset(reset),
    .start(start),
    .a_in(a_in),
    .b_in(b_in),
    .op(op),
    .result_out(result_out),
    .done(done)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

task automatic run_test(
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    input logic [2:0] operation,
    input logic [WIDTH-1:0] expected
);
begin
    @(negedge clk);

    a_in = a;
    b_in = b;
    op = operation;
    start = 1;

    @(negedge clk);
    start = 0;

    wait(done == 1'b1);
    #1;

    if (result_out === expected)
        $display("PASS: a=%0d b=%0d result=%0d",
                 a, b, result_out);
    else
        $display("FAIL: a=%0d b=%0d result=%0d expected=%0d",
                 a, b, result_out, expected);

    // DONE -> IDLE geçişini bekle
    @(posedge clk);
    #1;
end
endtask

initial begin
    $dumpfile("processing_system.vcd");
    $dumpvars(0, processing_system_tb);

    reset = 1;
    start = 0;
    a_in = 0;
    b_in = 0;
    op = OP_ADD;

    #12;
    reset = 0;

    run_test(8'd5, 8'd3, OP_ADD, 8'd8);
    run_test(8'd10, 8'd4, OP_SUB, 8'd6);

    #10;
    $finish;
end

endmodule
