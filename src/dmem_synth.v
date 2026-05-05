//
//	dmem_synth.v
//		Data Memory - Synthesis Wrapper (Blackbox)
//
// This is a placeholder/blackbox module for synthesis and hardening.
// During OpenLane synthesis, this module will be replaced with an SRAM macro
// from the Sky130 PDK or generated via an SRAM generator (e.g., OpenRAM).
//
// For simulation, use dmem.v (the behavioral version).
//

module dmem(a, rd, wd, clk, we, mode, reset);
	input wire 			clk, we, reset;
	input wire [2:0]	mode;
	input wire [31:0]	a, wd;
	output wire [31:0]	rd;
	
	// Blackbox: OpenLane will map this to a physical SRAM macro.
	// No implementation here — the macro is provided via LEF/GDS.
	
endmodule
