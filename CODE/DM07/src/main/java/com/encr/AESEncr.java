package com.encr;

import java.io.InputStream;
import java.util.Base64;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;

public class AESEncr {

	public static SecretKey generateAESKey() throws Exception {
        KeyGenerator keyGenerator = KeyGenerator.getInstance("AES");
        keyGenerator.init(128); // AES-128, you can use 192 or 256 for stronger encryption
        return keyGenerator.generateKey();
    }

    // Method to encrypt a string using AES
    public static String encrypt(String plaintext, SecretKey secretKey) throws Exception {
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(Cipher.ENCRYPT_MODE, secretKey);

        byte[] encryptedBytes = cipher.doFinal(plaintext.getBytes());

        // Convert encrypted bytes to Base64 for readable output
        return Base64.getEncoder().encodeToString(encryptedBytes);
    }

    // Method to decrypt a string using AES
    public static String decrypt(String ciphertext, SecretKey secretKey) throws Exception {
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(Cipher.DECRYPT_MODE, secretKey);

        byte[] decryptedBytes = cipher.doFinal(Base64.getDecoder().decode(ciphertext));

        return new String(decryptedBytes);
    }

    public static void main(String[] args) {
        try {
            // Generate AES key
            SecretKey secretKey = generateAESKey();
            System.out.println("ggggggggggggggggggg"+"  "+secretKey);

            // Original text to be encrypted
            String originalText = "This is a secret message.";

            // Encrypt the message
            String encryptedText = encrypt(originalText, secretKey);
            System.out.println("Encrypted Text (Base64): " + encryptedText);

            // Decrypt the message back to original
            String decryptedText = decrypt(encryptedText, secretKey);
            System.out.println("Decrypted Text: " + decryptedText);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
