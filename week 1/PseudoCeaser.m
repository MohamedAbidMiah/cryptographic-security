% Start of the MATLAB program

% Define a fixed shift value
shift = 3; % Set the shift value (e.g., 3)

% Prompt the user for a message
message = input('Enter the message: ', 's'); % Read user input as a string

% Convert the message to lowercase
message = lower(message); % Convert the entire message to lowercase

% Initialize the encrypted message as an empty string
encryptedMessage = '';

% Encrypt the message
for i = 1:length(message)
    character = message(i); % Get the current character
    % Get the ASCII value of the character
    asciiValue = double(character); % Convert character to ASCII value

    % Check if the character is a lowercase letter
    if asciiValue >= 97 && asciiValue <= 122 % (ASCII) a=97 and z=122 
        % Shift the character by the specified amount
        shiftedValue = asciiValue + shift;
        % Wrap around if it exceeds 'z'
        if shiftedValue > 122
            shiftedValue = shiftedValue - 26;
        end

    else
        % If it's not a letter, keep it unchanged
        shiftedValue = asciiValue;
    end

    % Convert the shifted ASCII value back to a character
    encryptedCharacter = char(shiftedValue); % Convert back to character
    % Append the encrypted character to the encrypted message
    encryptedMessage = [encryptedMessage, encryptedCharacter];
end

% Output/Print the encrypted message
disp(['The encrypted message is: ', encryptedMessage]);

% Initialize the decrypted message as an empty string
decryptedMessage = '';

% Decrypt the encrypted message
for i = 1:length(encryptedMessage)
    character = encryptedMessage(i); % Get the current character
    % Get the ASCII value of the character
    asciiValue = double(character); % Convert character to ASCII value

    % Check if the character is a lowercase letter
    if asciiValue >= 97 && asciiValue <= 122
        % Shift back the character by the specified amount
        shiftedValue = asciiValue - shift;
        % Wrap around if it goes below 'a'
        if shiftedValue < 97
            shiftedValue = shiftedValue + 26;
        end
    else
        % If it's not a letter, keep it unchanged
        shiftedValue = asciiValue;
    end

    % Convert the shifted ASCII value back to a character
    decryptedCharacter = char(shiftedValue); % Convert back to character
    % Append the decrypted character to the decrypted message
    decryptedMessage = [decryptedMessage, decryptedCharacter];
end

% Output the decrypted message
disp(['The decrypted message is: ', decryptedMessage]);

% End of the MATLAB program
