package com.example.springbootapp.aspect;

import jakarta.servlet.http.HttpServletRequest;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import java.util.Arrays;

@Aspect
@Component
public class LogAspect {

    private static final Logger log = LoggerFactory.getLogger(LogAspect.class);

    @Around("execution(* com.example.springbootapp.controller.*.*(..))")
    public Object logRequest(ProceedingJoinPoint joinPoint) throws Throwable {
        long start = System.currentTimeMillis();

        ServletRequestAttributes attrs = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        HttpServletRequest request = attrs != null ? attrs.getRequest() : null;

        String method = request != null ? request.getMethod() : "-";
        String uri = request != null ? request.getRequestURI() : "-";
        String params = Arrays.toString(joinPoint.getArgs());

        log.info(">>> {} {} | args={}", method, uri, params);

        Object result;
        try {
            result = joinPoint.proceed();
        } catch (Throwable t) {
            long cost = System.currentTimeMillis() - start;
            log.error("<<< {} {} | cost={}ms | error={}", method, uri, cost, t.getMessage());
            throw t;
        }

        long cost = System.currentTimeMillis() - start;
        log.info("<<< {} {} | cost={}ms | response={}", method, uri, cost, result);

        return result;
    }
}