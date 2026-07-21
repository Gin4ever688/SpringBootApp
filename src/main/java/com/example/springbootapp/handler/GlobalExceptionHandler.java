package com.example.springbootapp.handler;

import cn.dev33.satoken.exception.NotLoginException;
import cn.dev33.satoken.exception.NotPermissionException;
import cn.dev33.satoken.exception.NotRoleException;
import com.example.springbootapp.common.ErrorCode;
import com.example.springbootapp.common.Result;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice(basePackages = "com.example.springbootapp.controller")
public class GlobalExceptionHandler {

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public Result<Object> handleValidation(MethodArgumentNotValidException e) {
        String msg = e.getBindingResult().getFieldErrors().stream()
                .map(FieldError::getDefaultMessage)
                .findFirst()
                .orElse("parameter validation failed");
        return Result.error(ErrorCode.PARAM_INVALID, msg);
    }

    @ExceptionHandler(NotLoginException.class)
    public Result<Object> handleNotLogin(NotLoginException e) {
        return Result.error(ErrorCode.UNAUTHORIZED);
    }

    @ExceptionHandler(NotPermissionException.class)
    public Result<Object> handleNotPermission(NotPermissionException e) {
        return Result.error(403, "no permission: " + e.getPermission());
    }

    @ExceptionHandler(NotRoleException.class)
    public Result<Object> handleNotRole(NotRoleException e) {
        return Result.error(403, "no role: " + e.getRole());
    }

    @ExceptionHandler(DataIntegrityViolationException.class)
    public Result<Object> handleDataIntegrity(DataIntegrityViolationException e) {
        return Result.error(ErrorCode.DATA_CONFLICT, e.getMostSpecificCause().getMessage());
    }

    @ExceptionHandler(IllegalArgumentException.class)
    public Result<Object> handleIllegalArgument(IllegalArgumentException e) {
        return Result.error(ErrorCode.PARAM_INVALID, e.getMessage());
    }

    @ExceptionHandler(RuntimeException.class)
    public Result<Object> handleRuntime(RuntimeException e) {
        return Result.error(ErrorCode.PARAM_INVALID, e.getMessage());
    }

    @ExceptionHandler(Exception.class)
    public Result<Object> handleException(Exception e) {
        return Result.error(ErrorCode.INTERNAL_ERROR);
    }
}