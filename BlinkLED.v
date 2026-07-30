/ =======================
// blink.v (Verilog Source)
// =======================
module blink (
    input wire clk,        // Clock input
    output reg led         // LED output
);

    reg [24:0] counter = 0;

    always @(posedge clk) begin
        counter <= counter + 1;
        if (counter == 25_000_000) begin
            led <= ~led;   // Toggle LED
            counter <= 0;
        end
    end
endmodule