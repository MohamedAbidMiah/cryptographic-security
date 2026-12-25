import random
from ecdsa import SECP256k1, ellipticcurve
from ecdsa.util import string_to_number

# Define secp256k1 curve parameters (not directly needed with ecdsa, but for reference)
p = 0xFFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
a = 0  # Coefficient a for secp256k1 curve equation
b = 7  # Coefficient b for secp256k1 curve equation

# Base point G for secp256k1 curve
Gx = 0x79BE667EF9DCBBAC55A62A1F2BBD0B7A8E9E6A00A9E5B1B697F9D6A1A4D8F8F13
Gy = 0x483ADA7726A3C4655DA4FBFC0E1108A8FD17B448A68554199B47B5C34E6D44F4

# Create secp256k1 curve object from ecdsa library
curve = SECP256k1.curve
G = ellipticcurve.INFINITY  # Start with the point at infinity (identity point)

# Generate a random 256-bit private key (d)
private_key = random.randint(1, p - 1)

# Calculate the public key (Q) by multiplying the private key with the base point G
# In Python, we can use ecdsa's scalar multiplication to do this
public_key_point = private_key * SECP256k1.generator

# Extract the public key coordinates (x, y)
Qx = public_key_point.x()
Qy = public_key_point.y()

# Display the results
print(f"Private Key (d): {private_key}")
print(f"Public Key Q (x, y): ({Qx}, {Qy})")
