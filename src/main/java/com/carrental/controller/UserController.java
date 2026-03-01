package com.carrental.controller;

import com.carrental.common.exception.BusinessException;
import com.carrental.common.utils.SecurityUtils;
import com.carrental.entity.User;
import com.carrental.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * 用户端：注册、登录（登录由 Spring Security 处理）、个人中心
 */
@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired private UserService    userService;
    @Autowired private SecurityUtils  securityUtils;

    /** 登录页（GET） */
    @GetMapping("/login")
    public String loginPage() {
        return "user/login";
    }

    /** 注册页（GET） */
    @GetMapping("/register")
    public String registerPage() {
        return "user/register";
    }

    /** 注册提交（POST） */
    @PostMapping("/register")
    public String register(@RequestParam String username,
                           @RequestParam String password,
                           @RequestParam String confirmPassword,
                           @RequestParam String realName,
                           @RequestParam String phone,
                           @RequestParam(required = false) String email,
                           @RequestParam String idCard,
                           Model model,
                           RedirectAttributes ra) {
        // 二次密码校验
        if (!password.equals(confirmPassword)) {
            model.addAttribute("errorMsg", "两次密码不一致");
            return "user/register";
        }
        if (password.length() < 6) {
            model.addAttribute("errorMsg", "密码至少6位");
            return "user/register";
        }

        try {
            User user = new User();
            user.setUsername(username);
            user.setPassword(password);
            user.setRealName(realName);
            user.setPhone(phone);
            user.setEmail(email);
            user.setIdCard(idCard);
            userService.register(user);
            // 注册成功，跳转登录页并带成功提示
            ra.addAttribute("registered", true);
            return "redirect:/user/login";
        } catch (BusinessException e) {
            model.addAttribute("errorMsg", e.getMessage());
            return "user/register";
        }
    }

    /** 个人中心（GET） */
    @GetMapping("/profile")
    public String profile(Model model) {
        User currentUser = securityUtils.getCurrentUser();
        model.addAttribute("user", currentUser);
        return "user/profile";
    }

    /** 更新个人信息（POST） */
    @PostMapping("/profile/update")
    public String updateProfile(@RequestParam String realName,
                                @RequestParam String phone,
                                @RequestParam(required = false) String email,
                                RedirectAttributes ra) {
        User currentUser = securityUtils.getCurrentUser();
        try {
            User update = new User();
            update.setId(currentUser.getId());
            update.setRealName(realName);
            update.setPhone(phone);
            update.setEmail(email);
            userService.updateProfile(update);
            ra.addFlashAttribute("successMsg", "个人信息已更新");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/user/profile";
    }

    /** 修改密码（POST） */
    @PostMapping("/profile/changePwd")
    public String changePassword(@RequestParam String oldPassword,
                                 @RequestParam String newPassword,
                                 @RequestParam String confirmPassword,
                                 RedirectAttributes ra) {
        if (!newPassword.equals(confirmPassword)) {
            ra.addFlashAttribute("errorMsg", "两次新密码不一致");
            return "redirect:/user/profile";
        }
        User currentUser = securityUtils.getCurrentUser();
        try {
            userService.changePassword(currentUser.getId(), oldPassword, newPassword);
            ra.addFlashAttribute("successMsg", "密码修改成功，请重新登录");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/user/profile";
    }
}