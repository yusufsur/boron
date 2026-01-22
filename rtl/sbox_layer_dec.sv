`timescale 1ns / 1ps

module sbox_layer_dec 
(

    input  logic [63:0] sbox_in,        
    output logic [63:0] sbox_out  
);


wire [3:0] sbox_wire [15:0];

genvar i;
generate
    for(i = 0; i < 16; i = i + 1) begin : GEN_SBOXLAYER
        assign sbox_wire[i] = sbox_in[(i*4)+: 4];
        
    sbox_dec sbox_inst (
        .sbox_in(sbox_wire[i]),
        .sbox_out(sbox_out[(i*4)+: 4])
    );
    end   
endgenerate

endmodule
