package com.oceanview.test;

import com.oceanview.util.PasswordUtil;
import org.junit.Test;
import static org.junit.Assert.*;

public class PasswordUtilTest {

    @Test
    public void testPasswordHashing() {
        String password = "TestPassword123";
        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);
        
        assertNotNull(salt);
        assertNotNull(hash);
        assertTrue(PasswordUtil.verifyPassword(password, salt, hash));
    }

    @Test
    public void testInvalidPassword() {
        String password = "CorrectPassword";
        String salt = PasswordUtil.generateSalt();
        String hash = PasswordUtil.hashPassword(password, salt);
        
        assertFalse(PasswordUtil.verifyPassword("WrongPassword", salt, hash));
    }
}
