function one_time_pad_decrypt(key, plaintext)
ciphertext = double(plaintext); 
key_ascii = double(key); 
    decrypted = char(bitxor(ciphertext, key_ascii));  %decrypting message
    fprintf('Decrypted message is: %s\n', decrypted);
end