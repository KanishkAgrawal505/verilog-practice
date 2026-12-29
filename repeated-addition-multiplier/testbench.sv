// Code your testbench here
// or browse Examples
module tstbnch;
  reg[15:0]data_in;
  reg clk,start;
  wire done;
  datapath one(eqz,lda,ldb,ldp,clrp,decb,clk,data_in);
  control_unit two(lda,ldb,ldp,clrp,decb,eqz,done,start,clk);
  initial begin 
    clk=1'b0;
    #3 start=1'b1;
    #500 $finish ;
  end
  always #5 clk=~clk;
  initial begin
    #17 data_in = 17;
    #10 data_in = 5;
  end
  initial 
    begin 
      $monitor("time=%g,y=%d,done=%b",$time,one.y,done);
    end
  endmodule