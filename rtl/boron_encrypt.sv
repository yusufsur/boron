`timescale 1ns / 1ps

module boron_encrypt 
(
    input  logic [63:0] text_i,        
    input  logic [63:0] key_i,        
    output logic [63:0] cipher_text_o  // Encrypted version of the text_i
);


logic [63:0] textXORkey;

assign textXORkey = text_i ^ key_i;

round_enc round_enc_inst
(
    .round_enc_in(textXORkey),
    .round_enc_out(cipher_text_o) // cipher
);   

endmodule
