`timescale 1ns/1ps

module mini_cpu_tb;

logic clk;
logic reset;
logic [7:0] alu_result;
logic halted;

logic [7:0] halted_pc;

mini_cpu dut (
    .clk(clk),
    .reset(reset),
    .alu_result(alu_result),
    .halted(halted)
);


// Clock
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin
    $monitor(
        "t=%0t PC=%0d opcode=%b halted=%b r1=%0d r6=%0d",
        $time,
        dut.pc,
        dut.current_instruction[15:12],
        halted,
        dut.datapath_inst.register_file_inst.registers[1],
        dut.datapath_inst.register_file_inst.registers[6]
    );
end


initial begin

    $dumpfile("mini_cpu.vcd");
    $dumpvars(0, mini_cpu_tb);

    reset = 1;

    @(posedge clk);
    #1;
    reset = 0;


    // Program HALT'a kadar calissin
    wait (halted == 1'b1);

    #1;


    // Counter 5'e ulasmis olmali
    if (dut.datapath_inst.register_file_inst.registers[1] !== 8'd5) begin
        $display(
            "FAIL: r1 expected 5, got %0d",
            dut.datapath_inst.register_file_inst.registers[1]
        );
        $finish;
    end


    // 1+2+3+4+5 = 15
    if (dut.datapath_inst.register_file_inst.registers[6] !== 8'd15) begin
        $display(
            "FAIL: r6 expected 15, got %0d",
            dut.datapath_inst.register_file_inst.registers[6]
        );
        $finish;
    end


    // STORE sonucu RAM[20]'ye yazmis olmali
    if (dut.datapath_inst.data_memory_inst.memory[20] !== 8'd15) begin
        $display(
            "FAIL: RAM[20] expected 15, got %0d",
            dut.datapath_inst.data_memory_inst.memory[20]
        );
        $finish;
    end


    // LOAD sonucu r5'e geri getirmis olmali
    if (dut.datapath_inst.register_file_inst.registers[5] !== 8'd15) begin
        $display(
            "FAIL: r5 expected 15, got %0d",
            dut.datapath_inst.register_file_inst.registers[5]
        );
        $finish;
    end


    // HALT'tan sonra PC sabit kalmali
    halted_pc = dut.pc;

    repeat (4)
        @(posedge clk);

    #1;

    if (dut.pc !== halted_pc) begin
        $display(
            "FAIL: PC moved after HALT. old=%0d new=%0d",
            halted_pc,
            dut.pc
        );
        $finish;
    end


    $display("");
    $display("PASS: FINAL MINI CPU PROGRAM");
    $display("r1      = %0d", dut.datapath_inst.register_file_inst.registers[1]);
    $display("r6      = %0d", dut.datapath_inst.register_file_inst.registers[6]);
    $display("RAM[20] = %0d", dut.datapath_inst.data_memory_inst.memory[20]);
    $display("r5      = %0d", dut.datapath_inst.register_file_inst.registers[5]);
    $display("PC      = %0d", dut.pc);
    $display("");

    $finish;

end

endmodule

