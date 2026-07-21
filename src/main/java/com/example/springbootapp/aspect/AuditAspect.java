package com.example.springbootapp.aspect;

import cn.dev33.satoken.stp.StpUtil;
import com.example.springbootapp.util.AuditLogService;
import jakarta.servlet.http.HttpServletRequest;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

@Aspect
@Component
public class AuditAspect {

    private final AuditLogService auditLogService;

    public AuditAspect(AuditLogService auditLogService) {
        this.auditLogService = auditLogService;
    }

    @Around("execution(* com.example.springbootapp.controller.*.*(..))")
    public Object audit(ProceedingJoinPoint pjp) throws Throwable {
        long start = System.currentTimeMillis();
        Object result;
        try {
            result = pjp.proceed();
        } catch (Throwable t) {
            long cost = System.currentTimeMillis() - start;
            logAudit(pjp, 500, cost);
            throw t;
        }
        long cost = System.currentTimeMillis() - start;
        logAudit(pjp, 200, cost);
        return result;
    }

    private void logAudit(ProceedingJoinPoint pjp, int status, long duration) {
        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        HttpServletRequest req = attrs != null ? attrs.getRequest() : null;
        if (req == null || "GET".equalsIgnoreCase(req.getMethod())) return;

        String user;
        try {
            user = StpUtil.isLogin() ? StpUtil.getLoginId().toString() : "-";
        } catch (Exception e) {
            user = "-";
        }

        auditLogService.log(req.getMethod(), req.getRequestURI(), status, duration, user);
    }
}
