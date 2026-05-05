
//
//	adder.v
//		Parameterized combinational adder used throughout the datapath
//


module adder(a, b, y);
	// WIDTH controls the bit width of the addition.
	// The module is reused for 32-bit PC and ALU-related address calculations,
	// but can also be instantiated with smaller widths if needed.
	parameter WIDTH = 32;
	
	// Inputs to the combinational adder.
	// No clock or reset is used because this block computes its result directly
	// from the current values of a and b.
	input wire [WIDTH - 1:0]	a, b;

	// Sum output. The result is the natural WIDTH-bit wraparound of a + b.
	output wire [WIDTH - 1:0]	y;

	// Pure combinational addition.
	assign y = a + b;

endmodule