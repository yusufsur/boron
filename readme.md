# BORON Block Cipher Implementation

This repository contains a SystemVerilog implementation of the **BORON** lightweight block cipher.

## Overview

- **Block Size**: 64-bit
- **Key Size**: 80-bit
- **Rounds**: 25 rounds

The implementation supports both encryption and decryption operations managed by a central state machine.

## Directory Structure

The project code is located in the `rtl/` directory:

- **`boron.sv`**: Top-level module controlling the encryption/decryption state machine.
- **`boron_encrypt.sv` / `boron_decrypt.sv`**: Wrapper modules for the encryption and decryption datapath logic.
- **`round_enc.sv` / `round_dec.sv`**: Implements a single round of the cipher (S-box and Permutation layers).
- **`sbox.sv` / `sbox_dec.sv`**: The 4-bit Substitution Box (S-Box) and its inverse.
- **`key_scheduler.sv` / `key_scheduler_dec.sv`**: Logic for generating the 25 round keys from the master key.
- **`permutation_layer.sv`**: The linear diffusion layer.

## Module Interface

### Top-Level: `boron`

| Port Name | Direction | Width | Description |
|-----------|-----------|-------|-------------|
| `clk_i` | Input | 1 | System Clock |
| `rst_ni` | Input | 1 | Active-low Asynchronous Reset |
| `start_i` | Input | 1 | Start signal to initiate encryption |
| `text_i` | Input | 64 | 64-bit Plaintext input |
| `master_key_i` | Input | 80 | 80-bit Master Key input |
| `cipher_text_o` | Output | 64 | 64-bit Ciphertext output (available when `enc_done_o` is high) |
| `enc_done_o` | Output | 1 | Encryption done flag |
| `text_o` | Output | 64 | Decrypted plaintext output (available when `dec_done_o` is high) |
| `dec_done_o` | Output | 1 | Decryption done flag |

## Operation Details

The `boron` module operates using a Finite State Machine (FSM) with the following stages:

1.  **IDLE**: Waits for the `start_i` signal. Latches `text_i` and `master_key_i`.
2.  **ENCRYPT**: Performs 25 rounds of encryption.
    -   The structure of a round is: `AddRoundKey` -> `S-Box Layer` -> `Permutation Layer`.
    -   Upon completion, `cipher_text_o` is valid and `enc_done_o` is asserted.
3.  **DECRYPT_KEYGEN**: Advances the key scheduler to the final state to prepare for decryption (since decryption requires keys in reverse order).
4.  **DECRYPT**: Performs 25 rounds of decryption.
    -   The structure of a decryption round is: `Inverse Permutation` -> `Inverse S-Box` -> `AddRoundKey`.
5.  **FINNITO**: Finalizes the decryption process, updates `text_o`, and asserts `dec_done_o`.

## Key Schedule

The 80-bit key is updated every round using a combination of:
-   Circular rotation (left shift by 13 bits).
-   S-Box application on the least significant nibble.
-   XORing the round iteration counter with specific bits of the key.
