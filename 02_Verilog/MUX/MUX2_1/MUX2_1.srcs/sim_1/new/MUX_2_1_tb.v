`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.07.2026 15:50:40
// Design Name: 
// Module Name: MUX_2_1_tb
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


module MUX_2_1_tb( );
reg [1:0]I;
reg S;
wire Y;
mux2_1 uut (I, S, Y);
initial begin
I[0]=0;I[1]=1;
S = 0; #10;
S = 1; #10;
$finish;
end
endmodule