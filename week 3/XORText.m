function XORText(plaintext, key)
key_ascii = double(key); % Convert key to ASCII


plaintext_ascii = double(plaintext); % Convert plaintext to ASCII



% make sure key is same length as plaintext.
plaintext_length = length(plaintext_ascii);
key_length = length(key_ascii);

if key_length > plaintext_length
    key_ascii = key_ascii(1:plaintext_length);  
elseif key_length < plaintext_length
    key_ascii = repmat(key_ascii, 1, ceil(plaintext_length / key_length)); 
    key_ascii = key_ascii(1:plaintext_length); 
end

ciphertext = bitxor(plaintext_ascii, key_ascii); %encryption
fprintf('Encrypted: %s\n', char(ciphertext));

decrypted = char(bitxor(ciphertext, key_ascii));  % Convert back to string
    
disp(decrypted);
end



