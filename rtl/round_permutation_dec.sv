`timescale 1ns / 1ps

module round_permutation_dec
#(parameter SHIFT_AMOUNT = 15, DATA_LENGTH = 16)
(

    input  logic [DATA_LENGTH-1:0] permutation_in,        
    output logic [DATA_LENGTH-1:0] permutation_out  
);

assign permutation_out = (permutation_in >> SHIFT_AMOUNT) |  permutation_in << DATA_LENGTH - SHIFT_AMOUNT;

endmodule
