clc;
clear;

while true
    % Display menu options with proper formatting
    fprintf("\n========== Cryptography Menu ==========\n");
    fprintf(" 1.  Classic Cipher\n");
    fprintf(" 2.  One-time Pad\n");
    fprintf(" 3.  Bit-wise XOR Cipher (Binary)\n");
    fprintf(" 4.  Bit-wise XOR Cipher (Text)\n");
    fprintf(" 5.  DES (Binary)\n");
    fprintf(" 6.  DES (Text)\n");
    fprintf(" 7.  AES (Binary)\n");
    fprintf(" 8.  AES (Text)\n");
    fprintf(" 9.  Bit-wise Stream Cipher (Binary)\n");
    fprintf("10.  Bit-wise Stream Cipher (Text)\n");
    fprintf("11.  GCM (Binary)\n");
    fprintf("12.  RSA Encryption\n");
    fprintf("13.  Classic Cipher Decryption\n");
    fprintf("14.  One-time Pad Decryption\n");
    fprintf("15.  DES Decryption (Binary)\n");
    fprintf("16.  Hash (Text)\n");
    fprintf("17.  Hash (Binary)\n");
    fprintf("18.  HMAC\n");
    fprintf("19.  Diffie-Hellman Key Exchange\n");
    fprintf("20.  Elliptic Curve Cryptography (ECC)\n");
    fprintf("21.  nMetrics / Stats function\n");
    fprintf("22.  GCM\n");
    fprintf(" 0.  Exit\n");
    fprintf("=======================================\n");

    % Get user input
    choice = input("Enter your choice: ", 's');
    choice = str2double(choice);  % Convert choice to a number

    % Handle menu selection
    switch choice
        case 1
            fprintf("\n[Classic Cipher Selected]\n");
            key = input('Enter your key: ', "s");
            plaintext = input('Enter the message: ', "s");
            Pseudo_Vigenere(plaintext, key);
            
        case 2
            fprintf("\n[One-time Pad Selected]\n");
            plaintext = input('Enter the message: ', "s");
            one_time_pad(plaintext);
            
        case 3
            fprintf("\n[Bit-wise XOR Cipher (Binary) Selected]\n");
            key = input('Enter your key: ', "s");
            [file, location] = uigetfile();
            if file ~= 0
                XORimage(fullfile(location, file), key);
            else
                disp('Operation canceled.');
            end
            
        case 4
            fprintf("\n[Bit-wise XOR Cipher (Text) Selected]\n");
            plaintext = input('Enter your message: ', "s");
            key = input('Enter your key: ', "s");
            XORText(plaintext, key);
            
        case 5
            fprintf("\n[DES (Binary) Selected]\n");
            [file, location] = uigetfile();
            if file ~= 0
                DESbinary(fullfile(location, file));
            else
                disp('Operation canceled.');
            end
            
        case 6
            fprintf("\n[DES (Text) Selected]\n");
            key = keygen;
            plaintext = input('Enter the message: ', "s");
            enc = DES(plaintext, key, 'ENC');
            dnc  = DES(enc, key, 'DES');
            disp(['encrypted message is: ', enc]);
             disp(['crypted message is: ', enc]);
            
        case 7
            fprintf("\n[AES (Binary) Selected]\n");
            key = '000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f';
            [file, location] = uigetfile();
            if file ~= 0
                AESbinary(fullfile(location, file), key);
            else
                disp('Operation canceled.');
            end
            
        case 8
            fprintf("\n[AES (Text) Selected]\n");
            key = '000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f';
            plaintext = input('Enter the message: ', "s");
            Cipher(key, plaintext);
            
        case 9
            fprintf("\n[Bit-wise Stream Cipher (Binary) Selected]\n");
            key = input('Enter your key: ', "s");
            [file, location] = uigetfile();
            if file ~= 0
                image_ksa(fullfile(location, file), key);
            else
                disp('Operation canceled.');
            end
            
        case 10
            fprintf("\n[Bit-wise Stream Cipher (Text) Selected]\n");
            key = input('Enter your key: ', "s");
            plaintext = input('Enter the message: ', "s");
            ksa_main(plaintext, key);
            
        case 11
            fprintf("\n[GCM (Binary) Selected]\n");
            key = '44a74c1a57da2bf6d6838956cdca13f1b67cc6ad87d459bff544784083868171';
            iv = '4392367e62ef9aa706e3e801';
            aad = 'additional unencrypted instructions';
            [file, location] = uigetfile();
            if file ~= 0
                gcm_binary(fullfile(location, file), iv, key, aad);
            else
                disp('Operation canceled.');
            end
            
        case 12
            fprintf("\n[RSA Encryption Selected]\n");
            rsa_code();
            
        case 13
            fprintf("\n[Classic Cipher Decryption Selected]\n");
            key = input('Enter your key: ', "s");
            plaintext = input('Enter your encrypted message: ', "s");
            vigenere_decrypt(plaintext, key);
            
        case 14
            fprintf("\n[One-time Pad Decryption Selected]\n");
            key = input('Enter your key: ', "s");
            plaintext = input('Enter your encrypted message: ', "s");
            one_time_pad_decrypt(plaintext, key);
            
        case 15
            fprintf("\n[DES Decryption (Binary) Selected]\n");
            original_length = input('Enter original length: ', "s");
            [file, location] = uigetfile();
            if file ~= 0
                key_path = fullfile(location, 'key.txt');
                DESbinary_decrypt(fullfile(location, file), original_length, key_path);
            else
                disp('Operation canceled.');
            end
            
        case 16
            fprintf("\n[Hash (Text) Selected]\n");
            plaintext = input('Enter the message: ', "s");
            generateCRC1(plaintext);
            
        case 17
            fprintf("\n[Hash (Binary) Selected]\n");
            [file, location] = uigetfile();
            if file ~= 0
                hash(fullfile(location, file));
            else
                disp('Operation canceled.');
            end
            
        case 18
            fprintf("\n[HMAC Selected]\n");
            HMAC_main();
            
        case 19
            fprintf("\n[Diffie-Hellman Key Exchange Selected]\n");
            DHKey();
            
        case 20
            fprintf("\n[Elliptic Curve Cryptography (ECC) Selected]\n");
            secp256k1_GUI();
        case 21 
            fprintf("\nMetrics / Stats function Selected]\n")
            Bigo();
        case 22 
            fprintf("\nGCM Selected]\n")
            plaintext = input('Enter the message: ', "s");
            key = ['44a74c1a57da2bf6d6815' ...
                '1w38956cdca13f1b67cc6ad87d459bff544784083868171'];
            iv = '4392367e62ef9aa706e3e801';
            aad = 'additional unencrypted instructions';
            [C,T]=GCM_AE(key,iv,plaintext,aad);
            [P,A]=GCM_AD(key,iv,C,aad,T);
            disp(['encrypted message is: ', C]);
            disp(['decrypted message is: ', P]);
        case 0
            fprintf("\nExiting program...\n");
            break;
            
        otherwise
            fprintf("\n[Invalid choice! Please try again.]\n");
    end
end
