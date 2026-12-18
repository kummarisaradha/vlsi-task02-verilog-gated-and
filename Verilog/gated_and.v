// gated_and.v - small synthesizable combinational logic module (Task 02)
// y = 1 only when reset=0, enable=1, input_a=1 and input_b=1.
// Documented constraint : reset has priority over everything (reset=1 -> y=0).
// Missing/unknown input : X/Z is NOT replaced silently; it propagates to y as X.
`timescale 1ns/1ps
module gated_and (
    input  wire reset,     // active-high, forces output low
    input  wire enable,    // must be 1 for output to be 1
    input  wire input_a,
    input  wire input_b,
    output wire y          // compared against expected_output
);
    assign y = (~reset) & enable & input_a & input_b;
endmodule
