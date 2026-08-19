`timescale 1ns/1ps

module instruction_fields_tb;

logic [11:0] instruction;

logic [2:0] opcode;
logic [2:0] rd;
logic [2:0] rs1;
logic [2:0] rs2;

localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;
localparam logic [2:0] OP_AND = 3'b010;
localparam logic [2:0] OP_OR  = 3'b011;
localparam logic [2:0] OP_XOR = 3'b100;

instruction_fields dut (
    .instruction(instruction),
    .opcode(opcode),
    .rd(rd),
    .rs1(rs1),
    .rs2(rs2)
);

initial begin
    $dumpfile("instruction_fields.vcd");
    $dumpvars(0, instruction_fields_tb);

    // ADD r3, r1, r2
    instruction = 12'b000_011_001_010;
    #1;

    $display(
        "instruction=%b opcode=%b rd=%0d rs1=%0d rs2=%0d",
        instruction, opcode, rd, rs1, rs2
    );

    if (
        opcode == 3'b000 &&
        rd     == 3'd3   &&
        rs1    == 3'd1   &&
        rs2    == 3'd2
    )
        $display("PASS: ADD r3, r1, r2");
    else
        $display("FAIL");

	// SUB r5, r3, r1
	instruction = {OP_SUB, 3'd5, 3'd3, 3'd1};
	#1;

	if (
	    opcode == OP_SUB &&
	    rd     == 3'd5 &&
	    rs1    == 3'd3 &&
	    rs2    == 3'd1
	)
	    $display("PASS: SUB r5, r3, r1");
	else
	    $display("FAIL: SUB");

    $finish;
end

endmodule
