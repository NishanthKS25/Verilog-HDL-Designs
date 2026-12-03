`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 22:34:36
// Design Name: 
// Module Name: demux_1to4_tb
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


module demux_1to4_tb(

    );
    
    reg s0,s1,d; 
    wire i0,i1,i2,i3;
    
    demux_1to4 DUT(.s0(s0),.s1(s1),.d(d),.i0(i0),.i1(i1),.i2(i2),.i3(i3));
    integer i;
    initial begin 
    s0 = 0;
    s1 = 0;
    d = 0;
    #10;
   
    for( i =0; i<4 ; i=i+1)
    begin
    {s1,s0} = {s1,s0} +1;
    d =1;
    #10;
    end
    end
endmodule
