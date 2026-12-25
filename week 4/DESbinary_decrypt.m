function DESbinary_decrypt(input_image_file, original_length, key_path)
original_length =  str2num(original_length);
%retrive key
fileID = fopen(key_path, 'r');  
key = fscanf(fileID, '%d');  
fclose(fileID);
key = reshape(key, 8, [])';

% Decryption
% Open the encrypted image file in binary mode
fileID = fopen(input_image_file, 'rb');

% Read the binary data from the image file
newimage_data = fread(fileID, 'uint8'); % Read as a single column vector
newimage_hex = lower(dec2hex(newimage_data)'); % Transpose 2×N
newimage_hex = newimage_hex(:)';  
fclose(fileID); % Close the file

%decrypt entire file
img_dec = DES(newimage_hex, key, 'DEC');
img_dec = img_dec(1:original_length);
img_bin = uint8(hex2dec(reshape(img_dec, 2, [])'));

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
disp(['Saving decrypted file to: ', decrypted_filename]);

% Save decrypted data to a new image file
fileID = fopen(decrypted_filename, 'wb');
fwrite(fileID, img_bin, 'uint8'); % Write in binary mode
fclose(fileID);

disp(['Image decrypted successfully as ', decrypted_filename]);
end