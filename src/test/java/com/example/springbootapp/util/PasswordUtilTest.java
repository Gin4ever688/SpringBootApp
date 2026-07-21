package com.example.springbootapp.util;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class PasswordUtilTest {

    @Test
    void encryptPassword() {
        String password = "admin";
        String salt = "kl38c6";
        String encryptedPassword = PasswordUtil.encryptPassword(password, salt);
        System.out.printf("encryptedPassword: %s\n", encryptedPassword  );
        assertNotNull(encryptedPassword);
    }

    @Test
    void verifyPassword() {
    }

    @Test
    void generateSalt() {
    }
}