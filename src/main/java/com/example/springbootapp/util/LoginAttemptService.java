package com.example.springbootapp.util;

import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;
import java.util.concurrent.TimeUnit;

@Component
public class LoginAttemptService {

    private final StringRedisTemplate redisTemplate;

    private static final String PREFIX = "brute:";
    private static final int MAX_ATTEMPTS = 5;
    private static final long BLOCK_SECONDS = 300;

    public LoginAttemptService(StringRedisTemplate redisTemplate) {
        this.redisTemplate = redisTemplate;
    }

    public boolean isBlocked(String username) {
        String val = redisTemplate.opsForValue().get(PREFIX + username);
        return val != null && Integer.parseInt(val) >= MAX_ATTEMPTS;
    }

    public void recordFailed(String username) {
        String key = PREFIX + username;
        Long count = redisTemplate.opsForValue().increment(key);
        if (count != null && count == 1) {
            redisTemplate.expire(key, BLOCK_SECONDS, TimeUnit.SECONDS);
        }
    }

    public void clear(String username) {
        redisTemplate.delete(PREFIX + username);
    }
}