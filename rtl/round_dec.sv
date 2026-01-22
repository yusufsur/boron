`timescale 1ns / 1ps

module round_dec 
(

    input  logic [63:0] round_dec_in,        
    output logic [63:0] round_dec_out  
);

logic [63:0] permutation_layer_out2sbox;

permutation_layer_dec permutation_layer_dec_inst
(
    .permutation_layer_in(round_dec_in),
    .permutation_layer_out(permutation_layer_out2sbox)
);  


sbox_layer_dec sbox_layer_dec_inst
(
    .sbox_in(permutation_layer_out2sbox),
    .sbox_out(round_dec_out)
);  


endmodule
