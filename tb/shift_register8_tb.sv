`timescale 1ns/1ps

module shift_register8_tb;

logic       clk;
logic       reset;
logic       enable;
logic       load;
logic       serial_in;
logic [7:0] parallel_in;
logic       serial_out;
logic [7:0] q;

shift_register #(
    .WIDTH(8)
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
    $dumpfile("shift_register8_dump.vcd");
    $dumpvars(0, shift_register8_tb);

    reset       = 1'b1;
    enable      = 1'b0;
    load        = 1'b0;
    serial_in   = 1'b0;
    parallel_in = 8'b00000000;

    @(posedge clk);
    #1;

    if (q !== 8'b00000000) begin
        $display("HATA: reset sonrasi q sifir olmali, gelen=%b", q);
        $finish;
    end

    reset       = 1'b0;
    load        = 1'b1;
    parallel_in = 8'b10100101;

    @(posedge clk);
    #1;

    if (q !== 8'b10100101) begin
        $display("HATA: parallel load yanlis, gelen=%b", q);
        $finish;
    end

    if (serial_out !== 1'b1) begin
        $display("HATA: q[7]=1 oldugu icin serial_out=1 olmali.");
        $finish;
    end

    load      = 1'b0;
    enable    = 1'b1;
    serial_in = 1'b1;

    @(posedge clk);
    #1;

    if (q !== 8'b01001011) begin
        $display("HATA: ilk kaydirma yanlis, gelen=%b", q);
        $finish;
    end

    serial_in = 1'b0;

    @(posedge clk);
    #1;

    if (q !== 8'b10010110) begin
        $display("HATA: ikinci kaydirma yanlis, gelen=%b", q);
        $finish;
    end

    $display("PASS: 8 bit parametrik shift register dogru calisiyor.");
    $finish;
end

endmodule
