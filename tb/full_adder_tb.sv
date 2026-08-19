`timescale 1ns/1ps

module full_adder_tb;

logic a;
logic b;
logic carry_in;

logic sum;
logic carry_out;

logic [1:0] expected;
integer i;

full_adder dut (
    .a(a),
    .b(b),
    .carry_in(carry_in),
    .sum(sum),
    .carry_out(carry_out)
);

initial begin
    $dumpfile("full_adder_dump.vcd");
    $dumpvars(0, full_adder_tb);

    for (i = 0; i < 8; i = i + 1) begin
    {a, b, carry_in} = i[2:0];

    expected = {1'b0, a}
             + {1'b0, b}
             + {1'b0, carry_in};

    #10;

    if ({carry_out, sum} !== expected) begin
        $display(
            "HATA: a=%b b=%b carry_in=%b beklenen=%b gelen=%b",
            a, b, carry_in, expected, {carry_out, sum}
        );
        $finish;
    end
end

    $display("PASS: Full adder tum kombinasyonlarda dogru.");
    $finish;
end

endmodule
