function vigenere_matrix = vigeneresquare()
    % Define the size of the matrix (26 letters + 1 space = 27 characters)
    count = 27;
    
    % Create an array that represents the alphabet (A = 1, ..., Z = 26, SPACE = 27)
    alphabet = [1:26, 27]; % 1-26 for letters, 27 for space
    
    % Initialize the Vigenère matrix (empty 27x27 matrix)
    vigenere_matrix = zeros(count, count, 'double');
    
    % Loop through each row (from 0 to 26, representing shifts)
    for row = 0:count-1
        % Shift the alphabet left by 'row' positions
        shifted_alphabet = circshift(alphabet, [0, -row]);
        
        % Assign the shifted alphabet to the current row of the matrix
        vigenere_matrix(row + 1, :) = shifted_alphabet; % Add semicolon here
    end
end
