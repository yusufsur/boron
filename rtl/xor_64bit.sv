`timescale 1ns / 1ps

module xor_64bit 
(

    input  logic [63:0] A,        
    input  logic [63:0] B,  
    output logic [63:0] out  
);

always_comb begin
    out = A ^ B;
end

endmodule
