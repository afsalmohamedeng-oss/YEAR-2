// ============================================================
//  HDLBits — 2:1 Multiplexer
//  Date: Dec 2026
//
//  A MUX selects one of several inputs and forwards it to the
//  output, based on a select line.
//
//  Truth table (2:1 MUX):
//    sel | out
//    ----|------
//     0  |  a
//     1  |  b
//
//  Why the MUX matters more than you think:
//    - It is the basic unit of an FPGA: every LUT is built on MUXes.
//    - In Physical Design, a 2:1 MUX is a real standard cell in
//      every library (e.g. MUX2X1). You will see it constantly.
//    - Almost every control path in a CPU is MUXes choosing between
//      "forward the register" vs "forward the ALU result".
// ============================================================

// ------------------------------------------------------------
//  Version 1 — ternary operator (cleanest, most idiomatic)
//  out = sel ? b : a   reads as: "if sel then b, else a"
// ------------------------------------------------------------
module mux2_v1 (
    input  a,
    input  b,
    input  sel,
    output out
);

    assign out = sel ? b : a;

endmodule


// ------------------------------------------------------------
//  Version 2 — pure boolean (sum of products from the truth table)
//  sel=0 -> ~sel & a     sel=1 -> sel & b
// ------------------------------------------------------------
module mux2_v2 (
    input  a,
    input  b,
    input  sel,
    output out
);

    assign out = (~sel & a) | (sel & b);

endmodule


// ------------------------------------------------------------
//  Version 3 — procedural if/else (combinational always block)
//  NOTE: if/else inside always REQUIRES out to be declared 'reg'
//        (or 'logic' in SystemVerilog). This is the #1 beginner error.
// ------------------------------------------------------------
module mux2_v3 (
    input      a,
    input      b,
    input      sel,
    output reg out
);

    always @(*) begin
        if (sel)
            out = b;
        else
            out = a;
    end

endmodule


// ------------------------------------------------------------
//  4:1 MUX — the natural next step (two select lines)
//  Using nested ternary is the readable way:
// ------------------------------------------------------------
module mux4 (
    input  [3:0] d,     // four data inputs
    input  [1:0] sel,   // two select lines
    output       out
);

    assign out = sel[1] ? (sel[0] ? d[3] : d[2])
                        : (sel[0] ? d[1] : d[0]);

endmodule


// ------------------------------------------------------------
//  A 2:1 MUX is also a 1-bit "if" in hardware.
//  Looking at Version 1 above: out = sel ? b : a
//  That is literally a conditional assignment.
//  Every if/else you write in RTL becomes MUXes after synthesis.
//  Remember this the first time you synthesise a design with Yosys
//  and see your if/else turn into a pile of MUX cells.
// ------------------------------------------------------------
