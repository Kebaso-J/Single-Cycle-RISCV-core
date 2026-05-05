
//
//	flopr.v
//		Resetable flip-flop
//
// -------------------------------- //

module flopr(d, q, clk, reset);
	parameter WIDTH = 32;
	parameter INIT = 0;

	input wire				reset, clk;
	input wire [WIDTH - 1:0]	d;
	output reg [WIDTH - 1:0]	q;
	
	always @(posedge clk, posedge reset) begin
		if (reset)
			q <= INIT;
		else
			q <= d;
	end

endmodule