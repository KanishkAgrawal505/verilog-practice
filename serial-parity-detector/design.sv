// Code your design here
module spd(z,clk,x);
  input clk,x;
  output reg z;
  reg even_odd;
  parameter EVEN=0,ODD=1;
  always@(posedge clk)
    case(even_odd)
      
       EVEN: begin 
        even_odd=x?ODD:EVEN;
        z=x?1:0;
      end
      ODD: begin
        even_odd=x?EVEN:ODD;
        z=x?0:1;
      end 
      default: even_odd=EVEN;
    endcase 
endmodule 
      
  