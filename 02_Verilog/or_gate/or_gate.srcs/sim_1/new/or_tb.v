`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.07.2026 22:27:36
// Design Name: 
// Module Name: or_tb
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


module or_tb();
reg in1,in2;
wire y;
or_gate uut (in1,in2,y);
initial
begin
in1=0;in2=0;
#10 in1=1; in2=0;
#10 in1=0;in2=1;
#10 in1=1; in2=1;
#10 $finish;
end
endmodule
