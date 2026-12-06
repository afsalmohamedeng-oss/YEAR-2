# 00 - Setup Guide

## Why Ubuntu?
VLSI tools (Icarus Verilog, Yosys, OpenSTA, OpenROAD) run on Linux. Windows alone is not enough.

## Option A: Dual Boot (Recommended for Performance)
1. Download Ubuntu 22.04 LTS ISO from ubuntu.com
2. Create bootable USB (Rufus / Ventoy)
3. Shrink Windows partition (Disk Management → Shrink)
4. Boot from USB → Install Ubuntu alongside Windows
5. Allocate at least 50GB for Ubuntu

## Option B: WSL2 (Easier, No Partition)
1. Open PowerShell as Admin: `wsl --install -d Ubuntu-22.04`
2. Open Ubuntu from Start Menu
3. Works for Verilog/Simulation. For heavy Physical Design tools, Dual Boot is better.

## Tools to Install (Run in Ubuntu Terminal)
```bash
sudo apt update
sudo apt install -y iverilog gtkwave yosys verilator git make python3 tcl

# VS Code (optional, download from code.visualstudio.com)
```

## Verify Installation
```bash
iverilog -V
yosys -V
gtkwave --version
```

## First Test
Create `hello.v`, compile with `iverilog`, view waveform with `gtkwave`.

---
**Status:** ⬜ Not yet installed — Do this first!
