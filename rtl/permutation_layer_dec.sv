`timescale 1ns / 1ps

module permutation_layer_dec 
(

    input  logic [63:0] permutation_layer_in,        
    output logic [63:0] permutation_layer_out  
);

logic [63:0] round_permuted_out, XOR_layer_dec_out;

XOR_layer_dec XOR_layer_dec_inst
(
    .xor_layer_in(permutation_layer_in),
    .xor_layer_out(XOR_layer_dec_out)
);  

round_permutation_layer_dec round_permutation_layer_dec_inst
(
    .round_permutation_in(XOR_layer_dec_out),
    .round_permutation_out(round_permuted_out)
);  

block_shuffle_layer_dec block_shuffle_layer_dec_inst
(
    .block_shuffle_in(round_permuted_out),
    .block_shuffle_out(permutation_layer_out)
);  

endmodule

