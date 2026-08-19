`timescale 1ns/1ps

module max2_tb;

logic [7:0] a;
logic [7:0] b;

logic [7:0] max_y;
logic       equal;

max2 dut (
    .a(a),
    .b(b),
    .max_y(max_y),
    .equal(equal)
);

initial begin
    $dumpfile("max2_dump.vcd");
    $dumpvars(0, max2_tb);

    // a daha büyük
    a = 8'hA0;
    b = 8'h20;
    #10;

    if (max_y !== 8'hA0 || equal !== 1'b0) begin
        $display("HATA: a>b durumu");
        $finish;
    end

    // b daha büyük
    a = 8'h15;
    b = 8'h80;
    #10;

    if (max_y !== 8'h80 || equal !== 1'b0) begin
        $display("HATA: b>a durumu");
        $finish;
    end

    // eşit
    a = 8'h55;
    b = 8'h55;
    #10;

    if (max_y !== 8'h55 || equal !== 1'b1) begin
        $display("HATA: a=b durumu");
        $finish;
    end

    $display("PASS: max2 dogru calisiyor.");
    $finish;
end

endmodule
