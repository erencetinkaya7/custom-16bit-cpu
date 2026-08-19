`timescale 1ns/1ps

module traffic_system_tb;

logic clk;
logic reset;

logic red;
logic yellow;
logic green;

traffic_system #(
    .WIDTH(2),
    .MAX_VALUE(3)
) dut (
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("traffic_system_dump.vcd");
    $dumpvars(0, traffic_system_tb);

    reset = 1'b1;

    @(posedge clk);
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: reset sonrasi RED olmali.");
        $finish;
    end

    reset = 1'b0;

    // Sayaç 0->1->2->3->0 yapar.
    // Tick oluşur, FSM tick'i sonraki posedge'da görür.
    repeat (5) begin
        @(posedge clk);
    end
    #1;

    if (red !== 1'b0 || yellow !== 1'b0 || green !== 1'b1) begin
        $display("HATA: ilk tick sonrasi GREEN olmali.");
        $finish;
    end

    repeat (4) begin
        @(posedge clk);
    end
    #1;

    if (red !== 1'b0 || yellow !== 1'b1 || green !== 1'b0) begin
        $display("HATA: ikinci tick sonrasi YELLOW olmali.");
        $finish;
    end

    repeat (4) begin
        @(posedge clk);
    end
    #1;

    if (red !== 1'b1 || yellow !== 1'b0 || green !== 1'b0) begin
        $display("HATA: ucuncu tick sonrasi RED olmali.");
        $finish;
    end

    $display("PASS: traffic_system tamamen dogru calisiyor.");
    $finish;
end

endmodule
