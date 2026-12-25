
% One-Time Pad (OTP) function
function one_time_pad(plaintext)
    % Create the stream for random number generation
    s = RandStream('mt19937ar', 'Seed', 'shuffle');
    
    % Define plaintext

    
    % Define allowed characters
    allowed_chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

    % Generate a random key of the same length as the plaintext
    key = rand(s, 1, length(plaintext)) * length(allowed_chars);
    key = round(key); % Map to integers between 1 and the number of allowed characters
    
    
    % Encrypt the message using XOR
    plaintext_ascii = double(plaintext);  % Convert plaintext to ASCII values
    key_ascii = double(key);  % Convert key to ASCII values
    ciphertext = bitxor(plaintext_ascii, key_ascii);  % XOR plaintext with key

    % Display results
    fprintf('Encrypted: %s\n', char(ciphertext));
    fprintf('key used: %s\n', key_ascii);
end
