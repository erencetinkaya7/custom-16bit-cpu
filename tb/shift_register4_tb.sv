`timescale 1ns/1ps

module shift_register4_tb;

logic       clk;
logic       reset;
logic       enable;
logic       load;
logic       serial_in;
logic [3:0] parallel_in;
logic       serial_out;
logic [3:0] q;

shift_register #(
    .WIDTH(4)
) dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .load(load),
    .serial_in(serial_in),
    .parallel_in(parallel_in),
    .serial_out(serial_out),
    .q(q)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("shift_register4_dump.vcd");
    $dumpvars(0, shift_register4_tb);

    reset       = 1'b1;
    enable      = 1'b0;
    load        = 1'b0;
    serial_in   = 1'b0;
    parallel_in = 4'b0000;

    // Reset testi
    @(posedge clk);
    #1;

    if (q !== 4'b0000) begin
        $display("HATA: reset sonrasi q=0000 olmali, gelen=%b", q);
        $finish;
    end

    // Paralel yükleme testi
    // enable=1 olmasına rağmen load daha öncelikli
    reset       = 1'b0;
    enable      = 1'b1;
    load        = 1'b1;
    parallel_in = 4'b1101;
    serial_in   = 1'b0;

    @(posedge clk);
    #1;

    if (q !== 4'b1101) begin
        $display("HATA: parallel load sonrasi q=1101 olmali, gelen=%b", q);
        $finish;
    end

    // Seri kaydırma: sağdan 0 girsin
    load      = 1'b0;
    enable    = 1'b1;
    serial_in = 1'b0;

    @(posedge clk);
    #1;

    if (q !== 4'b1010) begin
        $display("HATA: ilk kaydirmadan sonra q=1010 olmali, gelen=%b", q);
        $finish;
    end

    if (serial_out !== 1'b1) begin
        $display("HATA: q=1010 iken serial_out=1 olmali.");
        $finish;
    end

    // Seri kaydırma: sağdan 1 girsin
    serial_in = 1'b1;

    @(posedge clk);
    #1;

    if (q !== 4'b0101) begin
        $display("HATA: ikinci kaydirmadan sonra q=0101 olmali, gelen=%b", q);
        $finish;
    end

    if (serial_out !== 1'b0) begin
        $display("HATA: q=0101 iken serial_out=0 olmali.");
        $finish;
    end

    // Enable kapalıyken değer korunmalı
    enable    = 1'b0;
    serial_in = 1'b1;

    @(posedge clk);
    #1;

    if (q !== 4'b0101) begin
        $display("HATA: enable=0 iken q=0101 kalmali, gelen=%b", q);
        $finish;
    end

    // Reset önceliği testi:
    // reset, load ve enable aynı anda 1
    reset       = 1'b1;
    load        = 1'b1;
    enable      = 1'b1;
    parallel_in = 4'b1111;

    @(posedge clk);
    #1;

    if (q !== 4'b0000) begin
        $display("HATA: reset en oncelikli olmali, gelen=%b", q);
        $finish;
    end

    $display("PASS: parallel load ve shift register dogru calisiyor.");
    $finish;
end

endmodule
