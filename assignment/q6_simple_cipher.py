"""Q6 - decrypt a string by moving each letter back k steps on the A-Z wheel."""


def simpleCipher(encrypted, k):
    decrypted = ""
    for char in encrypted:
        position = ord(char) - ord("A")
        decrypted += chr((position - k) % 26 + ord("A"))
    return decrypted


if __name__ == "__main__":
    print(simpleCipher("VTAOG", 2))
