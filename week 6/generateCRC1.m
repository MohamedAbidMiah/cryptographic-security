function crc = generateCRC1(data)
    % Define the CRC-8 polynomial (0x07 for x^8 + x^2 + x + 1)
    poly = uint8(0x07);
    crc = uint8(0xFF);  % Initial CRC value for CRC-8

    % Determine the input type and read data accordingly
    if ischar(data) && isfile(data)
        % If data is a file path, read the file as bytes
        fid = fopen(data, 'rb');
        if fid == -1
            error('Unable to open file. Check if the file path is correct.');
        end
        dataBytes = fread(fid, '*uint8');  % Read file contents as uint8 array
        fclose(fid);
        
    elseif ischar(data)
        % Convert character data (string) to bytes
        dataBytes = uint8(data);
    elseif isnumeric(data)
        % Treat numeric data directly as bytes
        dataBytes = uint8(data);
    else
        error('Input must be a character array, numeric array, or a valid file path.');
    end
 % Display data bytes
        fprintf('Data bytes read (%d bytes):\n', length(dataBytes));
        disp(dataBytes');
    % Process each byte in dataBytes
    for byte = dataBytes(:)'  % Ensure row vector for iteration
        crc = bitxor(crc, byte);  % XOR current byte with CRC
        
        % Process each of the 8 bits in the byte
        for i = 1:8
            if bitget(crc, 8)  % Check if leftmost bit is 1
                crc = bitxor(bitshift(crc, 1), poly);  % Shift and XOR with polynomial
            else
                crc = bitshift(crc, 1);  % Just shift left if no XOR needed
            end
        end
    end

    % Ensure CRC is within 8-bit bounds
   crc = bitand(crc, uint8(255));
    
    % Display the final CRC value
    fprintf('Final CRC: 0x%02X\n', crc);
end
