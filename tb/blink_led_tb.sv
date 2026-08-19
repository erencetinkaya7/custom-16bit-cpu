`timescale 1ns/1ps

module blink_led_tb;

logic clk;
logic reset;
logic led;

blink_led #(
    .WIDTH(2),
    .MAX_VALUE(3)
) dut (
    .clk(clk),
    .reset(reset),
    .led(led)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("blink_led_dump.vcd");
    $dumpvars(0, blink_led_tb);

    reset = 1'b1;

    @(posedge clk);
    #1;

    if (led !== 1'b0) begin
        $display("HATA: reset sonrasi led=0 olmali.");
        $finish;
    end

    reset = 1'b0;

    // Tick oluşsun ve LED onu bir sonraki clockta görsün
    repeat (5) begin
        @(posedge clk);
    end
    #1;

    if (led !== 1'b1) begin
        $display("HATA: ilk tick sonrasi led=1 olmali.");
        $finish;
    end

    repeat (4) begin
        @(posedge clk);
    end
    #1;

    if (led !== 1'b0) begin
        $display("HATA: ikinci tick sonrasi led=0 olmali.");
        $finish;
    end

    $display("PASS: blink_led dogru calisiyor.");
    $finish;
end

endmodule
