`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.07.2026 12:24:53
// Design Name: 
// Module Name: vehicle_collision_management_tb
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


module vehicle_collision_management_tb();
    reg  [7:0] speed;
    reg  [7:0] distance;
    wire warning_led;
    // Instantiate Unit Under Test (UUT)
    vehicle_collision_management uut (.speed(speed), .distance(distance), .warning_led(warning_led));
    initial begin
        // Test Case 1: Speed <= 60, Distance >= 20 -> OFF
        speed = 50; distance = 30; #10;
        // Test Case 2: Speed > 60, Distance >= 20 -> OFF
        speed = 70; distance = 30; #10;
        // Test Case 3: Speed <= 60, Distance < 20 -> OFF
        speed = 50; distance = 10; #10;
        // Test Case 4: Speed > 60, Distance < 20 -> ON
        speed = 70; distance = 10; #10;
        // Test Case 5: Speed > 60, Distance < 20 -> ON
        speed = 80; distance = 15; #10;
        $finish;
    end
endmodule
