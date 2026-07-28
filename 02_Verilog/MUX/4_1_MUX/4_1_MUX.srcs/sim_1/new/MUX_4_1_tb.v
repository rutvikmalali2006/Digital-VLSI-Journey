`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 15:32:05
// Design Name: 
// Module Name: MUX_4_1_tb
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


module MUX_4_1_tb();
reg I0,I1,I2,I3,S0,S1;
wire Y;
MUX_4_1 uut (I0, I1, I2, I3, S1, S0, Y);
initial begin
I0 = 1; I1 = 0; I2 = 1; I3 = 0;
S1= 0; S0 = 0; #10;
S1= 0; S0 = 1; #10;
S1= 1; S0 = 0; #10;
S1 = 1;S0 = 1; #10;
$finish;
end
endmodule
