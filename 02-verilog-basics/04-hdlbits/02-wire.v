// ============================================================
//  HDLBits — "Wire"
//  https://hdlbits.01xz.net/wiki/Wire
//
//  Task: Create a module with one input and one output that
//        behaves like a wire.
//
//  What I learned:
//    - `wire` is not a storage element. It is a *connection*.
//    - assign in  -> out is just a rename of the same net.
//    - This is dataflow modeling: no gates, no clock, pure combinational.
//    - You could also write this as an implicit connection:
//        input in; output out;  // no assign needed if ports are wires
//      but assign is clearer and generalizes to real logic.
// ============================================================

module top_module ( input in, output out );

    assign out = in;

endmodule
