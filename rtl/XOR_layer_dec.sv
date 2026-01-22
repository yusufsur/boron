`timescale 1ns / 1ps

module XOR_layer_dec 
(

    input  logic [63:0] xor_layer_in,        
    output logic [63:0] xor_layer_out  
);

logic [15:0] Wxor0, Wxor1, Wxor2, Wxor3;
logic [15:0] W0, W1, W2, W3;

always_comb begin
    Wxor0 = xor_layer_in[15:0];
    Wxor1 = xor_layer_in[31:16];
    Wxor2 = xor_layer_in[47:32];
    Wxor3 = xor_layer_in[63:48];

    W0 = Wxor1 ^ Wxor0; 
    W1 = Wxor1 ^ Wxor2 ^ Wxor3;
    W2 = Wxor2 ^ Wxor1 ^ Wxor0; 
    W3 = Wxor3 ^ Wxor2; 

    xor_layer_out = {W3, W2, W1, W0};
end

endmodule
