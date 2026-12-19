// ============================================================
//  HDLBits — "Getting Started"
//  https://hdlbits.01xz.net/wiki/Getting_started
//
//  Task: Build a circuit with no inputs and one output.
//        That output should always be driven to logic 1.
//
//  What I learned:
//    - A module can have zero inputs.
//    - The output port type `output` defaults to `wire`.
//    - A constant can drive a wire directly with assign.
//    - In Verilog, 1'b1 means "1 bit wide, binary, value 1".
// ============================================================

module top_module ( output one );

    assign one = 1'b1;

endmodule
