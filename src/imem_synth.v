//
//	imem_synth.v
//		Instruction Memory - Synthesis Wrapper (Blackbox)
//
// This is a placeholder/blackbox module for synthesis and hardening.
// During OpenLane synthesis, this module will be replaced with a ROM macro
// from the Sky130 PDK or generated via a ROM generator.
//
// For simulation, use imem.v (the behavioral version).
//

module imem(a, rd);
	input wire [31:0]	a;
	output wire [31:0]	rd;
	
	// Blackbox: OpenLane will map this to a physical ROM macro.
	// No implementation here — the macro is provided via LEF/GDS.
	
endmodule
