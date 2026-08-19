`timescale 1ns/1ps

module mux4_tb;

logic [7:0] a, b, c, d;
logic [1:0] select;
logic [7:0] y;

mux4 dut (
    .a(a),
    .b(b),
    .c(c),
    .d(d),
    .select(select),
    .y(y)
);

initial begin
    $dumpfile("mux4_dump.vcd");
    $dumpvars(0, mux4_tb);

    a = 8'h11;
    b = 8'h22;
    c = 8'h33;
    d = 8'h44;

    select = 2'b00;
    #10;
    if (y !== a) begin
        $display("HATA: select=00");
        $finish;
    end

    select = 2'b01;
    #10;
    if (y !== b) begin
        $display("HATA: select=01");
        $finish;
    end

    select = 2'b10;
    #10;
    if (y !== c) begin
        $display("HATA: select=10");
        $finish;
    end

    select = 2'b11;
    #10;
    if (y !== d) begin
        $display("HATA: select=11");
        $finish;
    end

    $display("PASS: mux4 dogru calisiyor.");
    $finish;
end

endmodule
