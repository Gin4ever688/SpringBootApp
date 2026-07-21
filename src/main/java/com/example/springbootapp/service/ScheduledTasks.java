package com.example.springbootapp.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@Component
public class ScheduledTasks {

    private static final Logger log = LoggerFactory.getLogger(ScheduledTasks.class);
    private final StringRedisTemplate redisTemplate;

    public ScheduledTasks(StringRedisTemplate redisTemplate) {
        this.redisTemplate = redisTemplate;
    }

    @Scheduled(cron = "${app.schedule.cleanup-tokens-cron:0 0 3 * * ?}")
    public void cleanupExpiredTokens() {
        log.info("Scheduled: cleaning up expired satoken keys...");
        try {
            var keys = redisTemplate.keys("satoken:*");
            int count = 0;
            for (String key : keys) {
                Long ttl = redisTemplate.getExpire(key);
                if (ttl != null && ttl <= 0) {
                    redisTemplate.delete(key);
                    count++;
                }
            }
            log.info("Cleaned up {} expired keys", count);
        } catch (Exception e) {
            log.warn("Failed to cleanup tokens: {}", e.getMessage());
        }
    }

    @Scheduled(cron = "${app.schedule.cleanup-tokens-cron:0 0 3 * * ?}")
    public void cleanupOldLogFiles() {
        log.info("Scheduled: cleaning up old log files...");
        try {
            Path logDir = Paths.get("logs");
            if (!Files.exists(logDir)) return;
            long cutoff = System.currentTimeMillis() - 90L * 86400000L;
            Files.walk(logDir)
                .filter(p -> p.toString().endsWith(".log") || p.toString().endsWith(".gz"))
                .filter(p -> {
                    try { return Files.getLastModifiedTime(p).toMillis() < cutoff; }
                    catch (IOException e) { return false; }
                })
                .forEach(p -> {
                    try {
                        Files.deleteIfExists(p);
                        log.info("Deleted old log: {}", p.getFileName());
                    } catch (IOException e) {
                        log.warn("Failed to delete {}: {}", p.getFileName(), e.getMessage());
                    }
                });
        } catch (Exception e) {
            log.warn("Failed to cleanup logs: {}", e.getMessage());
        }
    }
}
