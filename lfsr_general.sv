`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.08.2026 14:22:28
// Design Name: 
// Module Name: lfsr_general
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


module lfsr_general #(parameter [3:0] seed =4'b0001)(rand_out,clock,reset);
 input clock,reset;
 output reg [3:0]rand_out;
 reg [3:0]temp;
 
 always_ff @(posedge clock,negedge reset)
 begin
 	if(!reset)
 	  temp <=seed;
 	else begin
 	  temp <= {temp[2:0],(temp[3]^temp[2])};
 	  rand_out <=temp;
 	end
 end
endmodule

