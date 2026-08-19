`timescale 1ns/1ps

module register8_tb;

logic       clk;
logic       reset;
logic       enable;
logic [7:0] d;
logic [7:0] q;

register8 dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .d(d),
    .q(q)
);

initial begin
	clk = 1'b0;
	forever #5 clk = ~clk;
end

initial begin
    $dumpfile("register8_dump.vcd");
    $dumpvars(0, register8_tb);

    reset  = 1'b1;
    enable = 1'b0;
    d      = 8'h00;

    @(posedge clk);
    #1;

    if (q !== 8'h00) begin
        $display("HATA: reset sonrasi q=00 olmali, gelen=%h", q);
        $finish;
    end

    reset  = 1'b0;
    enable = 1'b1;
    d      = 8'hA5;

    @(posedge clk);
    #1;

    if (q !== 8'hA5) begin
        $display("HATA: q=A5 olmali, gelen=%h", q);
        $finish;
    end

    enable = 1'b0;
    d      = 8'h3C;

    @(posedge clk);
    #1;

    if (q !== 8'hA5) begin
        $display("HATA: enable=0 iken q eski degeri korumali, gelen=%h", q);
        $finish;
    end

    enable = 1'b1;

    @(posedge clk);
    #1;

    if (q !== 8'h3C) begin
        $display("HATA: enable=1 iken q=3C olmali, gelen=%h", q);
        $finish;
    end

    reset  = 1'b1;
    enable = 1'b1;
    d      = 8'hFF;

    @(posedge clk);
    #1;

    if (q !== 8'h00) begin
        $display("HATA: reset aktifken q=00 olmali, gelen=%h", q);
        $finish;
    end

    $display("PASS: register8 dogru calisiyor.");
    $finish;
end

endmodule
