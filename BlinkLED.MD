## 🔦 Blink LED Project

### 📝 Overview
The **Blink LED** project demonstrates basic GPIO control on an FPGA board. It toggles an onboard LED at a fixed interval using a simple counter. This is often the first project to verify toolchain setup and board functionality.

---

### 📂 Files
- `src/blink.v` → Verilog source code  
- `sim/blink_tb.v` → Testbench for simulation  
- `constraints/blink.xdc` → Pin mapping for the LED and clock  

---

### 💻 Verilog Code Example
```verilog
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
```

---

### 🧪 Simulation Notes
- The testbench (`blink_tb.v`) simulates the clock and observes LED toggling.  
- Use ModelSim or Vivado Simulator to run the testbench.  
- Expected waveform: LED toggles after the counter reaches the threshold.  

---

### ⚙️ Deployment
1. Map the LED pin in `constraints/blink.xdc`.  
2. Synthesize and implement the design in Vivado.  
3. Generate the bitstream and program the FPGA board.  
4. Observe the onboard LED blinking at ~1 Hz.  
