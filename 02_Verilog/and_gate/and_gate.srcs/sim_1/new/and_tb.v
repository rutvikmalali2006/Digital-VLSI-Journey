`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12.07.2026 21:57:04
// Design Name: 
// Module Name: and_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module and_tb();
reg x,y;
wire z;
and_gate uut (x,y,z);
initial 
begin
x=0; y=0;
#10 x=0; y=1;
#10 x=1; y=0;
#10 x=1; y=1;
#10 $finish;
end
endmodule
