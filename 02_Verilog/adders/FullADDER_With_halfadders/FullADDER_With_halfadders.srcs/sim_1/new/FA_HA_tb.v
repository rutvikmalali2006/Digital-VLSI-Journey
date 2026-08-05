`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 16:19:12
// Design Name: 
// Module Name: FA_HA_tb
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

module FA_HA_tb();
    reg A, B, Cin;
    wire Sum, Cout;
    FA uut (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $monitor("Time=%0d | Inputs A B Cin = %b %b %b | Outputs Cout Sum = %b%b (Decimal %0d)", 
                 $time, A, B, Cin, Cout, Sum, {Cout, Sum});
        A = 0; B = 0; Cin = 0; #10; 
        A = 0; B = 0; Cin = 1; #10; 
        A = 0; B = 1; Cin = 0; #10; 
        A = 0; B = 1; Cin = 1; #10; 
        A = 1; B = 0; Cin = 0; #10; 
        A = 1; B = 0; Cin = 1; #10; 
        A = 1; B = 1; Cin = 0; #10; 
        A = 1; B = 1; Cin = 1; #10; 
        $finish; 
    end
endmodule

