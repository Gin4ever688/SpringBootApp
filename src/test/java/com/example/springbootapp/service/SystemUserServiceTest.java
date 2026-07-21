package com.example.springbootapp.service;

import com.example.springbootapp.util.PasswordUtil;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.junit.jupiter.api.Assertions.*;

@ExtendWith(MockitoExtension.class)
class SystemUserServiceTest {

    @Test
    void encryptPassword_shouldProduce32CharHash() {
        String hash = PasswordUtil.encryptPassword("test123", "salt");
        assertNotNull(hash);
        assertEquals(32, hash.length());
    }

    @Test
    void encryptPassword_sameInput_shouldBeDeterministic() {
        String hash1 = PasswordUtil.encryptPassword("test123", "salt");
        String hash2 = PasswordUtil.encryptPassword("test123", "salt");
        assertEquals(hash1, hash2);
    }

    @Test
    void encryptPassword_differentSalt_shouldDiffer() {
        String hash1 = PasswordUtil.encryptPassword("test123", "salt1");
        String hash2 = PasswordUtil.encryptPassword("test123", "salt2");
        assertNotEquals(hash1, hash2);
    }

    @Test
    @Disabled("requires MyBatis context for lambdaQuery()")
    void login_nonexistentUser_shouldReturnNull() {
    }

    @Test
    @Disabled("requires MyBatis context for lambdaQuery()")
    void register_duplicateUsername_shouldThrow() {
    }
}