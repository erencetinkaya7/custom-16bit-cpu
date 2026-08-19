module tick_generator #(
    parameter int WIDTH = 4,
    parameter int MAX_VALUE = 9
) (
    input  logic clk,
    input  logic reset,
    output logic tick
);

logic [WIDTH-1:0] count;

counter_param #(
    .WIDTH(WIDTH),
    .MAX_VALUE(MAX_VALUE)
) counter_inst (
    .clk(clk),
    .reset(reset),
    .enable(1'b1),
    .count(count),
    .overflow(tick)
);

endmodule
