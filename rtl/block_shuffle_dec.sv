`timescale 1ns / 1ps

module block_shuffle_dec 
(

    input  logic [15:0] blockshuffle_in,        
    output logic [15:0] blockshuffle_out  
);

wire [3:0] shuffle_reg_dec [3:0];

assign shuffle_reg_dec[0] = blockshuffle_in[3:0];
assign shuffle_reg_dec[1] = blockshuffle_in[7:4];
assign shuffle_reg_dec[2] = blockshuffle_in[11:8];
assign shuffle_reg_dec[3] = blockshuffle_in[15:12];

assign blockshuffle_out = {shuffle_reg_dec[3] ,shuffle_reg_dec[2] ,shuffle_reg_dec[1] ,shuffle_reg_dec[0] };
endmodule
