function DESbinary(input_image_file)
% Define the input image file and key
key = keygen;
% Open the image file in binary mode
fileID = fopen(input_image_file, 'rb');


% Read the data from the image file
image_data = fread(fileID, 'uint8');
image_hex = lower(dec2hex(image_data)'); % Transpose 2×N
image_hex = image_hex(:)';  
fclose(fileID); % Close the file



% Generate encryption
img_enc = DES(image_hex, key, 'ENC');
original_length = length (image_hex);
img_bin = uint8(hex2dec(reshape(img_enc, 2, [])'));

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
fwrite(fileID, img_bin, 'uint8'); % Write in binary mode
fclose(fileID);

% Save the key to a text file
    key_filename = fullfile(savePath, 'key.txt');
    fileID = fopen(key_filename, 'w'); 
    % Write key matrix row by row
[nRows, nCols] = size(key);
for i = 1:nRows
    fprintf(fileID, '    '); % Indentation
    fprintf(fileID, '%d     ', key(i, :)); % Print each row with spacing
    fprintf(fileID, '\n'); % New line
end

    fclose(fileID);
    

disp(['Length of image is: ', num2str(original_length)]);
end