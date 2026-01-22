`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Yusuf SUR
// yusuf.sur@sabanciuniv.edu
// Create Date: 19.08.2025 10:15:37
// Design Name: 
// Module Name: tb_boron
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_boron();

    logic clk_i = 0;         
    logic rst_ni;        
    logic start_i;       
    logic [63:0] text_i;        
    logic [79:0] master_key_i;  
    logic [63:0] cipher_text_o; 
    logic        enc_done_o;    
    logic [63:0] text_o;       
    logic dec_done_o;     

    boron dut (.*);


    always #10 clk_i = ~clk_i;

    initial begin
        
        rst_ni = 0;
        start_i = 0;
        text_i = 0;
        master_key_i = 0;
        
        #100
        rst_ni = 1;
        #110
        start_i =   1   ;     
        text_i  =   0   ; 
        master_key_i = 0 ;
        @(posedge dec_done_o);
        start_i = 0;
        #100
        start_i =   1   ;
        master_key_i = 0 ;     
        text_i = 64'h0123456789abcdef;
         @(posedge dec_done_o)$finish;      
   end
endmodule
/* verilator lint_on WIDTHTRUNC */
/* verilator lint_on WIDTHEXPAND */