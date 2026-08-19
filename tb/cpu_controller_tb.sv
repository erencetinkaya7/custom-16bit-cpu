`timescale 1ns/1ps

module instruction_datapath_tb;

logic clk;
logic reset;
logic [11:0] instruction;

logic [7:0] alu_result;

localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;

instruction_datapath dut (
    .clk(clk),
    .reset(reset),
    .instruction(instruction),
    .alu_result(alu_result)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("instruction_datapath.vcd");
    $dumpvars(0, instruction_datapath_tb);

    reset = 1;

    // Geçersiz instruction:
    // reset/test kurulurken register'a yazmasın.
    instruction = {3'b111, 3'd0, 3'd0, 3'd0};

    #12;
    reset = 0;

    // Sadece test için başlangıç değerleri
    dut.register_file_inst.registers[1] = 8'd5;
    dut.register_file_inst.registers[2] = 8'd3;

    // --------------------------------
    // ADD r3, r1, r2   => 5 + 3 = 8
    // --------------------------------

    @(negedge clk);
    instruction = {OP_ADD, 3'd3, 3'd1, 3'd2};

    // FSM WRITEBACK state'ine gelsin
    wait(dut.writeback == 1'b1);

    // WRITEBACK boyunca write_enable artık 1 olmalı
    if (dut.write_enable == 1'b1)
        $display("PASS: write_enable sadece WRITEBACK'te aktif");
    else
        $display("FAIL: write_enable aktif degil");

    // WRITEBACK'in sonundaki posedge'te r3'e yazılır
    @(posedge clk);
    #1;

    if (dut.register_file_inst.registers[3] == 8'd8)
        $display("PASS: ADD r3, r1, r2 -> r3 = 8");
    else
        $display(
            "FAIL: r3 = %0d",
            dut.register_file_inst.registers[3]
        );

    // --------------------------------
    // SUB r4, r3, r2   => 8 - 3 = 5
    // --------------------------------

    @(negedge clk);
    instruction = {OP_SUB, 3'd4, 3'd3, 3'd2};

    wait(dut.writeback == 1'b1);

    @(posedge clk);
    #1;

    if (dut.register_file_inst.registers[4] == 8'd5)
        $display("PASS: SUB r4, r3, r2 -> r4 = 5");
    else
        $display(
            "FAIL: r4 = %0d",
            dut.register_file_inst.registers[4]
        );

    $finish;
end

endmodule
