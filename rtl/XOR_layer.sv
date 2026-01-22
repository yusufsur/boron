`timescale 1ns / 1ps

module XOR_layer 
(

    input  logic [63:0] xor_layer_in,        
    output logic [63:0] xor_layer_out  
);

logic [15:0] W0,W1,W2,W3;
logic [15:0] Wxor0, Wxor1, Wxor2, Wxor3;

always_comb begin
    W0 = xor_layer_in[15:0];
    W1 = xor_layer_in[31:16];
    W2 = xor_layer_in[47:32];
    W3 = xor_layer_in[63:48];

    Wxor0 = W3 ^ W1 ^ W0;
    Wxor1 = W3 ^ W1; 
    Wxor2 = W2 ^ W0;  
    Wxor3 = W3 ^ W2 ^ W0;

    xor_layer_out = {Wxor3, Wxor2, Wxor1, Wxor0};
end

endmodule
