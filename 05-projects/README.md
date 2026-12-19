# 05 - Major Projects

**Purpose:** 2 big projects for 2nd year — 1 Verification-focused, 1 Physical Design-focused.

## Planned Projects
### Project 1: Verification Focused
- **Idea:** ALU / FIFO / UART — Design in Verilog + Verify with SystemVerilog/UVM
- **Deliverables:** RTL + UVM Testbench + Coverage Report + README

### Project 2: Physical Design Focused
- **Idea:** Take a Verilog design → Synthesize (Yosys) → STA (OpenSTA) → OpenROAD Flow → GDS
- **Deliverables:** RTL + Scripts + Timing Reports + Layout Screenshot + README

## Folder Format
```
05-projects/
├── project-1-alu-verification/
│   ├── rtl/
│   ├── tb/
│   ├── README.md
│   └── waveform.png
└── project-2-openroad-flow/
    ├── rtl/
    ├── scripts/
    ├── reports/
    ├── README.md
    └── layout.png
```

## Rule
When a project grows big, create a **separate GitHub repo** for it and link it here. This folder stays as index.
