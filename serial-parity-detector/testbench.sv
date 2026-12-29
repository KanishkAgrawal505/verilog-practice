// Code your testbench here
// or browse Examples
module tstbnch;
  reg clk,x;
  wire z ;
  spd uno(z,clk,x);
  initial 
    begin
      $dumpfile("spd.vcd"); $dumpvars(0,tstbnch);
      clk=1'b0;
    end
  always #5 clk=~clk;
  initial  
    begin
      $monitor("time=%g,clk=%b,x=%b,z=%b",$time,clk,x,z);
    #2 x=0; #10 x=1; #10 x=1; #10 x=1; #10 x=0;
   #100 $finish;
  end
endmodule 