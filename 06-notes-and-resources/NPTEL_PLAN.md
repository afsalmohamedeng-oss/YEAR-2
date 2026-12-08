# NPTEL Verilog Course — Decision & Plan

**Decision: Take "Digital Design with Verilog" (IIT Guwahati — Prof. Chandan Karfa & Prof. Aryabartta Sahu), 12 weeks, Jan–Apr.**

This is the main course. Everything else is secondary.

---

## Comparison of the 3 NPTEL Options

| | **Digital Design with Verilog** | Hardware Modeling using Verilog | System Design Through Verilog |
|---|---|---|---|
| Institute | IIT Guwahati | IIT Kharagpur | IIT Guwahati |
| Professor | Chandan Karfa + Aryabartta Sahu | Indranil Sengupta | Shaik Rafi Ahamed |
| Duration | 12 weeks | 8 weeks | 8 weeks |
| Type | **Core** (3 credits) | Elective (2 credits) | Elective (2 credits) |
| Depth on Verilog | **Deepest** — FSM modeling + 3 lectures on FSM implementation, ASM, RTL design of sequential multiplier | Good — testbenches, pipelining, memory, processor design | Syntax-catalog style — gate/behavioral/dataflow/switch level + 2 synthesis weeks |
| Digital electronics revision | Weeks 1–4 (K-map, ESPRESSO) — revision for you | Assumed known | Assumed known |
| Best for | **RTL design, Verification, Physical Design base** | Processor project idea | Synthesis awareness (useful for PD) |
| Verdict | ✅ **PRIMARY** | 🥈 Use week 8 as project source | 🥉 Optional later |

### Why "Digital Design with Verilog" wins for you

1. **It's a Core course, not an elective** — deliberately deeper, 3 credits.
2. **Weeks 9–12 are exactly what NVIDIA asks**: FSM modeling, FSM implementation in Verilog (3 full lectures), FSM testing, ASM/RTL, and RTL design of a sequential multiplier. Verification and RTL interviews live here.
3. **Weeks 1–4 (number systems, K-map, minimization, ESPRESSO) are revision** for you since you finished 3rd sem Digital Electronics. You can watch those at 1.5× speed in a few days and move on.
4. It builds **both** your tracks: RTL/FSM knowledge is the shared base for Verification (SystemVerilog) and Physical Design (synthesis input).

### Why not the other two as your main course
- **Hardware Modeling using Verilog** is good but shallower on FSM/RTL. Keep it as a *backup source* for week 5 (testbenches) and week 8 (processor design = great repo project).
- **System Design Through Verilog** is organized by modeling style (gate → behavioral → dataflow → switch level), which is a bit dated as a learning path, and switch-level modeling isn't worth your time now. Its weeks 7–8 (synthesis of combinational/sequential logic in Verilog) are genuinely useful for Physical Design — watch those two weeks *later*, standalone, for free.

---

## How to Actually Run It

Do **not** watch 12 weeks of videos passively. Run them in parallel:

```
NPTEL video (theory)  ──►  HDLBits problem (practice)  ──►  Your own module (proof)
       1 week                    same day                      same week
```

### Your schedule

| NPTEL Week | Topic | Your task that week |
|---|---|---|
| 1–2 | Digital design intro, number systems → Verilog intro | HDLBits "Getting Started" + "Basics"; write Half/Full Adder |
| 3–4 | K-map, minimization, ESPRESSO | **Skim at 1.5×** — you already know this. Do HDLBits Vectors |
| 5 | Verilog basics (cont.) | HDLBits Modules, Procedures |
| 6 | Code conversion, parity, comparator, MUX, decoder, full adder | Write MUX, Decoder, Comparator + testbenches |
| 7 | Carry-lookahead adder, add/sub, BCD adder, multiplier, combinational Verilog | Write ALU, CLA adder |
| 8 | Flip-flops, counters, registers | Write D-FF, JK-FF, 4-bit counter |
| 9 | FF/counter/register in Verilog + FSM modeling, FSM minimization | **Write FSM state diagrams by hand** |
| 10 | FSM implementation in Verilog (×3), FSM testing | Sequence detector 1011 + testbench |
| 11 | ASM and RTL, ASM implementation, RTL of sequential multiplier | Draw ASM charts; start multiplier |
| 12 | RTL design using Verilog | **Finish sequential multiplier → publish as project** |

### Certificate
- Free to learn. Exam is optional, ₹1000, in-person at a designated centre.
- Eligibility: assignment avg ≥ 10/25 **and** exam ≥ 30/75.
- **Take the exam.** An NPTEL certificate from IIT Guwahati in VLSI is a real resume line and gives you a deadline, which is what makes you actually finish.

---

## Meanwhile (this week, before Jan)

1. **HDLBits** — https://hdlbits.01xz.net/ → do "Getting Started" + "Basics" (needs no installation)
2. **ASIC-World Verilog** — http://www.asic-world.com/verilog/ → "Verilog in One Day" as a syntax map
3. Install Ubuntu + `iverilog gtkwave yosys` (see `00-setup/UBUNTU_SETUP.md`)
4. Finish the Half Adder already in `02-verilog-basics/01-half-adder/`

Then enroll for the Jan run and follow the table above.

---

## Sources
- Digital Design with Verilog (IIT Guwahati), course layout — NPTEL
- Hardware Modeling using Verilog (IIT Kharagpur), course layout — NPTEL
- System Design Through Verilog (IIT Guwahati), course outline — NPTEL
