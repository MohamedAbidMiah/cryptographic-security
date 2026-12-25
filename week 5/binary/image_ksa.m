function image_ksa(input_image_file, key)

% Open the image file in binary mode
fileID = fopen(input_image_file, 'rb');

% Read the data from the image file
image_data = fread(fileID, 'uint8'); % Read as a single column vector
fclose(fileID); % Close the file

% Get the size of the original image file in bytes
num_bytes = length(image_data);

% Generate keystream for encryption
keystream = uint8(PRGA(KSA(key), num_bytes));

% Apply XOR operation bitwise between image data and key
encrypted_data = zeros(size(image_data)); % Preallocate for encrypted data
for i = 1:num_bytes
    encrypted_data(i) = bitxor(image_data(i), keystream(i)); % XOR operation
end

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
fwrite(fileID, encrypted_data, 'uint8'); % Write in binary mode
fclose(fileID);

image_ksa_decrypt(encrypted_filename, keystream);