`timescale 1ns / 1ps
/* verilator lint_off WIDTHEXPAND */
/* verilator lint_off WIDTHTRUNC */
/* verilator lint_off UNUSEDSIGNAL */
/* verilator lint_off CASEINCOMPLETE */

// Written by Yusuf SUR
// yusuf.sur@sabanciuniv.edu

module boron 
(
    input  logic        clk_i,          // Clock signal.
    input  logic        rst_ni,         // Active-low reset signal.
    input  logic        start_i,        // Start signal to start the encryption process.
    input  logic [63:0] text_i,         // Input text to be encrypted.
    input  logic [79:0] master_key_i,   // Master key for the encryption.
    output logic [63:0] cipher_text_o,  // Encrypted version of the text_i
    output logic        enc_done_o,     // Signal to indicate the encryption process is completed.
    output logic [63:0] text_o,         // Decrypted version of the cipher_text_o.
    output logic        dec_done_o      // Signal to indicate the decryption process is completed.
);



typedef enum logic [2:0] {
  IDLE,
  ENCRYPT,
  DECRYPT_KEYGEN,
  DECRYPT,
  FINNITO
} state_t;

state_t state;

logic [79:0] master_key_reg, master_key_reg_dec;
logic [63:0] text_reg;
logic [79:0] keyscheduler_out, keyscheduler_out_dec;
logic [4:0]  counter;
logic [63:0] round_o;

logic [63:0] text_o_dec;
logic [63:0] cipher_dec_i;

always_ff @(posedge clk_i or negedge rst_ni) begin
    if(!rst_ni) begin
            state <= IDLE;
            text_reg <= 0;
            master_key_reg <= 0;
            counter <= 0;
            dec_done_o <= 0;
            enc_done_o <= 0;
    end else begin
            case (state) 
                IDLE: begin
                    enc_done_o <= 0;
                    dec_done_o <= 0;
                    if (start_i) begin
                        text_reg <= text_i;
                        master_key_reg <= master_key_i;
                        state <= ENCRYPT;
                    end else begin
                        state <= IDLE;
                    end
                end
                                                        
                ENCRYPT: begin
                    if (counter == 24) begin
                        state <= DECRYPT_KEYGEN;
                        counter <= 0;
                        enc_done_o <= 1;
                        cipher_text_o <= keyscheduler_out[63:0] ^ round_o;
                        master_key_reg <= master_key_i;
                    end else begin
                        master_key_reg <= keyscheduler_out;                   
                        text_reg <= round_o;                   
                        counter <= counter + 1;
                    end
                end
                              
                DECRYPT_KEYGEN: begin
                    
                    if (counter == 24) begin
                        state <= DECRYPT;
                        cipher_dec_i <= keyscheduler_out[63:0] ^ cipher_text_o;    
                        master_key_reg_dec <= master_key_reg;                    
                        counter <= counter-1;                    
                    end else begin                   
                        counter <= counter + 1;
                        master_key_reg <= keyscheduler_out;                   
                    end
                end                
                
                DECRYPT: begin
                    if (counter == 0) begin
                        state <= FINNITO;
//                        text_o <= keyscheduler_out_dec[63:0] ^ text_o_dec;
                        cipher_dec_i <= text_o_dec;
                        master_key_reg_dec <= keyscheduler_out_dec;                  
                    end else begin                   
                        counter <= counter - 1;
                        cipher_dec_i <= text_o_dec;
                        master_key_reg_dec <= keyscheduler_out_dec;                   
                    end
                end
                FINNITO: begin
                    text_o <= keyscheduler_out_dec[63:0] ^ text_o_dec;
                    state <= IDLE;
                    dec_done_o <= 1; 
                end
            endcase
    end
end


boron_encrypt boron_encrypt_inst
(
    .text_i(text_reg),
    .key_i(master_key_reg[63:0]),
    .cipher_text_o(round_o)
); 

boron_decrypt boron_decrypt_inst
(
    .cipher_i(cipher_dec_i),
    .key_i(master_key_reg_dec[63:0]),
    .plain_text_o(text_o_dec)
); 

key_scheduler key_scheduler_inst
(
    .key_scheduler_in(master_key_reg),
    .counter(counter),
    .key_scheduler_out(keyscheduler_out)
);  

key_scheduler_dec key_scheduler_dec_inst
(
    .key_scheduler_in(master_key_reg_dec),
    .counter(counter),
    .key_scheduler_out(keyscheduler_out_dec)
);  
endmodule
