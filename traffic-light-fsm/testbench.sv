// Code your testbench here
// or browse Examples
module tstbnch;
  reg clk;
  wire[2:0]light;
  traffic_light beauty(light,clk);
  always #5 clk=~clk;
  initial begin 
    clk=1'b0;
    #100 $finish ;
  end
  initial begin 
    $monitor ("time=%g,RGY=%b",$time,light);
  end
endmodule 