# Verilog vs VHDL — Which One?

**Short answer: Learn Verilog. Then SystemVerilog.**

## Why Verilog wins for you

| | Verilog | VHDL |
|---|---|---|
| Used by NVIDIA India | ✅ RTL + Verification | Rare |
| Used by Intel, AMD, Qualcomm, Broadcom | ✅ Yes | Sometimes (legacy) |
| Verification (UVM) | ✅ SystemVerilog = Verilog superset | ❌ Weak |
| Learning curve | Easier, C-like syntax | Verbose, Ada-like, strict typing |
| Free tools | Icarus, Verilator, Yosys, OpenROAD | GHDL (good but less ecosystem) |
| Job postings in India | ~80% | ~20% |

### The real reason
**Verification (your interest) is written in SystemVerilog.** UVM — the industry standard verification methodology — is built on SystemVerilog. There is no serious VHDL-UVM ecosystem.

If you learn VHDL, you'd have to learn Verilog anyway later. So learn Verilog first.

**Rule:** Verilog → SystemVerilog → UVM. One path. Don't split your energy.

### When VHDL is worth knowing
- European companies (Airbus, Infineon, NXP) and defence/aerospace in India (HAL, DRDO, ISRO)
- Some legacy government PSU projects
- Learn it **later** as a bonus, in maybe 2 weeks, once Verilog is solid.

---

# Where to Learn — Exact Resources

## 🥇 Primary (follow this order)

### 1. Verilog by Example — ASIC-World
🔗 http://www.asic-world.com/verilog/
- Free, no signup. Short pages, code + waveform for every concept.
- Start at "Verilog in One Day" → then go topic by topic.
- **Best free reference on the internet for Verilog syntax.**

### 2. NPTEL — Digital Design with Verilog (IIT Guwahati) — ON YOUTUBE
🔗 **https://www.youtube.com/playlist?list=PLwdnzlV3ogoVlY7iVqr-FhWUQEX7JDdiP**
- 44 lectures, free, permanent, **no enrollment needed**. Channel: NPTEL IIT Guwahati.
- Prof. Chandan Karfa + Prof. Aryabartta Sahu. Deepest NPTEL course on FSM + RTL.
- Lectures 1–14 are digital electronics revision → watch at 1.5× and move on.
- The official course page only opens during a semester. **Don't wait for it.**
- Full lecture map + plan: `06-notes-and-resources/VERILOG_RESOURCES.md`

### 3. HDLBits — Practice Platform (MOST IMPORTANT)
🔗 https://hdlbits.01xz.net/
- **This is your daily gym.** Browser-based Verilog problems, auto-graded, no install needed.
- Do problems in order: Getting Started → Basics → Vectors → Modules → Procedures → Always → More Verilog Features.
- Target: **150+ problems solved**. This alone will make you better than most of your class.

### 4. Samir Palnitkar — *Verilog HDL* (Book)
- The standard textbook. Get the PDF or library copy.
- Read Ch 1-6 properly. Use rest as reference.

## 🥈 Secondary (use when stuck)

- **Chipverify** 🔗 https://www.chipverify.com/verilog/ — clean tutorials + testbench guides
- **Neso Academy — Digital Electronics** (YouTube) — for the digital electronics revision
- **All About Electronics** (YouTube) — Indian, good for VLSI basics
- **VLSI System Design (VSD)** — Kunal Ghosh, free workshops on OpenROAD/Yosys. Gold for Physical Design later.

## 🚫 Skip for now
- Udemy paid courses (incomplete, outdated)
- "Verilog in 2 hours" crash videos
- Anything that doesn't make you **write code**

---

# Your Learning Order (Verilog)

```
Week 1:  Module, ports, wire/reg, gate-level modeling
         → Half Adder, Full Adder
Week 2:  Dataflow (assign), operators, vector/bitwise
         → MUX, Decoder, Encoder, Comparator
Week 3:  always @(*), if-else, case (combinational)
         → ALU, 7-segment decoder, Priority encoder
Week 4:  always @(posedge clk), blocking vs non-blocking
         → D-FF, JK-FF, Register
Week 5:  Counters, Shift registers
         → 4-bit counter, SISO/SIPO/PISO/PIPO
Week 6:  FSM — Moore & Mealy
         → Sequence detector (1011), Traffic light
Week 7:  Testbenches properly, tasks, $monitor
         → Write TBs for all above
Week 8:  FIFO, memory, parameterized design
         → Synchronous FIFO
```

**After that → SystemVerilog → UVM** (Verification) and **Yosys/OpenSTA/OpenROAD** (Physical).

---

# The Only Rule That Matters

> **You must type the code yourself. Watching videos is not learning.**

30 minutes of typing code > 3 hours of watching tutorials.

Daily target: **1 HDLBits problem + 1 module you write from scratch.**

---

# Setup (Do This Before Week 1)

```bash
# On Ubuntu
sudo apt update
sudo apt install -y iverilog gtkwave yosys

# Check
iverilog -V
gtkwave --version
```

Then read `00-setup/UBUNTU_SETUP.md`.

**Windows-only for now?** Use WSL2:
```powershell
wsl --install -d Ubuntu-22.04
```
Or just start on **HDLBits in your browser** — it needs zero installation. Do that today while you set up Ubuntu.
