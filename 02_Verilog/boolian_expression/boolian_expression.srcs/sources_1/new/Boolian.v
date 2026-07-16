`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 11:14:50
// Design Name: 
// Module Name: Boolian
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


module Boolian(x1,x2,y);
input x1,x2;
output y;
wire x11,x22;
assign x11 = ~x1;
assign x22 = x1 & x2;
assign y = x11|x22;
endmodule
