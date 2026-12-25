function plaintext = vigenere_decrypt(ciphertext, key)
    % Step 1: Generate the Vigenère square matrix
    vigenere_matrix = vigeneresquare();

    % Step 2: Convert key and ciphertext to lowercase and map to numbers

     key = lower(key);
    key = double(key) - double('a') + 1;
     key(key == -64) = 27; % Map space to 27


    ciphertext =  lower(ciphertext);
    ciphertext = double(ciphertext) -double('a') + 1;
      ciphertext(ciphertext == -96) = 27; % Map space to 27

    % Step 3: Adjust key length to match ciphertext length
    keyIndex = mod(0:(numel(ciphertext)-1), numel(key)) + 1;
    k = key(keyIndex);

    

    % Step 4: Decrypt using the Vigenère square
    
    % Step 4: Decrypt using the Vigenère square
    plaintext = zeros(1, numel(ciphertext));
    for i = 1:numel(ciphertext)
        row = vigenere_matrix(k(i), :);
        plaintext(i) = find(row == ciphertext(i));
    end

    % Step 5: Convert numeric values back to characters for plaintext
    for i = 1:numel(plaintext)
        if plaintext(i) == 27
            plaintext(i) = ' ';
        else
            plaintext(i) = char(plaintext(i) + 64);
        end
    end

    disp(['Plaintext: ', plaintext]) 
end
