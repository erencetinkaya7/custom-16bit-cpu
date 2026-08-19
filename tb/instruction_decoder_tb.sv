`timescale 1ns/1ps

module instruction_decoder_tb;

logic [2:0] opcode;

logic [2:0] alu_op;
logic       reg_write;

localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;
localparam logic [2:0] OP_AND = 3'b010;
localparam logic [2:0] OP_OR  = 3'b011;
localparam logic [2:0] OP_XOR = 3'b100;

instruction_decoder dut (
    .opcode(opcode),
    .alu_op(alu_op),
    .reg_write(reg_write)
);

initial begin
    // ADD
    opcode = OP_ADD;
    #1;

    if ((alu_op == 3'b000) && (reg_write == 1'b1))
        $display("PASS: ADD");
    else
        $display("FAIL: ADD");

    // SUB
    opcode = OP_SUB;
    #1;

    if ((alu_op == 3'b001) && (reg_write == 1'b1))
        $display("PASS: SUB");
    else
        $display("FAIL: SUB");

    // XOR
    opcode = OP_XOR;
    #1;

    if ((alu_op == 3'b100) && (reg_write == 1'b1))
        $display("PASS: XOR");
    else
        $display("FAIL: XOR");

    // Gecersiz opcode
    opcode = 3'b111;
    #1;

    if (reg_write == 1'b0)
        $display("PASS: invalid opcode -> no write");
    else
        $display("FAIL: invalid opcode");

    $finish;
end

endmodule
