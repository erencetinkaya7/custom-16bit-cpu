`timescale 1ns/1ps

module controlled_datapath_tb;

logic clk;
logic reset;
logic [2:0] command;
logic [7:0] data_in;

logic [7:0] result;
logic zero;
logic equal;
logic carry;
logic overflow;

localparam logic [2:0] CMD_IDLE     = 3'b000;
localparam logic [2:0] CMD_LOAD_A   = 3'b001;
localparam logic [2:0] CMD_LOAD_B   = 3'b010;
localparam logic [2:0] CMD_ADD      = 3'b011;
localparam logic [2:0] CMD_SUB      = 3'b100;
localparam logic [2:0] CMD_ADD_TO_A = 3'b101;

controlled_datapath #(
    .WIDTH(8)
) dut (
    .clk(clk),
    .reset(reset),
    .command(command),
    .data_in(data_in),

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
    $dumpfile("controlled_datapath_dump.vcd");
    $dumpvars(0, controlled_datapath_tb);

    reset   = 1;
    command = CMD_IDLE;
    data_in = 0;

    #12;
    reset = 0;

    // A = 5
    data_in = 8'd5;
    command = CMD_LOAD_A;
    #10;

    // B = 3
    data_in = 8'd3;
    command = CMD_LOAD_B;
    #10;

    // 5 + 3 = 8
    command = CMD_ADD;
    #1;

    if (result !== 8'd8) begin
        $display("HATA: ADD result=%d, beklenen=8", result);
        $finish;
    end

    // ADD sonucunu A'ya geri yaz
    command = CMD_ADD_TO_A;
    #10;

    // Artik A=8, B=3
    command = CMD_SUB;
    #1;

    if (result !== 8'd5) begin
        $display("HATA: SUB result=%d, beklenen=5", result);
        $finish;
    end

    $display("PASS: Controlled datapath dogru calisiyor.");
    $finish;
end

endmodule
