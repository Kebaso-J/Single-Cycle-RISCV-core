# Single-Cycle RV32I Core

This repository contains a single-cycle RV32I RISC-V core written in Verilog, together with testbenches and waveform-based simulation support.

The main documentation lives in [docs/info.md](docs/info.md).

## Quick Start

Run the full core simulation:

```bash
make top
```

Open the waveform:

```bash
make top-wave
```

Run the instruction memory testbench:

```bash
make imem
```

Open its waveform:

```bash
make imem-wave
```

## Project Layout

- `src/`: synthesizable Verilog source files
- `testbench/`: module testbenches and makefiles
- `docs/`: project documentation

## Documentation

See [docs/info.md](docs/info.md) for setup details, module overview, recommended reading, and simulation notes.

## Clean Up

Remove generated simulation artifacts with:

```bash
make clean
```
