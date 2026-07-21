package com.example.springbootapp.common;

public enum ErrorCode {

    SUCCESS(200, "success"),
    UNAUTHORIZED(401, "not logged in"),
    INVALID_CREDENTIALS(401, "invalid username or password"),
    PARAM_MISSING(400, "required parameter is missing"),
    PARAM_INVALID(400, "parameter validation failed"),
    USER_EXISTS(400, "username already exists"),
    NOT_FOUND(404, "resource not found"),
    DATA_CONFLICT(400, "data integrity violation"),
    INTERNAL_ERROR(500, "internal server error");

    private final int code;
    private final String msg;

    ErrorCode(int code, String msg) {
        this.code = code;
        this.msg = msg;
    }

    public int getCode() { return code; }
    public String getMsg() { return msg; }
}