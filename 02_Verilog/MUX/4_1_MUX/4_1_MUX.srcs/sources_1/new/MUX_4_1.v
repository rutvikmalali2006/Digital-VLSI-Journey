`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 15:09:39
// Design Name: 
// Module Name: MUX_4_1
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


module MUX_4_1(I0, I1, I2, I3,S1, S0, Y);
input I0,I1,I2,I3,S0,S1;
output Y;
assign Y = (I0 & ~S1 & ~S0) |
               (I1 & ~S1 &  S0) |
               (I2 &  S1 & ~S0) |
               (I3 &  S1 &  S0);
endmodule
