module traffic_light (
    input  logic clk,
    input  logic reset,
    input  logic tick,
    output logic red,
    output logic yellow,
    output logic green
);

    typedef enum logic [1:0] {
        RED,
        GREEN,
        YELLOW
    } state_t;

    state_t state;
    state_t next_state;

    always_ff @(posedge clk) begin
        if (reset) begin
            state <= RED;
        end else if (tick) begin
            state <= next_state;
        end
    end

    always_comb begin
        case (state)

            RED: begin
                next_state = GREEN;
            end

            GREEN: begin
                next_state = YELLOW;
            end

            YELLOW: begin
                next_state = RED;
            end

            default: begin
                next_state = RED;
            end

        endcase
    end

    always_comb begin
        red    = 1'b0;
        yellow = 1'b0;
        green  = 1'b0;

        case (state)

            RED: begin
                red = 1'b1;
            end

            GREEN: begin
                green = 1'b1;
            end

            YELLOW: begin
                yellow = 1'b1;
            end

            default: begin
                red = 1'b1;
            end

        endcase
    end

endmodule
