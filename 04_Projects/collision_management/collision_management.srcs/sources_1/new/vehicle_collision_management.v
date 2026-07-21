`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.07.2026 12:22:20
// Design Name: 
// Module Name: vehicle_collision_management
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


module vehicle_collision_management(

    input  [7:0] speed,      // 8-bit speed input from switches
    input  [7:0] distance,   // 8-bit distance input from switches
    output reg   warning_led  // 1-bit LED warning output
);

    always @(*) begin
        if (speed > 8'd60 && distance < 8'd20) 
        begin
            warning_led = 1'b1; // ON
        end 
        else 
        begin
            warning_led = 1'b0; // OFF
        end
    end
endmodule
