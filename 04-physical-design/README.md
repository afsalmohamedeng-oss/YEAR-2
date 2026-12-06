# 04 - Physical Design

**Purpose:** My specialization track #2. Learn to *build* a chip that meets timing, power, area.

## Roadmap
- [ ] CMOS Basics: NMOS/PMOS, Inverter, NAND/NOR using transistors
- [ ] Standard Cells, Libraries (.lib, .lef), Technology Nodes (concept)
- [ ] Synthesis: Yosys (free) — RTL → Gate-level Netlist
- [ ] STA: OpenSTA (free) — Setup/Hold, Slack, Critical Path
- [ ] Constraints: SDC (clock, input/output delays)
- [ ] Floorplanning, Placement, CTS, Routing (concepts)
- [ ] DRC / LVS, Parasitic Extraction (concepts)
- [ ] OpenROAD Flow: RTL → GDS (full open-source flow)
- [ ] Compare with Commercial Tools: Design Compiler, PrimeTime, Innovus, ICC2

## What to Upload Here
- Yosys synthesis scripts (`.ys`, `.tcl`)
- SDC constraint files
- OpenSTA reports (timing reports as `.md` / screenshots)
- OpenROAD flow scripts
- Notes + diagrams of each stage

## Rule
Upload scripts + reports, NOT huge binary files (`.gds`, `.db` are ignored via .gitignore).

## Note
Physical Design starts AFTER Verilog + CMOS + STA basics. Don't jump here directly.
