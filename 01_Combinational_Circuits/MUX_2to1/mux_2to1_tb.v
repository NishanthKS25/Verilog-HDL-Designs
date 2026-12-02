`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 12:06:02
// Design Name: 
// Module Name: mux_2to1_tb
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


module mux_2to1_tb;

    reg a, b, s;
    wire y;

    // Instantiate the DUT
    mux_2to1 dut (
        .a(a),
        .b(b),
        .s(s),
        .y(y)
    );

    initial begin

        // Test 1
        a = 0; b = 0; s = 0;
        #10;

        // Test 2
        a = 0; b = 1; s = 0;
        #10;

        // Test 3
        a = 1; b = 0; s = 0;
        #10;

        // Test 4
        a = 1; b = 1; s = 0;
        #10;

        // Test 5
        a = 0; b = 0; s = 1;
        #10;

        // Test 6
        a = 0; b = 1; s = 1;
        #10;

        // Test 7
        a = 1; b = 0; s = 1;
        #10;

        // Test 8
        a = 1; b = 1; s = 1;
        #10;

        $finish;


    end

endmodule
