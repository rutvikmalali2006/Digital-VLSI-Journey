`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 10:49:17
// Design Name: 
// Module Name: xor_tb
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


module xor_tb();
reg a1,a2;
wire b;
Xor_gate uut (a1,a2,b);
initial begin 
a1=0;a2=0;
#10 a1=0;a2=1;
#10 a1=1;a2=0;
#10 a1=1;a2=1;
#10 $finish;
end
endmodule
