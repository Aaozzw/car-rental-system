package com.carrental.controller.admin;

import com.carrental.common.exception.BusinessException;
import com.carrental.entity.User;
import com.carrental.service.UserService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * 管理后台：用户管理
 */
@Controller
@RequestMapping("/admin/user")
@PreAuthorize("hasRole('ADMIN')")
public class AdminUserController {

    @Autowired private UserService userService;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1")  int     pageNum,
                       @RequestParam(defaultValue = "15") int     pageSize,
                       @RequestParam(required = false)    String  username,
                       @RequestParam(required = false)    String  realName,
                       @RequestParam(required = false)    Integer status,
                       Model mv) {
        // 管理员列表只查普通用户
        PageInfo<User> pageInfo = userService.listPage(
                pageNum, pageSize, username, realName, User.ROLE_USER, status);
        mv.addAttribute("users",    pageInfo.getList());
        mv.addAttribute("pageInfo", pageInfo);
        return "admin/user/list";
    }

    /** 启用账户 */
    @GetMapping("/enable/{id}")
    public String enable(@PathVariable Long id, RedirectAttributes ra) {
        try {
            userService.updateStatus(id, User.STATUS_NORMAL);
            ra.addFlashAttribute("successMsg", "账户已启用");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/user/list";
    }

    /** 禁用账户 */
    @GetMapping("/disable/{id}")
    public String disable(@PathVariable Long id, RedirectAttributes ra) {
        try {
            userService.updateStatus(id, User.STATUS_DISABLED);
            ra.addFlashAttribute("successMsg", "账户已禁用");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/user/list";
    }
}