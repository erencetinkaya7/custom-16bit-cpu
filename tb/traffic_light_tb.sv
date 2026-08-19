`timescale 1ns/1ps

module traffic_light_tb;

logic clk;
logic reset;
logic tick;

logic red;
logic yellow;
logic green;

traffic_light dut (
    .clk(clk),
    .reset(reset),
    .tick(tick),
    .red(red),
    .yellow(yellow),
    .green(green)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("traffic_light_dump.vcd");
    $dumpvars(0, traffic_light_tb);

    reset = 1'b1;
    tick  = 1'b0;

    // Reset sonrasi RED
    @(posedge clk);
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: reset sonrasi RED olmali.");
        $finish;
    end

    reset = 1'b0;

    // tick yokken RED'de kalmali
    @(posedge clk);
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: tick=0 iken RED'de kalmali.");
        $finish;
    end

    // RED -> GREEN
    tick = 1'b1;

    @(posedge clk);
    #1;

    if (red !== 1'b0 || yellow !== 1'b0 || green !== 1'b1) begin
        $display("HATA: RED sonrasi GREEN olmali.");
        $finish;
    end

    // GREEN -> YELLOW
    @(posedge clk);
    #1;

    if (red !== 1'b0 || yellow !== 1'b1 || green !== 1'b0) begin
        $display("HATA: GREEN sonrasi YELLOW olmali.");
        $finish;
    end

    // YELLOW -> RED
    @(posedge clk);
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: YELLOW sonrasi RED olmali.");
        $finish;
    end

    // tick kapat, state sabit kalmali
    tick = 1'b0;

    repeat (2) begin
        @(posedge clk);
    end
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: tick=0 iken state degismemeli.");
        $finish;
    end

    $display("PASS: traffic light FSM dogru calisiyor.");
    $finish;
end

endmodule
