// =======================
// blink.xdc (Constraints)
// =======================
# Clock input pin (adjust to your board’s clock pin)
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

# LED output pin (adjust to your board’s LED pin)
set_property PACKAGE_PIN U16 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]