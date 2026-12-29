// Code your design here
module datapath(eqz,lda,ldb,ldp,clrp,decb,clk,data_in);
  input lda,ldb,ldp,clrp,decb,clk;
  input[15:0]data_in;
  output eqz;
  wire [15:0]x,y,z,bout,bus;
  assign bus=data_in;
  PIPO_A uno(x,lda,bus,clk);
  PIPO_P dos(y,z,ldp,clrp,clk);
  adder thres(z,x,y);
  CNTR b(bout,ldb,decb,bus,clk);
  comp p(eqz,bout);
endmodule 

module PIPO_A(dout,lda,din,clk);
  input[15:0]din;
  input clk,lda;
  output reg[15:0]dout;
  always@(posedge clk)
    if (lda) dout<=din;
endmodule 

module PIPO_P(dout,din,ldp,clrp,clk);
  input[15:0]din;
  input ldp,clrp,clk;
  output reg[15:0]dout;
  always@(posedge clk)
    if(ldp) dout<=din;
  else if (clrp) dout<=16'b0;
endmodule 

module adder(out,in1,in2);
  input[15:0]in1,in2;
  output reg [15:0]out;
  always@(*)
  out=in1+in2;
endmodule 
 
module CNTR(dout,ldb,decb,din,clk);
  input[15:0]din;
  input ldb,decb,clk;
  output reg[15:0]dout;
  always@(posedge clk)
    if(ldb) dout<=din;
  else if(decb) dout=dout-1;
endmodule 
   
module comp(eqz,data);
  input[15:0]data;
  output eqz;
  assign eqz= (data==0);
endmodule 

module control_unit(lda,ldb,ldp,clrp,decb,eqz,done,start,clk);
  input clk,start,eqz;
  output reg done,lda,ldb,ldp,clrp,decb;
  reg[2:0]state;
  parameter S0=3'b000,S1=3'b001 ,S2=3'b010, S3=3'b011, S4=3'b100;
  always@(posedge clk)
    begin
      case(state)
        S0: if(start) state<=S1;
        S1:  state<=S2;
        S2:  state<=S3;
          S3: #2 if(eqz) state<=S4;
        S4:  state<=S4;
        default: state<=S0;
      endcase
    end
      
      always@(state)
        begin
        case(state)
            S0:begin#2 lda=0;ldb=0;ldp=0;clrp=0;decb=0;end
            S1:begin #2 lda=1; end
              S2:begin #2 lda=0;ldb=1;clrp=1;end
              S3:begin #2 ldb=0;ldp=1;clrp=0;decb=1;end
              S4:begin #2 done=1;ldb=0;ldp=0;decb=0; end 
            default:begin#2 lda=0;ldb=0;ldp=0;clrp=0;decb=0;end
        endcase
          end
          endmodule 
          
  
   
  