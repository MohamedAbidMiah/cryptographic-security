function ksa_main(plaintext, key)
nonce = randi(128,1, 5);

combined_key = [key nonce];


Z = uint8(PRGA(KSA(combined_key), size(plaintext,2)) );  %encrypting

P = uint8(plaintext);


res = bitxor(P, Z);

decrypt = bitxor(res, Z);%decrypting
%printing result in unicode
disp("the encrypted message is: " + char(Z));
disp("the decrypted message is: " + char(decrypt));
end