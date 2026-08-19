`timescale 1ns/1ps

module sequence_controller_tb;

logic clk;
logic reset;
logic start;

logic load_a;
logic load_b;
logic execute;
logic done;

sequence_controller dut (
    .clk(clk),
    .reset(reset),
    .start(start),
    .load_a(load_a),
    .load_b(load_b),
    .execute(execute),
    .done(done)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("sequence_controller.vcd");
    $dumpvars(0, sequence_controller_tb);

    reset = 1;
    start = 0;

    #12;
    reset = 0;

    // Bir süre IDLE'da kalsın
    #8;

    // FSM'i başlat
    start = 1;
    #10;
    start = 0;

    // LOAD_A -> LOAD_B -> EXECUTE -> DONE -> IDLE
    #50;

    $finish;
end

initial begin
    $monitor(
        "t=%0t reset=%b start=%b state=%0d load_a=%b load_b=%b execute=%b done=%b",
        $time,
        reset,
        start,
        dut.state,
        load_a,
        load_b,
        execute,
        done );
end

endmodule
