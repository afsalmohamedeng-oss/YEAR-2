# Verilog — Where to Learn Right Now (No NPTEL Enrollment Needed)

**Problem:** NPTEL course pages only open when a semester is running, and the Jan run's page is closed right now. The verification link may 404 or say "Completed".

**Solution:** Every NPTEL lecture is permanently free on YouTube. You do **not** need to enroll to learn. Enrollment only matters for the ₹1000 proctored certificate.

---

## 🥇 PRIMARY: Digital Design with Verilog (IIT Guwahati) — YouTube

🔗 **https://www.youtube.com/playlist?list=PLwdnzlV3ogoVlY7iVqr-FhWUQEX7JDdiP**

- Channel: **NPTEL IIT Guwahati**
- Prof. Chandan Karfa + Prof. Aryabartta Sahu
- **44 lectures**, ~35 min each (+2 hidden). Last updated Apr 2025. Still fully available.
- Free. No login. No deadline. Works on mobile data.

### Lecture map (first 15, verified)

| # | Lecture | Your action |
|---|---------|-------------|
| 0 | Introduction Video (4:38) | Watch — sets the flow |
| 1 | Introduction to Digital Design with Verilog (24:45) | Watch at 1× — this is the roadmap |
| 2 | Switching Algebra (35:39) | Skim 1.5× — revision |
| 3 | Canonical Forms of Switching Functions (31:29) | Skim — revision |
| 4 | Number Systems (29:53) | Skim — revision |
| 5 | Binary Arithmetic (42:56) | Skim — revision |
| 6 | Binary Codes (34:54) | Skim — revision |
| 7 | Error Detection and Correction Codes (47:34) | Watch — appears in interviews |
| 8 | K-Map Minimization (52:41) | Skim — revision |
| 9 | Karnaugh Map (25:44) | Skim |
| 10 | Minimization Properties (26:48) | Skim |
| 11 | Quine-McCluskey Method (35:13) | Skim |
| 12 | Q-M Prime Implication Chart (44:26) | Skim |
| 13 | ESPRESSO Heuristic Minimization (31:19) | Watch — this is real EDA |
| 14 | Multi-level Logic Minimization (36:11) | Watch |
| 15 | Kernels Extraction (31:04) | Watch |

**Lectures 1–14 are digital electronics revision.** You did all of this in 3rd sem. Don't spend 3 weeks here — spend 1 week at 1.5× speed and move to the Verilog lectures.

**The lectures you actually came for start around Lec 17–20 (Verilog introduction).** Then FSM implementation and RTL design are in the last third of the playlist. Those you watch at 1×, twice, with code on the side.

---

## 🥈 SECONDARY (use when a concept doesn't land)

| Resource | Link | Use it for |
|---|---|---|
| **HDLBits** | https://hdlbits.01xz.net/ | Daily practice. Browser, auto-graded, zero install. **Most important.** |
| **ASIC-World Verilog** | http://www.asic-world.com/verilog/ | Fast syntax lookup + testbench templates |
| **Chipverify** | https://www.chipverify.com/verilog/ | Cleaner testbench tutorials than ASIC-World |
| **Neso Academy — Digital Electronics** | YouTube | If a digital topic needs re-explaining |
| **All About Electronics** | YouTube | Indian, good for VLSI basics |
| **VSD (VLSI System Design)** | https://www.vlsisystemdesign.com/ | Free workshops — for Physical Design later |

---

## 🎯 For Your Physical Design Track (do this LATER, not now)

**NPTEL: VLSI Physical Design — Prof. Indranil Sengupta, IIT Kharagpur, 12 weeks**
- Course ID: `106105161`
- Runs most years. When it opens, take it — it's the single best free PD course in India.
- Also on YouTube via NPTEL channel. Search "NPTEL VLSI Physical Design Indranil Sengupta".

**NPTEL: Hardware Modeling using Verilog — Prof. Indranil Sengupta, IIT Kharagpur, 8 weeks**
- Course ID: `106105165`
- Week 8 = processor design using Verilog. Steal that as a project idea.

---

## 📅 What About the Certificate?

**You don't need a certificate to learn.** Don't let a closed enrollment page stop your journey.

But a certificate is worth having for the resume. So:

1. **Start learning TODAY** from the YouTube playlist. Free, permanent, no barrier.
2. **When NPTEL opens the Jan 2027 semester** (expected mid-to-late January 2027), enroll in "Digital Design with Verilog" if it's offered. If not offered, take **"System Design through Verilog"** (noc26-ee120 ran Jul–Oct 2026) or **"Hardware Modeling using Verilog"**.
3. Enrollment is free. Only the exam is ₹1000. Keep watching the same playlist either way.
4. Check `onlinecourses.nptel.ac.in` every 2 weeks, or ask your college's NPTEL coordinator — they get the course list first.

**Never wait for a course page to open before you start learning.** That's how students lose 6 months.

---

## Your Actual Plan (Starting Now)

```
Week 0  (this week)
  ├─ Watch Lec 0, 1  (30 min total)
  ├─ HDLBits: "Getting Started" + "Basics"
  └─ Install Ubuntu + iverilog + gtkwave

Weeks 1-2
  ├─ Lec 2-14 at 1.5×  (revision, ~7 hours total)
  ├─ Lec 17-20 at 1×   (Verilog intro) ← the real start
  └─ Write: Half Adder, Full Adder, MUX, Decoder

Weeks 3-4
  ├─ Combinational design lectures
  ├─ HDLBits: Modules, Procedures, Always
  └─ Write: ALU, 7-segment decoder, Comparator

Weeks 5-6
  ├─ Sequential lectures (FF, counter, register)
  └─ Write: D-FF, JK-FF, 4-bit counter, shift registers

Weeks 7-9
  ├─ FSM lectures (watch twice)
  ├─ Draw state diagrams by hand
  └─ Write: Sequence detector 1011 + testbench

Weeks 10-12
  ├─ ASM / RTL lectures
  └─ Write: Sequential multiplier → publish as your first big project
```

---

## The Rule

> **A closed enrollment page is not a closed door. The lectures are free forever.**

Start with Lec 1 tonight. 24 minutes. Then do 3 HDLBits problems. That's day one of the journey.
