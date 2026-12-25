function [ S ] = KSA( key )


key = char(key);
key = uint16(key);


nonce = randi(128, 1, 5);  
combined_key = [key, nonce];
combined_key_length = length(combined_key);


S = 0:255;

j = 0;
for i = 0:255

    j = mod(j + S(i+1) + combined_key(mod(i, combined_key_length) + 1), 256);

    S([i+1, j+1]) = S([j+1, i+1]);
end

end


