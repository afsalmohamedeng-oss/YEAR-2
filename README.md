# YEAR-2 — Afsal Mohamed | Journey to NVIDIA (VLSI: Physical Design + Verification)

> **Who am I?** Afsal Mohamed, 2nd Year B.E. ECE, Karaikudi, Tamil Nadu.
> **My Goal:** Place at **NVIDIA** in VLSI Design — focused on **Physical Design** or **Verification**.
> **This Repo:** My complete 2nd-year learning journal. Everything I learn, code, simulate, and build will be documented here.

---

## 📍 Where I Am Right Now — Current Step

**Step 0: SETUP + FOUNDATION (Dec 2026 - Jan 2027)**

I have completed 3rd Sem Digital Electronics. I have **not yet installed Ubuntu**.

My immediate next steps are:
1. Install Ubuntu Linux + Tools (Icarus Verilog, GTKWave, Yosys, OpenSTA)
2. Revise Digital Electronics deeply (Combinational + Sequential + FSM)
3. Start Verilog HDL from scratch with simulation

> Physical Design & Verification both sit **on top of** Verilog + Digital Electronics. I cannot jump directly to them. Foundation first, then specialization.

---

## 🎯 My Specialization: Physical Design + Verification

### Why these two?
- Both are high-demand roles at NVIDIA, Intel, AMD, Qualcomm, Broadcom, Synopsys, Cadence.
- They share a strong common base (Verilog, Digital, STA, Synthesis) — so learning one helps the other.
- Verification = *Does the chip work correctly?* | Physical Design = *Can the chip be built correctly and meet timing/power?*

### Shared Base (Must Learn First)
- Digital Electronics (deep)
- Verilog HDL + Testbench
- Computer Architecture basics
- CMOS Fundamentals
- Synthesis + Static Timing Analysis (STA)

### Verification Track (After Base)
- SystemVerilog (Classes, Interfaces, Packages, Randomization)
- Assertions (SVA), Functional Coverage
- UVM Basics (Testbench Architecture)
- Simulation Tools: Icarus Verilog, Verilator, VCS (concept)

### Physical Design Track (After Base)
- CMOS Logic, Standard Cells, Libraries
- Synthesis: Yosys (free) → Synopsys Design Compiler (concept)
- STA: OpenSTA (free) → PrimeTime (concept)
- Floorplanning, Placement, CTS, Routing
- DRC / LVS, Parasitics
- OpenROAD Flow (free, open-source P&R) → Innovus / ICC2 (concept)

---

## 🗺️ 2nd Year Roadmap

| Phase | Time | Focus | Output |
|-------|------|-------|--------|
| **Phase 0: Setup** | Dec 2026 | Ubuntu + Tools install | Tools working, first simulation |
| **Phase 1: Foundation** | Jan - Mar 2027 | Digital Revision + Verilog Basics | 10+ Verilog modules with testbenches |
| **Phase 2: Core** | Apr - Jun 2027 | SystemVerilog + CMOS + STA + Synthesis | ALU, FSM, FIFO projects |
| **Phase 3: Specialize** | Jul - Sep 2027 | Verification (UVM) + Physical (OpenROAD) | Verified design + Synthesized & STA-checked design |
| **Phase 4: Projects** | Oct - Dec 2027 | 2 Major Projects (1 Verification + 1 Physical) | GitHub-ready projects with reports |

---

## 📁 Repo Structure — What Goes Where

```
YEAR-2/
├── README.md                      ← You are here (roadmap + progress)
├── 00-setup/                      ← Ubuntu install guide, tool setup
├── 01-digital-electronics/        ← Notes, diagrams, practice problems
├── 02-verilog-basics/             ← Verilog code + testbench for each topic
├── 03-verification/               ← SystemVerilog, UVM, assertions, coverage
├── 04-physical-design/            ← Synthesis, STA, OpenROAD flow, reports
├── 05-projects/                   ← Major projects (each in its own subfolder)
├── 06-notes-and-resources/        ← Book notes, useful links, NPTEL notes
└── .gitignore                     ← Ignores simulation outputs/binaries
```

### Rules I Will Follow
1. **Code + Testbench together** — No Verilog file without a testbench.
2. **README for every project** — What it does, how to run, simulation screenshot.
3. **Commit weekly** — Small, regular commits > one big dump at end of year.
4. **No binaries** — Only `.v`, `.sv`, `.tcl`, `.py`, `.md`, images. Simulation outputs are ignored.
5. **Link, don't duplicate** — When a project becomes big, I will create a separate repo and link it from `05-projects/`.

---

## 📅 Weekly Log

### Latest update
- Completed a thorough study of Verilog basics.
- Designed a 7458 chip circuit using gates.
- Learned new concepts along the way; notes and code can be added later.

### Week of 8 Dec 2026
- Watched NPTEL "Digital Design with Verilog" — Lec 0 and Lec 1 (IIT Guwahati, YouTube)
- Solved 3 HDLBits problems: **Wire, GND, NOR** — all passed
- Solved 5 more problems practising **truth table → circuit** (sum-of-products)
- Designed a **2:1 MUX** three different ways (ternary, boolean, if/else) + wrote a testbench proving all three agree
- **HDLBits total: 8 problems**
- Solutions saved in `02-verilog-basics/04-hdlbits/`
- Next: Vectors section + install Ubuntu

---

## ✅ Progress Tracker

- [x] **HDLBits — 8 problems solved** (Wire, GND, NOR, truth tables, 2:1 MUX) ✅ *Dec 2026*
- [ ] Install Ubuntu + Tools
- [ ] Revise Combinational Circuits
- [ ] Revise Sequential Circuits + FSM
- [ ] Verilog: Half Adder / Full Adder
- [x] Verilog: **2:1 MUX** ✅
- [ ] Verilog: Decoder, Encoder, ALU
- [ ] Verilog: Flip-Flops, Counters, Shift Registers
- [ ] SystemVerilog Basics
- [ ] Synthesis with Yosys
- [ ] STA with OpenSTA
- [ ] OpenROAD Flow
- [ ] Project 1: _______________
- [ ] Project 2: _______________

---

## 🛠️ Tools I Use (All Free for Students)
- **OS:** Ubuntu 22.04 LTS
- **Simulation:** Icarus Verilog, Verilator, GTKWave
- **Synthesis:** Yosys
- **STA:** OpenSTA
- **Physical Design:** OpenROAD, KLayout
- **Editor:** VS Code
- **Language:** Verilog, SystemVerilog, TCL, Python

---

## 📬 Contact
- GitHub: [afsalmohamedeng-oss](https://github.com/afsalmohamedeng-oss)
- Goal: NVIDIA VLSI — Physical Design & Verification

*This repo is my proof of work. Consistency > Perfection.*
