package com.example.springbootapp.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;

public class PasswordUtil {

    private static final String CHARS = "abcdefghijklmnopqrstuvwxyz0123456789";

    /** 加密密码：MD5(MD5(password) + salt) */
    public static String encryptPassword(String password, String salt) {
        return md5(md5(password) + salt);
    }

    /** 校验密码：判断明文是否与存储的哈希一致 */
    public static boolean verifyPassword(String password, String salt, String storedHash) {
        return storedHash != null && storedHash.equals(encryptPassword(password, salt));
    }

    /** 生成6位随机盐 */
    public static String generateSalt() {
        SecureRandom random = new SecureRandom();
        StringBuilder sb = new StringBuilder(6);
        for (int i = 0; i < 6; i++) {
            sb.append(CHARS.charAt(random.nextInt(CHARS.length())));
        }
        return sb.toString();
    }

    private static String md5(String str) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] digest = md.digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("MD5 encryption failed", e);
        }
    }
}