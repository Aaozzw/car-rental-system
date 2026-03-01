package com.carrental.controller;

import com.carrental.common.exception.BusinessException;
import com.carrental.common.utils.SecurityUtils;
import com.carrental.entity.Car;
import com.carrental.entity.Order;
import com.carrental.entity.User;
import com.carrental.service.CarService;
import com.carrental.service.OrderService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

/**
 * 用户端：租车、续租、还车、我的订单
 */
@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired private OrderService  orderService;
    @Autowired private CarService    carService;
    @Autowired private SecurityUtils securityUtils;

    /** 下单页（GET）：选好车后进入确认页 */
    @GetMapping("/create/{carId}")
    public String createPage(@PathVariable Long carId, Model mv) {
        Car car = carService.getById(carId);
        if (car.getStatus() != Car.STATUS_AVAILABLE) {
            mv.addAttribute("errorMsg", "该车辆当前不可租赁");
            return "car/detail";
        }
        mv.addAttribute("car",   car);
        mv.addAttribute("today", LocalDate.now());
        return "order/create";
    }

    /** 提交下单（POST） */
    @PostMapping("/create")
    public String create(@RequestParam Long carId,
                         @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate startDate,
                         @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate endDate,
                         @RequestParam(required = false) String remark,
                         Model mv,
                         RedirectAttributes ra) {
        User currentUser = securityUtils.getCurrentUser();
        try {
            Order order = orderService.createOrder(
                    currentUser.getId(), carId, startDate, endDate, remark);
            ra.addFlashAttribute("successMsg",
                    "下单成功！订单号：" + order.getOrderNo() + "，请等待管理员审核。");
            return "redirect:/order/my";
        } catch (BusinessException e) {
            Car car = carService.getById(carId);
            mv.addAttribute("car",      car);
            mv.addAttribute("today",    LocalDate.now());
            mv.addAttribute("errorMsg", e.getMessage());
            return "order/create";
        }
    }

    /** 我的订单列表 */
    @GetMapping("/my")
    public String myOrders(@RequestParam(defaultValue = "1")  int     pageNum,
                           @RequestParam(defaultValue = "10") int     pageSize,
                           @RequestParam(required = false)    Integer orderStatus,
                           Model mv) {
        User currentUser = securityUtils.getCurrentUser();
        PageInfo<Order> pageInfo = orderService.listByUser(
                currentUser.getId(), orderStatus, pageNum, pageSize);
        mv.addAttribute("orders",   pageInfo.getList());
        mv.addAttribute("pageInfo", pageInfo);
        return "order/list";
    }

    /** 订单详情 */
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model mv) {
        Order order = orderService.getById(id);
        // 安全校验：只能看自己的订单（管理员不走此路由）
        User currentUser = securityUtils.getCurrentUser();
        if (!currentUser.isAdmin() && !order.getUserId().equals(currentUser.getId())) {
            return "redirect:/order/my";
        }
        mv.addAttribute("order", order);
        return "order/detail";
    }

    /** 取消订单 */
    @GetMapping("/cancel/{id}")
    public String cancel(@PathVariable Long id, RedirectAttributes ra) {
        User currentUser = securityUtils.getCurrentUser();
        try {
            orderService.cancelOrder(id, currentUser.getId());
            ra.addFlashAttribute("successMsg", "订单已取消");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/order/my";
    }

    /** 续租页（GET） */
    @GetMapping("/renew/{id}")
    public String renewPage(@PathVariable Long id, Model mv) {
        Order order = orderService.getById(id);
        mv.addAttribute("order", order);
        return "order/renew";
    }

    /** 续租提交（POST） */
    @PostMapping("/renew/{id}")
    public String renew(@PathVariable Long id,
                        @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate newEndDate,
                        RedirectAttributes ra) {
        try {
            orderService.renewOrder(id, newEndDate);
            ra.addFlashAttribute("successMsg", "续租成功！");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/order/my";
    }
}