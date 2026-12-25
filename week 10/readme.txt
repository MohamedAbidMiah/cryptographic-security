This code asks for Two prime numbers and then computes Public and Private key. Then the message is encrypted using Public key and decrypted using Private key. An example is shown in figure.

How to Use
Step 1: Input Two Prime Numbers

The program will prompt you to input two prime numbers, pp and qq.

Example Input:

Enter the prime no. for p: 61
Enter the prime no. for q: 53

Output:

n=3843
phi(3843) is 3720
d=2429
Public key is (389,3843)
Private key is (2429,3843)

Step 2: Input the Message

Next, input the message you wish to encrypt. The message should be a string (e.g., "Hello World").

Example Input:

Enter the message: 'Hello World'

Output (ASCII equivalent of message):

ASCII equivalent of message:
    39    72   101   108   108   111    32    87   111   114   108   100    39

Step 3: Encryption

The program will encrypt the message using the public key.

Example Output (Encrypted Message):

The encrypted message is:
    432    1941    875    535    535    2146    1005    444    2146    1980    535    1530    432

Step 4: Decryption

The encrypted message will be decrypted using the private key.

Example Output (Decrypted Message):

The decrypted message in ASCII is:
    39    72   101   108   108   111    32    87   111   114   108   100    39

The decrypted message is: 'Hello World'