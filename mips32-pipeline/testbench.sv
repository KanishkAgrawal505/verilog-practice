// Code your testbench here
// or browse Examples
module tb;
  reg clk1,clk2;
  integer k;
  cpu mips(clk1,clk2);
  
  initial 
    begin 
      clk1=0; clk2=0;
      repeat(20)
        begin 
          #5 clk1=0;  #5 clk1=1;
          #5 clk2=0;  #5 clk2=1;
        end
    end 
  initial 
    begin 
      for(k=0;k<31;k++)
        mips.Reg[k]=k;
      mips.Mem[0]=32'h2801000a;
      mips.Mem[1]=32'h28020014;
      mips.Mem[2]=32'h28030019;
      mips.Mem[3]=32'h0ce77800;  // dummy instr
      mips.Mem[4]=32'h0ce77800;  // dummy instr
      mips.Mem[5]=32'h00222000;
      mips.Mem[6]=32'h0ce77800;  // dummy instru
      mips.Mem[7]=32'h00832800;
      mips.Mem[8]=32'hfc000000;
      
      mips.HALTED=0;
      mips.TAKEN_BRANCH=0;
      mips.PC=0;
      
      #280
      for(k=0;k<6;k++)
        $display("R%D - %D",k,mips.Reg[k]);
    end
endmodule 
       
      