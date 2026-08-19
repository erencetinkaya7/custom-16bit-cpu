`timescale 1ns/1ps

module instruction_unit_tb;

logic [11:0] instruction;

logic [2:0] rd;
logic [2:0] rs1;
logic [2:0] rs2;

logic [2:0] alu_op;
logic       reg_write;

localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;

instruction_unit dut (
    .instruction(instruction),

    .rd(rd),
    .rs1(rs1),
    .rs2(rs2),

    .alu_op(alu_op),
    .reg_write(reg_write)
);

initial begin
    // ADD r3, r1, r2
    instruction = {OP_ADD, 3'd3, 3'd1, 3'd2};
    #1;

    if (
        rd        == 3'd3 &&
        rs1       == 3'd1 &&
        rs2       == 3'd2 &&
        alu_op    == 3'b000 &&
        reg_write == 1'b1
    )
        $display("PASS: ADD r3, r1, r2");
    else
        $display("FAIL: ADD");

    // SUB r5, r3, r1
    instruction = {OP_SUB, 3'd5, 3'd3, 3'd1};
    #1;

    if (
        rd        == 3'd5 &&
        rs1       == 3'd3 &&
        rs2       == 3'd1 &&
        alu_op    == 3'b001 &&
        reg_write == 1'b1
    )
        $display("PASS: SUB r5, r3, r1");
    else
        $display("FAIL: SUB");

    // Gecersiz opcode
    instruction = {3'b111, 3'd2, 3'd4, 3'd6};
    #1;

    if (reg_write == 1'b0)
        $display("PASS: invalid instruction -> no write");
    else
        $display("FAIL: invalid instruction");

    $finish;
end

endmodule
