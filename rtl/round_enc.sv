`timescale 1ns / 1ps

module round_enc 
(

    input  logic [63:0] round_enc_in,        
    output logic [63:0] round_enc_out  
);

logic [63:0] sboxed_out;

sbox_layer sbox_layer_enc_inst
(
    .sbox_in(round_enc_in),
    .sbox_out(sboxed_out)
);  

permutation_layer permutation_layer_enc_inst
(
    .permutation_layer_in(sboxed_out),
    .permutation_layer_out(round_enc_out)
);  

endmodule
