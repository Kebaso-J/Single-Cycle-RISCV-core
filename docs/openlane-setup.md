OpenLane + SkyWater (sky130) quickstart for Single-Cycle RV32I

Purpose

This guide explains the minimal steps to run the OpenLane ASIC flow targeting the
SkyWater `sky130` process for the Single-Cycle RV32I project. It is intentionally
minimal — follow OpenLane and SkyWater PDK docs for full installation details.

Prerequisites

- Docker (recommended) or a Linux host where you can run OpenLane
- OpenLane repository: https://github.com/The-OpenROAD-Project/OpenLane
- SkyWater PDK (via OpenLane helper scripts or local install)
- Sufficient disk space (tens of GB for PDK and flow images)

High-level steps

1. Install OpenLane (Docker recommended)

```bash
# clone OpenLane and pull the official Docker image
git clone https://github.com/The-OpenROAD-Project/OpenLane.git
cd OpenLane
# pull image (may take several minutes)
docker pull efabless/openlane:latest
```

2. Prepare the SkyWater PDK inside OpenLane (OpenLane automates this):

```bash
# From the OpenLane directory
make pdk
```

3. Create a design folder inside OpenLane `designs/` or use the `-design` flag.
We recommend pointing OpenLane at a design name and symlinking your RTL into
`OpenLane/designs/<design>/rtl/`.

```bash
# from your project root (Single-Cycle-RISCV-core)
# create a local copy or symlink of the rtl folder into the OpenLane designs dir
# assuming OpenLane cloned at ~/OpenLane
ln -s "$(pwd)/src" ~/OpenLane/designs/single-cycle/rtl
```

4. Provide a minimal config for the flow. Create `OpenLane/config/<design>.tcl` or
place `config.json` in the design folder (see OpenLane docs). At minimum set the
clock port and period.

5. Run the flow

```bash
# from the OpenLane root
./flow.tcl -design single-cycle
```

Notes on memories

- Behavioral memories in `imem.v` and `dmem.v` must be mapped to physical
  memories for a real chip. OpenLane can infer SRAMs only if you provide the
  appropriate memory generator or replace memories with macros from the PDK.
- For instruction ROM (`imem`), consider using a ROM generator to create a
  hard macro or integrate an initialized memory macro in LEF/GDS.

What I'll prepare next for you

- A sample `openlane` design skeleton has been added in `openlane/designs/single-cycle/README.md`.

References

- OpenLane: https://github.com/The-OpenROAD-Project/OpenLane
- SkyWater PDK: https://github.com/google/skywater-pdk
