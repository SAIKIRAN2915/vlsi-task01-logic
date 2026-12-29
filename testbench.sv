module tb;
  reg reset, enable, a, b;
  wire y = ~reset & enable & a & b;

  initial begin
    {reset,enable,a,b} = 4'b0111; #1 $display("Normal: %b", y);
    {reset,enable,a,b} = 4'b01x1; #1 $display("Missing: %b", y);
    {reset,enable,a,b} = 4'b1111; #1 $display("Violation: %b", y);
  end
endmodule
