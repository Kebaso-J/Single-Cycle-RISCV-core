
//
//	mux2.v
//		Adjustable data width mux 2
// -------------------------------- //


module mux2(a, b, sel, y);
	parameter WIDTH = 32;
	
	input wire [WIDTH - 1:0]	a, b;
	input wire 					sel;
	output wire [WIDTH - 1:0]	y;

	assign y = sel ? b : a;

endmodule