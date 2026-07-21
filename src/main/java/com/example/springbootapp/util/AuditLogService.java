package com.example.springbootapp.util;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

@Service
public class AuditLogService {

    private static final Logger auditLog = LoggerFactory.getLogger("AUDIT_LOGGER");

    @Async("auditExecutor")
    public void log(String method, String uri, int status, long duration, String user) {
        auditLog.info("{} {} | status={} | duration={}ms | by={}", method, uri, status, duration, user);
    }
}
