`timescale 1ns / 1ps

module boron_decrypt 
(
    input  logic [63:0] cipher_i,               
    input  logic [63:0] key_i,               
    output logic [63:0] plain_text_o  
);

logic [63:0] round_dec_out;

round_dec round_dec_inst
(
    .round_dec_in(cipher_i),
    .round_dec_out(round_dec_out)
); 


assign plain_text_o = round_dec_out ^ key_i;


endmodule
