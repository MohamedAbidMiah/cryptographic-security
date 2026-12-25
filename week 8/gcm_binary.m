function gcm_binary(input_image_file, iv, key, aad)

fileID = fopen(input_image_file, 'rb');

% Read the data from the image file
image_data = fread(fileID, 'uint8');
image_hex = lower(dec2hex(image_data)'); % Transpose 2×N
image_hex = image_hex(:)';  
fclose(fileID); % Close the file

% Encrypt the entire data
[C, T] = GCM_AE(key, iv, image_hex, aad); % Encrypt entire file at once
img_bin = uint8(hex2dec(reshape(C, 2, [])'));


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
[P, ~] = GCM_AD(key, iv, newimage_hex, aad, T);

img_bin = uint8(hex2dec(reshape(P, 2, [])'));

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
fwrite(fileID, img_bin, 'uint8'); % Write in binary mode
fclose(fileID);

disp(['Image decrypted successfully as ', decrypted_filename]);
end