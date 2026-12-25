key = keygen;
class(key);
plaintext = 'hello';
original_length = length (plaintext);
answer = DES(plaintext, key, 'ENC');

DecryptedText = DES(answer, key, 'DEC');

DecryptedText = DecryptedText(1:original_length);

key='000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f';

In='00112233445566778899aabbccddeeff';

Out = Cipher(key,In);



InvCipher(key, Out)



% Define the input image file and key
input_image_file = 'flower.png'; 
key = keygen;
class(key);

% Open the image file in binary mode
fileID = fopen(input_image_file, 'rb');


% Read the data from the image file
image_data = fread(fileID, 'uint8');
image_hex = lower(dec2hex(image_data)'); % Transpose 2×N
image_hex = image_hex(:)';  
fclose(fileID); % Close the file



% Generate keystream for encryption
img_enc = DES(image_hex, key, 'ENC');
original_length = length (image_hex);
img_bin = uint8(hex2dec(reshape(img_enc, 2, [])'));



% Save the encrypted image
encrypted_filename = ['encrypted_' input_image_file ];
fileID = fopen(encrypted_filename, 'wb');
fwrite(fileID, img_bin, 'uint8'); % Write in binary mode
fclose(fileID);

% Decryption
% Open the encrypted image file in binary mode
fileID = fopen(encrypted_filename, 'rb');

% Read the binary data from the image file
newimage_data = fread(fileID, 'uint8'); % Read as a single column vector
newimage_hex = lower(dec2hex(newimage_data)'); % Transpose 2×N
newimage_hex = newimage_hex(:)';  
fclose(fileID); % Close the file

%decrypt entire file
img_dec = DES(newimage_hex, key, 'DEC');
img_dec = img_dec(1:original_length);
img_bin = uint8(hex2dec(reshape(img_dec, 2, [])'));

% Save decrypted data to a new image file
decrypted_filename = ['decrypted_' input_image_file];
fileID = fopen(decrypted_filename, 'wb');
fwrite(fileID, img_bin, 'uint8'); % Write in binary mode
fclose(fileID);

disp(['Image decrypted successfully as ', decrypted_filename]);