`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2025 05:05:13 PM
// Design Name: 
// Module Name: rng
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


module rng(
    input clk,
    output [3:0]rank
);

wire X3, X5, X8, X18, X22, X24, X28, X32, X34, X38, X42, X44, X61, X68, X69, X70, X88, X90, X91, X92, X101, X106, X108, X109, X110;

buf U3 (X3,X61);
and U5 (X5,X3, 1'b1);
xor U8 (X8,X3, 1'b1);
buf U18 (X18,X68);
and U22 (X22,X18, X5);
xor U24 (X24,X18, X5);
buf U28 (X28,X69);
and U32 (X32,X28, X22);
xor U34 (X34,X28, X22);
buf U38 (X38,X70);
and U42 (X42,X38, X32);
xor U44 (X44,X38, X32);

dff U61 (.data_out(X61), .in_D(X106), .in_CLK(clk));
dff U68 (.data_out(X68), .in_D(X108), .in_CLK(clk));
dff U69 (.data_out(X69), .in_D(X109), .in_CLK(clk));
dff U70 (.data_out(X70), .in_D(X110), .in_CLK(clk));

xnor U88 (X88,X8,  1'b1);
xnor U90 (X90,X24);
xnor U91 (X91,X34, 1'b1);
xnor U92 (X92,X44, 1'b1);

nand U101 (X101,X88, X90, X91, X92);

and U106 (X106,X8,  X101);
and U108 (X108,X24, X101);
and U109 (X109,X34, X101);
and U110 (X110,X44, X101);

mux #(16,1) U124 (
    .data_out(rank[3]),
    .select_in( {X44,X34,X24,X8} ),
    .data_in( {1'bx,1'bx,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,
               1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'b1,1'bx} )
);

mux #(16,1) U125 (
    .data_out(rank[2]),
    .select_in( {X44,X34,X24,X8} ),
    .data_in( {1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,
               1'b1,1'b1,1'b1,1'b1,1'bx,1'bx,1'bx,1'bx} )
);

mux #(16,1) U126 (
    .data_out(rank[1]),
    .select_in( {X44,X34,X24,X8} ),
    .data_in( {1'bx,1'bx,1'b1,1'b1,1'b1,1'b1,1'bx,1'bx,
               1'b1,1'b1,1'bx,1'bx,1'b1,1'b1,1'b1,1'bx} )
);

mux #(16,1) U127 (
    .data_out(rank[0]),
    .select_in( {X44,X34,X24,X8} ),
    .data_in( {1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'b1,1'bx,
               1'b1,1'bx,1'b1,1'bx,1'b1,1'bx,1'b1,1'bx} )
);

endmodule

