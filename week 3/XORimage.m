function XORimage(input_image_file, key)
key_ascii = double(key); % Convert key to ASCII

% Open the image file in binary mode
fileID = fopen(input_image_file, 'rb');

% Read the data from the image file
image_data = fread(fileID, 'uint8'); % Read as a single column vector
fclose(fileID); % Close the file

% Get the size of the original image file in bytes
num_bytes = length(image_data);

% Preallocate the key_repeated array
key_repeated = zeros(num_bytes, 1); 

% Fill key_repeated in a circular manner to match the length of Plaintext
for i = 1:num_bytes
    key_repeated(i) = key_ascii(mod(i-1, length(key_ascii)) + 1); % Circular indexing
end

% Apply XOR operation bitwise between image data and key
encrypted_data = zeros(size(image_data)); % Preallocate for encrypted data
for i = 1:num_bytes
    encrypted_data(i) = bitxor(image_data(i), key_repeated(i)); % XOR operation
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
encrypted_filename = fullfile(savePath, saveFile);
fileID = fopen(encrypted_filename, 'wb');
fwrite(fileID, uint8(encrypted_data), 'uint8'); % Write in binary mode
fclose(fileID);

XORimage_decrypt(encrypted_filename, key)


