`timescale 1ns / 1ps

module block_shuffle_layer_dec 
(

    input  logic [63:0] block_shuffle_in,        
    output logic [63:0] block_shuffle_out  
);

genvar i;
generate 
    for(i = 0; i < 4; i = i + 1) begin : GEN_ROUNDPERM      
        block_shuffle block_shuffle_dec_inst
        (
            .blockshuffle_in(block_shuffle_in[(i*16)+: 16]),
            .blockshuffle_out(block_shuffle_out[(i*16)+: 16])
        );  
    end 
endgenerate

endmodule
