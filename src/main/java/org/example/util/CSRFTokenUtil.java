package org.example.util;

import java.security.SecureRandom;
import java.util.Base64;

/**
 * CSRF Token 工具类
 */
public class CSRFTokenUtil {
    
    private static final SecureRandom secureRandom = new SecureRandom();
    
    /**
     * 生成 CSRF Token
     */
    public static String generateToken() {
        byte[] tokenBytes = new byte[32];
        secureRandom.nextBytes(tokenBytes);
        return Base64.getEncoder().encodeToString(tokenBytes);
    }
    
    /**
     * 验证 CSRF Token
     */
    public static boolean validateToken(String sessionToken, String requestToken) {
        if (sessionToken == null || requestToken == null) {
            return false;
        }
        return sessionToken.equals(requestToken);
    }
}
