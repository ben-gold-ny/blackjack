`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2025 05:04:38 PM
// Design Name: 
// Module Name: adder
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


module adder(
    input [3:0] new_card,
    input [4:0] p_score,
    output [4:0] p_score_new
);
wire X36, X40, X42, X43, X44, X55, X57, X59, X61, X69, X71, X73, X75;

xor U16 (p_score_new[0],p_score[0], new_card[0]);
xor U20 (p_score_new[1],p_score[1], new_card[1], X36);
xor U24 (p_score_new[2],p_score[2], new_card[2], X40);
xor U29 (p_score_new[3],p_score[3], new_card[3], X55);
xor U33 (p_score_new[4],p_score[4], X69);

and U36 (X36,new_card[0], p_score[0]);
or  U40 (X40,X42, X43, X44);
and U42 (X42,new_card[1], p_score[1]);
and U43 (X43,X36, new_card[1]);
and U44 (X44,X36, p_score[1]);

or  U55 (X55,X57, X59, X61);
and U57 (X57,new_card[2], p_score[2]);
and U59 (X59,X40, new_card[2]);
and U61 (X61,X40, p_score[2]);

or  U69 (X69,X71, X73, X75);
and U71 (X71,new_card[3], p_score[3]);
and U73 (X73,X55, new_card[3]);
and U75 (X75,X55, p_score[3]);
endmodule
