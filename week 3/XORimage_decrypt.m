function XORimage_decrypt(input_image_file, key)
key_ascii = double(key); % Convert key to ASCII
% Decryption
% Open the encrypted image file in binary mode

fileID = fopen(input_image_file, 'rb');

% Read the binary data from the image file

newimage_data = fread(fileID, 'uint8'); % Read as a single column vector
fclose(fileID); % Close the file

% Get the size of the original image file in bytes
num_bytes = length(newimage_data);

% Preallocate the key_repeated array
key_repeated = zeros(num_bytes, 1); 

% Fill key_repeated in a circular manner to match the length of Plaintext
for i = 1:num_bytes
    key_repeated(i) = key_ascii(mod(i-1, length(key_ascii)) + 1); % Circular indexing
end

% Apply XOR operation bitwise between image data and key
decrypted_data = zeros(size(newimage_data));
for i = 1:num_bytes
    decrypted_data(i) = bitxor(newimage_data(i), key_repeated(i)); % XOR operation
end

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

% Step 6: Save decrypted data to a new image file
fileID = fopen(decrypted_filename, 'wb');
fwrite(fileID, decrypted_data, 'uint8'); % Write in binary mode
fclose(fileID);
disp(['Image decrypted successfully as ', decrypted_filename]);
end