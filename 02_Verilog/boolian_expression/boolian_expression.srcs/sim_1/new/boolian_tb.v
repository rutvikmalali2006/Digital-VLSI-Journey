`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 11:18:02
// Design Name: 
// Module Name: boolian_tb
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


module boolian_tb();
reg x1,x2;
wire y;
Boolian uut(x1,x2,y);
initial begin
x1 = 0;
x2 = 0;
x2 = 0;
x2 = 0;
x2 = 0;
end
always #10 x1=x1+1;
always #20 x2=x2+1;
endmodule
