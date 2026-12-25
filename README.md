# cryptographic-security

A MATLAB (and Python) cryptography toolkit covering classical ciphers, symmetric encryption, hashing/MACs, authenticated encryption, and public-key cryptography, wrapped in an interactive menu (`main.m`).

## Contents

- `main.m` — Interactive CLI menu covering all implemented algorithms
- `week 1/` — Caesar and Vigenère ciphers (encryption & decryption)
- `week 2/` — One-Time Pad (encryption & decryption)
- `week 3/` — Bit-wise XOR cipher (text & image/binary)
- `week 4/` — DES & AES (text & binary)
- `week 5/` — RC4-style stream cipher (KSA/PRGA, text & binary)
- `week 6/` — CRC & file hashing
- `week 7/` — `DataHash`, DES utilities, and HMAC
- `week 8/` — AES-GCM authenticated encryption & decryption
- `week 9/` — Big-O / performance metrics
- `week 10/` — RSA encryption
- `week 11/` — Diffie-Hellman key exchange & ECC (`secp256k1`, MATLAB & Python)
- `binarytest/` — Sample test assets for binary encryption/decryption

## Running

Open the repository folder in MATLAB, add the weekly subfolders to the MATLAB path (`addpath(genpath(pwd))`), and run:

```matlab
main
```

Enter the menu number corresponding to the encryption, decryption, hashing, or key-exchange demo you want to run.
