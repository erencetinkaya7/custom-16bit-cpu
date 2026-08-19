`timescale 1ns/1ps

module tick_generator_tb;

logic clk;
logic reset;
logic tick;

tick_generator #(
    .WIDTH(2),
    .MAX_VALUE(3)
) dut (
    .clk(clk),
    .reset(reset),
    .tick(tick)
);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("tick_generator_dump.vcd");
    $dumpvars(0, tick_generator_tb);

    reset = 1'b1;

    @(posedge clk);
    #1;

    if (tick !== 1'b0) begin
        $display("HATA: reset sonrasi tick=0 olmali.");
        $finish;
    end

    reset = 1'b0;
	
    repeat (3) begin
        @(posedge clk);
        #1;

        if (tick !== 1'b0) begin
            $display("HATA: tick erken geldi.");
            $finish;
        end
    end

    @(posedge clk);
    #1;

    if (tick !== 1'b1) begin
        $display("HATA: 4. clockta tick=1 olmali.");
        $finish;
    end

    @(posedge clk);
    #1;

    if (tick !== 1'b0) begin
        $display("HATA: tick sadece bir clock surmeli.");
        $finish;
    end

    $display("PASS: tick generator dogru calisiyor.");
    $finish;
end

endmodule
