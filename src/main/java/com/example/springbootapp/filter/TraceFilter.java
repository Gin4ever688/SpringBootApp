package com.example.springbootapp.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.slf4j.MDC;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.util.UUID;

@Component
@Order(1)
public class TraceFilter implements Filter {

    private static final Logger log = LoggerFactory.getLogger(TraceFilter.class);
    private static final String TRACE_ID = "traceId";

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpReq = (HttpServletRequest) request;
        long start = System.currentTimeMillis();

        try {
            String traceId = UUID.randomUUID().toString().replace("-", "");
            MDC.put(TRACE_ID, traceId);
            if (response instanceof HttpServletResponse httpResponse) {
                httpResponse.setHeader("X-Trace-Id", traceId);
            }

            log.info("=> {} {}", httpReq.getMethod(), httpReq.getRequestURI());

            chain.doFilter(request, response);
        } finally {
            long cost = System.currentTimeMillis() - start;
            HttpServletResponse httpResp = (HttpServletResponse) response;
            log.info("<= {} {} | {} | {}ms", httpReq.getMethod(), httpReq.getRequestURI(), httpResp.getStatus(), cost);
            MDC.remove(TRACE_ID);
        }
    }
}