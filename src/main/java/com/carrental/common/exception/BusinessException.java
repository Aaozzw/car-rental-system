package com.carrental.common.exception;

/**
 * 业务异常
 * 在 Service 层抛出，Controller 层统一捕获并转为用户友好提示
 */
public class BusinessException extends RuntimeException {

    private final int code;

    public BusinessException(String message) {
        super(message);
        this.code = 500;
    }

    public BusinessException(int code, String message) {
        super(message);
        this.code = code;
    }

    public int getCode() { return code; }
}