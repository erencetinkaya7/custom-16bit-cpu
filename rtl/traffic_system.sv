module traffic_system #(
    parameter int WIDTH = 2,
    parameter int MAX_VALUE = 3
) (
    input  logic clk,
    input  logic reset,
    output logic red,
    output logic yellow,
    output logic green
);

    logic tick;

    tick_generator #(
        .WIDTH(WIDTH),
        .MAX_VALUE(MAX_VALUE)
    ) tick_inst (
        .clk(clk),
        .reset(reset),
        .tick(tick)
    );

    traffic_light light_inst (
        .clk(clk),
        .reset(reset),
        .tick(tick),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

endmodule
