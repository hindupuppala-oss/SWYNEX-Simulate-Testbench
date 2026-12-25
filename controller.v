// Design under test (from Task 02). y = 1 only for reset=0, enable=1, a=1, b=1.
module controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = ~reset & enable & input_a & input_b;
endmodule
