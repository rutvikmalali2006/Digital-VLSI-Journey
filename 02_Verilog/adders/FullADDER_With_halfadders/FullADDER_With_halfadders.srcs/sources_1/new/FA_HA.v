`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 16:06:50
// Design Name: 
// Module Name: FA_HA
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


module HA(input a,b,output sum, carry);
assign sum = a ^ b;
assign carry = a & b;
endmodule

module FA(input A, B, Cin,output Sum, Cout);
wire s1,c1,c2;
HA HA1 ( .a(A), .b(B), .sum(s1), .carry(c1) );
HA HA2 ( .a(s1), .b(Cin), .sum(Sum), .carry(c2) );
assign Cout = c1 | c2;
endmodule


