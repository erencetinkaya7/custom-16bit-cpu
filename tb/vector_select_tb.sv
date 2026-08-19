`timescale 1ns/1ps

module vector_select_tb ();

logic [7:0] data;

logic bit_3;
logic [3:0] upper_nibble;
logic [3:0] lower_nibble;
logic [7:0] swapped_nibbles;

vector_select dut (
    .data(data),
    .bit_3(bit_3),
    .upper_nibble(upper_nibble),
    .lower_nibble(lower_nibble),
    .swapped_nibbles(swapped_nibbles)
);

initial begin
    $dumpfile("vector_select_dump.vcd");
    $dumpvars(0, vector_select_tb);

    data = 8'hB2;
    #10;

    if (bit_3 !== 1'b0) begin
        $display("HATA: bit_3 beklenen=0, gelen=%b", bit_3);
        $finish;
    end

    if (upper_nibble !== 4'hB) begin
        $display("HATA: upper_nibble beklenen=B, gelen=%h", upper_nibble);
        $finish;
    end

    if (lower_nibble !== 4'h2) begin
        $display("HATA: lower_nibble beklenen=2, gelen=%h", lower_nibble);
        $finish;
    end

    if (swapped_nibbles !== 8'h2B) begin
        $display("HATA: swapped_nibbles beklenen=2B, gelen=%h",
                 swapped_nibbles);
        $finish;
    end

    $display("PASS: Bit secme ve parcalama islemleri dogru.");
    $finish;
end

endmodule
