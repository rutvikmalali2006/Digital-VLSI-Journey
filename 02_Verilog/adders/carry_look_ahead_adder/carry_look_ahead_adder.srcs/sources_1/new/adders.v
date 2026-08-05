`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.08.2026 20:35:42
// Design Name: 
// Module Name: adders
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


module adder(
    input a,
    input b,
    input cin,
    output s,
    output p,
    output g
);
    assign p = a ^ b;
    assign g = a & b;
    assign s = p ^ cin;
endmodule

module cla_4bit (
    input [3:0] A,
    input [3:0] B,
    input Cin,
    output [3:0] S,
    output Cout
);
    wire [3:0] p, g;
    wire [4:0] c; 
    assign c[0] = Cin;
    adder fa0 (A[0], B[0], c[0], S[0], p[0], g[0]);
    adder fa1 (A[1], B[1], c[1], S[1], p[1], g[1]);
    adder fa2 (A[2], B[2], c[2], S[2], p[2], g[2]);
    adder fa3 (A[3], B[3], c[3], S[3], p[3], g[3]);
    
    assign c[1] = g[0]|(p[0] & c[0]);
    assign c[2] = g[1]|(p[1] & g[0])|(p[1] & p[0] & c[0]);
    assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
    assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c[0]);

    assign Cout = c[4];
endmodule

