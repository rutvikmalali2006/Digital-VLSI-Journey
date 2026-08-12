`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.08.2026 18:17:13
// Design Name: 
// Module Name: Booth_tb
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
module multiplier_tb;

    reg signed [3:0] M;
    reg signed [3:0] Q;
    wire signed [7:0] P;

    multiplier uut (
        .M(M),
        .Q(Q),
        .P(P)
    );

    initial begin

        M = 4'b0100;
        Q = 4'b0111;

        #10;

        $display("M = %d, Q = %d, P = %d", M, Q, P);

        $finish;
    end

endmodule