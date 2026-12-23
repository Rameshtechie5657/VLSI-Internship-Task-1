// Combinational controller; active-high reset; no clock.
module digital_controller(input wire reset, enable, input_a, input_b,
                          output wire out);
  assign out = ~reset & enable & input_a & input_b;
endmodule
