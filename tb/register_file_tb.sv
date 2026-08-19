`timescale 1ns/1ps

module register_file_tb;

logic clk;
logic reset;

logic [2:0] read_addr1;
logic [2:0] read_addr2;

logic [2:0] write_addr;
logic [7:0] write_data;
logic write_enable;

logic [7:0] read_data1;
logic [7:0] read_data2;

register_file dut (
    .clk(clk),
    .reset(reset),

    .read_addr1(read_addr1),
    .read_addr2(read_addr2),

    .write_addr(write_addr),
    .write_data(write_data),
    .write_enable(write_enable),

    .read_data1(read_data1),
    .read_data2(read_data2)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("register_file.vcd");
    $dumpvars(0, register_file_tb);

    reset = 1;
    write_enable = 0;
    write_addr = 0;
    write_data = 0;
    read_addr1 = 0;
    read_addr2 = 0;

    // Reset'i bir clock kenarında uygula
    #12;
    reset = 0;

    // r3 <- 42
    @(negedge clk);
    write_addr = 3;
    write_data = 42;
    write_enable = 1;

    @(posedge clk);
    #1;

    write_enable = 0;

    // r3'ü oku
    read_addr1 = 3;
    #1;

    if (read_data1 == 42)
        $display("PASS: r3 = 42");
    else
        $display("FAIL: r3 = %0d", read_data1);

    // r5 <- 99
    @(negedge clk);
    write_addr = 5;
    write_data = 99;
    write_enable = 1;

    @(posedge clk);
    #1;

    write_enable = 0;

    // Aynı anda r3 ve r5 oku
    read_addr1 = 3;
    read_addr2 = 5;
    #1;

    if ((read_data1 == 42) && (read_data2 == 99))
        $display("PASS: r3 = 42, r5 = 99");
    else
        $display("FAIL: r3 = %0d, r5 = %0d",
                 read_data1, read_data2);

    // write_enable=0 iken r3 değişmemeli
    @(negedge clk);
    write_addr = 3;
    write_data = 77;
    write_enable = 0;

    @(posedge clk);
    #1;

    read_addr1 = 3;
    #1;

    if (read_data1 == 42)
        $display("PASS: write_enable=0, r3 degismedi");
    else
        $display("FAIL: r3 beklenmedik sekilde degisti: %0d",
                 read_data1);

    #10;
    $finish;
end

endmodule
