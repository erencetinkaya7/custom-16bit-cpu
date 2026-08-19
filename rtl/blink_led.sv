module blink_led #(
	parameter int WIDTH = 2,
	parameter int MAX_VALUE = 3
) (
	input logic clk,
	input logic reset,
	output logic led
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

always_ff @(posedge clk) begin
	if (reset) begin
		led <= 1'b0;
	end else if (tick) begin
		led <= ~led;
	end
end

endmodule
