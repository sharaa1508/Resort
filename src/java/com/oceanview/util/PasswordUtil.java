package com.oceanview.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;

public class PasswordUtil {

    public static String generateSalt() {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        return bytesToHex(salt);
    }

    public static String hashPassword(String password, String saltHex) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            String input = saltHex + password;
            byte[] hashed = md.digest(input.getBytes(StandardCharsets.UTF_8));
            return bytesToHex(hashed);
        } catch (Exception e) {
            throw new RuntimeException("Password hashing error", e);
        }
    }

    public static boolean verifyPassword(String password, String saltHex, String expectedHash) {
        String actualHash = hashPassword(password, saltHex);
        return actualHash.equalsIgnoreCase(expectedHash);
    }

    private static String bytesToHex(byte[] bytes) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) sb.append(String.format("%02x", b));
        return sb.toString();
    }

    // Optional helper to generate admin/receptionist hash once:
    public static void main(String[] args) {
    String salt = "a1b2c3d4e5f60718293a4b5c6d7e8f90";
    String hash = hashPassword("Admin@123", salt);
    System.out.println(hash);
}
    String salt = "11223344556677889900aabbccddeeff";
String hash = hashPassword("Rec@123", salt);
    }
