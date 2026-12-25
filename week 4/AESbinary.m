function AESbinary(input_image_file, key)
% Open the image file in binary mode
fileID = fopen(input_image_file, 'rb');


% Read the data from the image file
image_data = fread(fileID, 'uint32');
image_hex = lower(dec2hex(image_data, 8)'); % Transpose 2×N
image_hex = image_hex(:)';  
fclose(fileID); % Close the file



% Generate encryption
img_enc = Cipher(key,image_hex);
   img_bin = uint32(hex2dec(reshape(img_enc, 8, [])'));

%get filename and file extention. 
[filePath, fileName, fileExt] = fileparts(input_image_file);

% Open a dialog for the user to choose save location
[saveFile, savePath] = uiputfile(fullfile(filePath, ['encrypted_' fileName fileExt]));

% Check if user canceled the dialog
if saveFile == 0
    disp('User canceled file save.');
    return;
end

% Create full path for saving
encrypted_filename = fullfile(savePath, saveFile);
disp(['Saving encrypted file to: ', encrypted_filename]);

% Save the encrypted image
fileID = fopen(encrypted_filename, 'wb');
fwrite(fileID, img_bin, 'uint32'); % Write in binary mode
fclose(fileID);

% Decryption
% Open the encrypted image file in binary mode
fileID = fopen(encrypted_filename, 'rb');

% Read the binary data from the image file
newimage_data = fread(fileID, 'uint32'); % Read as a single column vector
newimage_hex = lower(dec2hex(newimage_data, 8)'); % Transpose 2×N
newimage_hex = newimage_hex(:)';  
fclose(fileID); % Close the file

%decrypt entire file
img_dec = InvCipher(key, newimage_hex);
    img_bin = uint32(hex2dec(reshape(img_dec, 8, [])'));

%get filename and file extention. 
[filePath, fileName, fileExt] = fileparts(input_image_file);

% Open a dialog for the user to choose save location
[saveFile, savePath] = uiputfile(fullfile(filePath, ['decrypted_' fileName fileExt]));

% Check if user canceled the dialog
if saveFile == 0
    disp('User canceled file save.');
    return;
end

% Create full path for saving
decrypted_filename = fullfile(savePath, saveFile);
disp(['Saving encrypted file to: ', encrypted_filename]);

% Save decrypted data to a new image file
fileID = fopen(decrypted_filename, 'wb');
fwrite(fileID, img_bin, 'uint32'); % Write in binary mode
fclose(fileID);

disp(['Image decrypted successfully as ', decrypted_filename]);
end