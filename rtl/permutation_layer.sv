`timescale 1ns / 1ps

module permutation_layer 
(

    input  logic [63:0] permutation_layer_in,        
    output logic [63:0] permutation_layer_out  
);

logic [63:0] block_shuffled_out, round_permuted_out;

block_shuffle_layer block_shuffle_layer_inst
(
    .block_shuffle_in(permutation_layer_in),
    .block_shuffle_out(block_shuffled_out)
);  

round_permutation_layer round_permutation_layer_inst
(
    .round_permutation_in(block_shuffled_out),
    .round_permutation_out(round_permuted_out)
);  

XOR_layer XOR_layer_inst
(
    .xor_layer_in(round_permuted_out),
    .xor_layer_out(permutation_layer_out)
);  


endmodule
