module alu #(
	parameter int WIDTH = 8
) (
	input logic [WIDTH-1:0] a,
	input logic [WIDTH-1:0] b,
	input logic [2:0] op,
	output logic [WIDTH-1:0] result,
	output logic zero,
	output logic carry,
	output logic overflow,
	output logic equal
);
logic [WIDTH:0] extended_result;
localparam logic [2:0] OP_ADD = 3'b000;
localparam logic [2:0] OP_SUB = 3'b001;
localparam logic [2:0] OP_AND = 3'b010;
localparam logic [2:0] OP_OR  = 3'b011;
localparam logic [2:0] OP_XOR = 3'b100;

always_comb begin
    overflow = 1'b0;

    if (op == OP_ADD) begin
        overflow = (a[WIDTH-1] == b[WIDTH-1]) &&
                   (result[WIDTH-1] != a[WIDTH-1]);
    end
    else if (op == OP_SUB) begin
        overflow = (a[WIDTH-1] != b[WIDTH-1]) &&
                   (result[WIDTH-1] != a[WIDTH-1]);
    end
end

always_comb begin
    result          = '0;
    carry           = 1'b0;
    extended_result = '0;

    case (op)

        OP_ADD: begin
            extended_result = {1'b0, a} + {1'b0, b};
            result = extended_result[WIDTH-1:0];
            carry  = extended_result[WIDTH];
        end

        OP_SUB: result = a - b;
        OP_AND: result = a & b;
        OP_OR:  result = a | b;
        OP_XOR: result = a ^ b;

        default: result = '0;

    endcase
end

assign zero = (result == '0);
assign equal = (a == b);

endmodule
