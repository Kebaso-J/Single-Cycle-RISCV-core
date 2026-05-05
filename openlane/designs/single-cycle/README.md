OpenLane design skeleton for the Single-Cycle RV32I core

This directory is a minimal skeleton for running the OpenLane flow with the
`single-cycle` design name. Use this as a starting point — the actual OpenLane
flow and PDK are external to this repository.

Recommended structure inside OpenLane/designs/single-cycle:

- `rtl/` - your Verilog sources (you can symlink to `../../../../src`)
- `config/` - OpenLane config files (timing, floorplan hints, etc.)
- `lef/` `lib/` - technology LEF and liberty files (from skywater-pdk)
- `scripts/` - helper scripts for running the flow or converting memories

See `docs/openlane-setup.md` for detailed setup and run steps.