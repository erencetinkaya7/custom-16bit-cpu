`timescale 1ns/1ps

module latch_demo_tb;

logic [7:0] data;
logic       enable;
logic [7:0] y;

latch_demo dut (
    .data(data),
    .enable(enable),
    .y(y)
);

initial begin
    $dumpfile("latch_demo_dump.vcd");
    $dumpvars(0, latch_demo_tb);

    data = 8'hA5;
    enable = 1'b1;
    #10;

    data = 8'h3C;
    enable = 1'b0;
    #10;

    $display("enable=0 iken y=%h", y);
    $finish;
end

endmodule
