package com.example.springbootapp.common;

public class Result<T> {

    private int code;
    private String msg;
    private String errorCode;
    private T data;

    private Result() {}

    public static <T> Result<T> success(T data) {
        Result<T> r = new Result<>();
        r.code = 200;
        r.msg = "success";
        r.data = data;
        return r;
    }

    public static <T> Result<T> error(ErrorCode ec) {
        Result<T> r = new Result<>();
        r.code = ec.getCode();
        r.msg = ec.getMsg();
        r.errorCode = ec.name();
        return r;
    }

    public static <T> Result<T> error(ErrorCode ec, String detail) {
        Result<T> r = new Result<>();
        r.code = ec.getCode();
        r.msg = detail;
        r.errorCode = ec.name();
        return r;
    }

    public static <T> Result<T> error(int code, String msg) {
        Result<T> r = new Result<>();
        r.code = code;
        r.msg = msg;
        return r;
    }

    public int getCode() { return code; }
    public void setCode(int code) { this.code = code; }
    public String getMsg() { return msg; }
    public void setMsg(String msg) { this.msg = msg; }
    public String getErrorCode() { return errorCode; }
    public void setErrorCode(String errorCode) { this.errorCode = errorCode; }
    public T getData() { return data; }
    public void setData(T data) { this.data = data; }
}