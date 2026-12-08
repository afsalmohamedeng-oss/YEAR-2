// ============================================================
//  HDLBits — "GND"
//  https://hdlbits.01xz.net/wiki/GND
//
//  Task: Build a circuit with one output that is always 0.
//        (The counterpart of the "Getting Started" problem.)
//
//  What I learned:
//    - Ground = logic 0 = 1'b0.
//    - This is how constant tie-offs are written in real RTL
//      (e.g. tying an unused input of a module to 0).
//    - Common mistake: writing 0 (a 32-bit integer) instead of
//      1'b0. It still simulates fine here, but being explicit
//      about width is a good habit for synthesis.
// ============================================================

module top_module ( output zero );

    assign zero = 1'b0;

endmodule
