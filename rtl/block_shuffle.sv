`timescale 1ns / 1ps

module block_shuffle 
(

    input  logic [15:0] blockshuffle_in,        
    output logic [15:0] blockshuffle_out  
);

wire [3:0] shuffle_reg [3:0];

assign shuffle_reg[0] = blockshuffle_in[3:0];
assign shuffle_reg[1] = blockshuffle_in[7:4];
assign shuffle_reg[2] = blockshuffle_in[11:8];
assign shuffle_reg[3] = blockshuffle_in[15:12];

assign blockshuffle_out = {shuffle_reg[1] ,shuffle_reg[0] ,shuffle_reg[3] ,shuffle_reg[2] };
endmodule
