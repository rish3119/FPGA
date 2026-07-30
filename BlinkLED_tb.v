// =======================
// blink_tb.v (Testbench)
// =======================
`timescale 1ns/1ps

module blink_tb;
    reg clk = 0;
    wire led;

    // Instantiate the DUT (Device Under Test)
    blink uut (
        .clk(clk),
        .led(led)
    );

    // Clock generation
    always #10 clk = ~clk; // 50 MHz clock (20 ns period)

    initial begin
        $dumpfile("blink_tb.vcd");
        $dumpvars(0, blink_tb);
        #1000000 $finish; // Run simulation for a set time
    end
endmodule