# ELEC490 — Solar-Powered Charging System

This is the consolidated working KiCad project: the refined PCB and its matching
hierarchical (functional-block) schematic. The original design files are unchanged.

## Open the project

Use KiCad 10 (validated using 10.0.9). Open `ELEC490.kicad_pro` in the KiCad
project manager, then launch the Schematic Editor or PCB Editor.

The root schematic `ELEC490.kicad_sch` links these five functional sheets:

- `PV_Input.kicad_sch` — PV input and sensing
- `Boost_Power.kicad_sch` — boost power stage
- `Gate_Driver.kicad_sch` — gate driver
- `Charge_Output.kicad_sch` — output sensing and filter
- `Mechanical.kicad_sch` — mechanical

`ELEC490.kicad_pcb` is the refined board. Custom symbol and footprint libraries,
project-relative library tables, project settings and custom DRC rules are included.
Keep these files together. Standard KiCad libraries are expected to be installed.
The optional Würth inductor 3D model uses the external variable
`WE_3DMODEL_DIR`; set it up if a 3D model is needed. It does not affect the
schematic or board connectivity.

## Collaboration

Commit this folder as a unit. Avoid editing the same sheet simultaneously;
coordinate changes to the root schematic, PCB, libraries and rules.
Pull before working, commit and push your changes, and coordinate when updating
the PCB from the schematic. The .gitignore excludes personal settings, lock
files and local backups.

## Validation (29 December 2026)

- ERC: 0 active errors, 0 active warnings; the existing UCC27511A output-pin
  exclusion is documented in docs/ERC_Exclusions.txt.
- DRC: 2 active errors (HS1/Q1 and HS2/D1 courtyard overlaps), 0 warnings.
- Unconnected pads: 0.
- Schematic/PCB parity issues: 0.

The two heatsink overlaps remain active and intentionally have not been excluded.
Verify mechanical fit, electrically insulating mounting hardware and insulation
before manufacturing/energizing. Thermal performance, EMI and other pre-production
checks still require validation. Passing the configured electrical design rules
does not establish safety or performance.

The docs folder includes the PCB PDF, prior copper audits and fresh ERC/DRC reports.
