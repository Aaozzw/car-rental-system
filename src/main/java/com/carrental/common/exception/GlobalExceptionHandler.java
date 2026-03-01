package com.carrental.common.exception;

import org.springframework.security.access.AccessDeniedException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletRequest;

/**
 * 全局异常处理
 * 统一捕获 BusinessException，转化为用户友好的提示
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    /**
     * 业务异常：直接跳回上一页并显示错误
     */
    @ExceptionHandler(BusinessException.class)
    public String handleBusiness(BusinessException ex,
                                 HttpServletRequest request,
                                 RedirectAttributes ra) {
        ra.addFlashAttribute("errorMsg", ex.getMessage());
        String referer = request.getHeader("Referer");
        return "redirect:" + (referer != null ? referer : "/");
    }

    /**
     * 权限不足（403）
     */
    @ExceptionHandler(AccessDeniedException.class)
    public String handleAccessDenied() {
        return "redirect:/user/login?forbidden=true";
    }

    /**
     * 其他未预期异常
     */
    @ExceptionHandler(Exception.class)
    public String handleGeneral(Exception ex, RedirectAttributes ra) {
        ra.addFlashAttribute("errorMsg", "系统异常，请稍后重试：" + ex.getMessage());
        return "redirect:/";
    }
}