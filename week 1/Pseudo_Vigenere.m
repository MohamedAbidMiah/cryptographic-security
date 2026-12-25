function ciphertext = Pseudo_Vigenere(plaintext, key)
    % Step 1: Generate the Vigenère square matrix/ Call the function
    vigenere_matrix = vigeneresquare();

    % Step 2: Filter plaintext to remove non-letter characters and spaces
    plaintext = regexprep(plaintext, '[^a-z ]', '');

    % Step 3: Convert key and plaintext to lowercase and map to numbers
    key = lower(key);
    key = double(key) - double('a') + 1;
     key(key == -64) = 27; % Map space to 27


    plaintext = lower(plaintext);
    plaintext =  double(plaintext) - double('a') + 1;
    plaintext(plaintext == -64) = 27; % Map space to 27


    % Step 4: Adjust key length to match plaintext length
    
    keyIndex = mod(0:(numel(plaintext)-1), numel(key)) + 1;
    k = key(keyIndex);  
    


    % Step 5: Encrypt using the Vigenère square
     ciphertext = zeros(1, numel(plaintext));
    for i = 1:numel(plaintext)
        ciphertext(i) = vigenere_matrix(k(i), plaintext(i));
    end
    
    % Step 6: Convert numeric values back to characters for ciphertext
    for i = 1:numel(ciphertext)
        if ciphertext(i) == 27
            ciphertext(i)  = " ";
        else
            ciphertext(i) = char(ciphertext(i) + 64);
        end
    end
    ciphertext = char(ciphertext);
    disp("your encyrpted text is: " + ciphertext);
     return

end



