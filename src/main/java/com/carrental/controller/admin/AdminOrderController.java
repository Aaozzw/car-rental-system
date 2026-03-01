package com.carrental.controller.admin;

import com.carrental.common.exception.BusinessException;
import com.carrental.common.utils.SecurityUtils;
import com.carrental.entity.Order;
import com.carrental.entity.User;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin/order")
public class AdminOrderController extends AdminBaseController {

    @Autowired private SecurityUtils securityUtils;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1")  int     pageNum,
                       @RequestParam(defaultValue = "15") int     pageSize,
                       @RequestParam(required = false)    String  orderNo,
                       @RequestParam(required = false)    Integer orderStatus,
                       @RequestParam(required = false)    Integer payStatus,
                       Model mv) {
        PageInfo<Order> pageInfo = orderService.listPage(
                orderNo, null, null, orderStatus, payStatus, pageNum, pageSize);
        mv.addAttribute("orders",   pageInfo.getList());
        mv.addAttribute("pageInfo", pageInfo);
        return "admin/order/list";
    }

    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model mv) {
        mv.addAttribute("order", orderService.getById(id));
        return "admin/order/detail";
    }

    @GetMapping("/confirm/{id}")
    public String confirm(@PathVariable Long id, RedirectAttributes ra) {
        try {
            orderService.confirmOrder(id);
            ra.addFlashAttribute("successMsg", "订单已审核通过，车辆已标记为租赁中");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/order/list";
    }

    @GetMapping("/return/{id}")
    public String returnCar(@PathVariable Long id, RedirectAttributes ra) {
        try {
            orderService.returnCar(id);
            ra.addFlashAttribute("successMsg", "还车成功，车辆已恢复可租赁状态");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/order/list";
    }

    /** Fix：从 Security 上下文取当前管理员 ID，不再硬编码 1L */
    @GetMapping("/cancel/{id}")
    public String cancel(@PathVariable Long id, RedirectAttributes ra) {
        try {
            User admin = securityUtils.getCurrentUser();
            orderService.cancelOrder(id, admin.getId());
            ra.addFlashAttribute("successMsg", "订单已取消");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/order/list";
    }
}