package com.carrental.common.utils;

import com.carrental.entity.User;
import com.carrental.mapper.UserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;

/**
 * Security 工具类
 * 在 Controller / Service 中通过 Spring 注入使用
 */
@Component
public class SecurityUtils {

    @Autowired
    private UserMapper userMapper;

    /**
     * 获取当前登录用户名
     */
    public static String getCurrentUsername() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !auth.isAuthenticated()) return null;
        return auth.getName();
    }

    /**
     * 获取当前登录用户完整信息（从数据库加载）
     */
    public User getCurrentUser() {
        String username = getCurrentUsername();
        if (username == null) return null;
        return userMapper.selectByUsername(username);
    }
}