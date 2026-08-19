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


// Clock: 10 ns period
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin
    $dumpfile("instruction_datapath.vcd");
    $dumpvars(0, instruction_datapath_tb);

    // Başlangıç
    reset = 1;
    instruction = {3'b111, 3'd0, 3'd0, 3'd0};

    // Reset bir posedge'te uygulansın
    @(posedge clk);
    #1;

    reset = 0;

    // SADECE TEST İÇİN:
    // Registerlara başlangıç değerlerini elle koyuyoruz.
    dut.register_file_inst.registers[1] = 8'd5;
    dut.register_file_inst.registers[2] = 8'd3;


    // =========================================
    // ADD r3, r1, r2  => 5 + 3 = 8
    // =========================================

    @(negedge clk);
    instruction = {OP_ADD, 3'd3, 3'd1, 3'd2};

    // FSM WRITEBACK state'ine gelene kadar bekle
    wait(dut.writeback == 1'b1);

    // Combinational sinyallerin oturması için
    #1;

    if (dut.write_enable == 1'b1)
        $display("PASS: ADD write_enable WRITEBACK'te aktif");
    else
        $display("FAIL: ADD write_enable aktif degil");

    if (alu_result == 8'd8)
        $display("PASS: ADD ALU result = 8");
    else
        $display("FAIL: ADD ALU result = %0d", alu_result);

    // WRITEBACK state'inin sonundaki posedge'te yazılır
    @(posedge clk);
    #1;

    if (dut.register_file_inst.registers[3] == 8'd8)
        $display("PASS: ADD r3, r1, r2 -> r3 = 8");
    else
        $display(
            "FAIL: ADD sonrasi r3 = %0d",
            dut.register_file_inst.registers[3]
        );


    // =========================================
    // SUB r4, r3, r2  => 8 - 3 = 5
    // =========================================

    @(negedge clk);
    instruction = {OP_SUB, 3'd4, 3'd3, 3'd2};

    wait(dut.writeback == 1'b1);
    #1;

    if (dut.write_enable == 1'b1)
        $display("PASS: SUB write_enable WRITEBACK'te aktif");
    else
        $display("FAIL: SUB write_enable aktif degil");

    if (alu_result == 8'd5)
        $display("PASS: SUB ALU result = 5");
    else
        $display("FAIL: SUB ALU result = %0d", alu_result);

    @(posedge clk);
    #1;

    if (dut.register_file_inst.registers[4] == 8'd5)
        $display("PASS: SUB r4, r3, r2 -> r4 = 5");
    else
        $display(
            "FAIL: SUB sonrasi r4 = %0d",
            dut.register_file_inst.registers[4]
        );


    #10;
    $finish;
end

endmodule
