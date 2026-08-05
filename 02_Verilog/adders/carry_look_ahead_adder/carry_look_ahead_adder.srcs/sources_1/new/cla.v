`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.08.2026 19:41:12
// Design Name: 
// Module Name: cla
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
module full_adder(A,B,Cin,Sum,Cout);
input A,B,Cin;
output Sum,Cout;
assign Sum=A^B^Cin;
assign 
endmodule

module cla(A,B,C,sum,cout);
input [3:0]A,B;
input [3:0]C;
output reg [3:0]sum;
output reg cout;
always@(*)

endmodule
