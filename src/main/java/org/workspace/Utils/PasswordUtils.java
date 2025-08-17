package org.workspace.Utils;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtils {

    /**
     * Hashes a plain-text password using BCrypt.
     * @param plainTextPassword The password to hash.
     * @return The hashed password string.
     */
    public static String hashPassword(String plainTextPassword) {
        // BCrypt.gensalt() generates a random salt.
        return BCrypt.hashpw(plainTextPassword, BCrypt.gensalt());
    }

    /**
     * Verifies a plain-text password against a stored hashed password.
     * @param plainTextPassword The plain-text password entered by the user.
     * @param hashedPassword The hashed password retrieved from the database.
     * @return true if the passwords match, false otherwise.
     */
    public static boolean verifyPassword(String plainTextPassword, String hashedPassword) {
        // BCrypt.checkpw handles both the hashing and comparison internally.
        return BCrypt.checkpw(plainTextPassword, hashedPassword);
    }
}
