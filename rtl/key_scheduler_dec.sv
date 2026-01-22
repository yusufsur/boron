`timescale 1ns / 1ps

module key_scheduler_dec 
(

    input  logic [79:0] key_scheduler_in,        
    input  logic [4:0]  counter,        
    output logic [79:0] key_scheduler_out  
);

logic [79:0] key_round_reg_dec;


wire [3:0] key_round_reg_lsb;
wire [3:0] key_round_reg_lsb_sboxout;

assign key_round_reg_lsb = key_scheduler_in[3:0];

    sbox_dec sbox_dec_inst (
        .sbox_in(key_round_reg_lsb),
        .sbox_out(key_round_reg_lsb_sboxout)
    );  


wire [4:0] key_round_reg_msb;
assign key_round_reg_msb = key_scheduler_in[63:59];

wire [4:0] counterXORmsb;
assign counterXORmsb = counter ^ key_round_reg_msb;

assign key_round_reg_dec = {key_scheduler_in[79:64], counterXORmsb, key_scheduler_in[58:4], key_round_reg_lsb_sboxout};

    round_permutation_dec  
    #(.SHIFT_AMOUNT(13),
      .DATA_LENGTH(80))        
    round_permutation_inst
    (
        .permutation_in(key_round_reg_dec),
        .permutation_out(key_scheduler_out)
    ); 

endmodule
