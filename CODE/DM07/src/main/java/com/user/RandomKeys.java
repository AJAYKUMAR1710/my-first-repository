package com.user;

import java.util.Random;

public class RandomKeys {
	public static String main() {
        // Define the length of the random string
        int length = 16;

        // Create a random object
        Random random = new Random();

        // Define the characters to choose from (uppercase, lowercase, digits)
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";

        // StringBuilder to hold the random string
        StringBuilder randomString = new StringBuilder();

        // Generate a random string of characters and digits
        for (int i = 0; i < length; i++) {
            // Generate a random index to pick a character from the "characters" string
            int randomIndex = random.nextInt(characters.length());
            randomString.append(characters.charAt(randomIndex)); // Append the character at the random index
        }

        // Print the random string
        //System.out.println("Random 16-character string: " + randomString.toString());
		return randomString.toString();
    }
}
