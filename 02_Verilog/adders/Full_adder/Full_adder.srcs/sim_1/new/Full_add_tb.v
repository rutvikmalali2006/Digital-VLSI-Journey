`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.07.2026 22:34:42
// Design Name: 
// Module Name: Full_add_tb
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


module Full_add_tb();
reg a,b,cin;
wire sum,cout;
full_adder uut ( .a(a), .b(b), .cin(cin), .s(sum), .cout(cout));
initial begin
$monitor("Time=%0t a=%b b=%b cin=%b", $time, a, b, cin);
end
begin
initial a=0; 
initial b=0;
initial cin=0;
always #10 a=a+1;
always #20 b=b+1;
always #30 cin=cin+1;
end
endmodule
