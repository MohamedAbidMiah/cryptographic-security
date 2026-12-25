
% Encrypt the message
key = keygen;
class(key);
plaintext = input('Enter message for encryption:',"s");
original_length = length('hello world');
ans = DES('hello world', key, 'ENC');

% Generate HMAC of the encrypted message
hmac = HMAC(key, ans, 'SHA-256');

% Display encrypted message and HMAC
disp('Encrypted Message (Ciphertext):');
disp(ans);
disp('HMAC of Encrypted Message:');
disp(hmac);


clear input
% Example: Decrypt the message and verify HMAC
received_input = input('Enter the encrypted message:',"s"); % Simulate receiving the ciphertext
received_hmac = hmac;

% Recalculate the HMAC of the received input
recalculated_hmac = HMAC(key, received_input, 'SHA-256');

% Check if the recalculated HMAC matches the received HMAC
if strcmp(recalculated_hmac, received_hmac)
    disp('HMACs match. Message integrity verified!');
    % Now, decrypt the message
    decrypted_message = DES(received_input, key, 'DEC');
    decrypted_message = decrypted_message(1:original_length);
    disp('Decrypted Message:');
    disp(decrypted_message);
else
    disp('HMACs do not match! The message may have been tampered with.');
end