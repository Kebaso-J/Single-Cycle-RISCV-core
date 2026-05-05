# Single-Cycle RV32I Core Usage

This project contains a single-cycle RV32I RISC-V core written in Verilog, along with simulation testbenches and waveform dumping for GTKWave.

This file is the main documentation for the project. Start here for architecture notes, run instructions, and reference links.

## Requirements

The simulation flow that was verified in this workspace uses Ubuntu WSL with:

- Icarus Verilog: `iverilog` and `vvp`
- GTKWave: `gtkwave`

If you already have those installed in Ubuntu WSL, you can run the project directly from there.

## Project Layout

- `src/`: synthesizable Verilog source files
- `testbench/`: module testbenches and per-bench makefiles
- `docs/`: project documentation

## Module Overview

The design is organized around a top-level wrapper and a set of reusable modules:

- `Top` in `src/top.v` connects the CPU core to instruction memory and data memory.
- `Single_Cycle_RV32I` in `src/single-cycle-RV32I.v` ties the datapath and control logic together.
- `datapath` in `src/datapath.v` contains the register file, PC logic, ALU, immediate generation, and muxing for the single-cycle datapath.
- `control_logic` in `src/control_logic.v` decodes the instruction and generates the control signals for the datapath and memories.
- `regfile` in `src/regfile.v` stores the 32 general-purpose registers.
- `dmem` in `src/dmem.v` implements the byte-addressable data memory used by load and store instructions.
- `imem` in `src/imem.v` implements instruction memory and loads program contents from `src/imem.dat`.
- `alu32`, `adder`, `mux2`, `mux4`, `extend`, and `flopr` provide the arithmetic, selection, immediate-extension, and register-storage blocks used by the core.

At a high level, the instruction memory feeds `Top`, `Top` passes the fetched instruction into the core, the control logic decodes it, and the datapath executes it in one cycle before writing back results or updating the PC.

## How To Run

All commands below assume you are in the repository root.

### Top-Level Core Simulation

Build and run the full core simulation:

```bash
make top
```

This compiles the top-level testbench and runs the simulation, producing `top_tb.vcd` in `testbench/top-module/`.

### Open the Waveform

After the simulation finishes, open the VCD in GTKWave:

```bash
make top-wave
```

You can also open the file directly:

```bash
gtkwave testbench/top-module/top_tb.vcd
```

### Instruction Memory Testbench

Run the instruction memory testbench:

```bash
make imem
```

Open the waveform with:

```bash
make imem-wave
```

### Other Testbenches

The same pattern is available for the other benches:

```bash
make datapath
make datapath-wave
make flopr
make flopr-wave
```

## Notes

- The instruction memory reads from `src/imem.dat` through the path defined in `src/imem.v`.
- The VCD file already includes the main datapath and register-file signals exposed by the testbench.
- When running in WSL, GTKWave may print some GUI-related warnings depending on the display setup, but the simulation output and VCD generation still complete correctly.

## Recommended Reading

Useful references for the RV32I architecture, toolchain flow, and simulation workflow:

- [RISC-V Technical Specifications](https://riscv.atlassian.net/wiki/spaces/HOME/pages/16154769/RISC-V+Technical+Specifications)
- [RISC-V Unprivileged ISA Specification](https://github.com/riscv/riscv-isa-manual)
- [RISC-V GNU Toolchain](https://github.com/riscv-collab/riscv-gnu-toolchain)
- [Icarus Verilog](https://steveicarus.github.io/iverilog/)
- [GTKWave](https://gtkwave.sourceforge.net/)

For a deeper understanding of the CPU structure, review the `Architecture` and `Module Overview` sections above, then trace the data path through `src/top.v`, `src/single-cycle-RV32I.v`, and `src/datapath.v`.

## Clean Up

To remove generated simulation artifacts:

```bash
make clean
```

This removes generated `.out` and `.vcd` files from the testbench folders.
