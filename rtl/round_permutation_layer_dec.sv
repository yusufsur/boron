`timescale 1ns / 1ps

module round_permutation_layer_dec 
(

    input  logic [63:0] round_permutation_in,        
    output logic [63:0] round_permutation_out  
);

genvar i;
localparam int shift_amounts [4] = '{1,4,7,9};

localparam DATA_LENGTH = 16;

generate 
    for(i = 0; i < 4; i = i + 1) begin : GEN_ROUNDPERM      
        round_permutation_dec  
        #(.SHIFT_AMOUNT(shift_amounts[i]),
          .DATA_LENGTH(DATA_LENGTH))        
        round_permutation_dec_inst
        (
            .permutation_in(round_permutation_in[(i*16)+: 16]),
            .permutation_out(round_permutation_out[(i*16)+: 16])
        );  
    end 
endgenerate

endmodule
