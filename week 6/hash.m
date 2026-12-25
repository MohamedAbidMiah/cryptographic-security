function hash(input)
fileID = fopen(input, 'rb');
data = fread(fileID, 'uint8'); % Read as a single column vector
fclose(fileID); % Close the file
generateCRC1(data)
end