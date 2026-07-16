`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 21:21:30
// Design Name: 
// Module Name: Half_add_tb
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


module Half_add_tb();
reg a,b;
wire sum,carry;
Half_adder uut(.a(a), .b(b), .sum(sum), .cout(carry));
initial
begin
$monitor("Time=%0t a=%b b=%b sum=%b carry=%b",
              $time,a,b,sum,carry);
a=0;b=0;
#10 a=0; b=1;
#10 a=1 ; b=0;
#10 a=1 ; b=1;
#10 $finish;
end
endmodule
