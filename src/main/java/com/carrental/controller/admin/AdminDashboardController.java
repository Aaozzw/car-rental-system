package com.carrental.controller.admin;

import com.carrental.entity.Car;
import com.carrental.entity.Order;
import com.carrental.service.CarService;
import com.carrental.service.OrderService;
import com.carrental.service.UserService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

/**
 * 管理后台：控制台（统计数据汇总）
 */
@Controller
@RequestMapping("/admin")
@PreAuthorize("hasRole('ADMIN')")
public class AdminDashboardController {

    @Autowired private CarService   carService;
    @Autowired private OrderService orderService;
    @Autowired private UserService  userService;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(Model mv) {
        // 车辆统计
        mv.addAttribute("totalCars",     carService.countByStatus(null));
        mv.addAttribute("availableCars", carService.countByStatus(Car.STATUS_AVAILABLE));
        mv.addAttribute("rentedCars",    carService.countByStatus(Car.STATUS_RENTED));
        mv.addAttribute("repairCars",    carService.countByStatus(Car.STATUS_REPAIR));

        // 订单统计
        mv.addAttribute("totalOrders",   orderService.countByStatus(null));
        mv.addAttribute("pendingOrders", orderService.countByStatus(Order.STATUS_PENDING));

        // 用户统计
        mv.addAttribute("totalUsers", userService.countTotal());

        // 收入统计
        mv.addAttribute("totalRevenue", orderService.sumTotalRevenue());

        // 最近10条订单
        PageInfo<Order> recent = orderService.listRecent(10);
        mv.addAttribute("recentOrders", recent.getList());

        // 侧边栏待办徽标
        mv.addAttribute("pendingOrderCount", orderService.countByStatus(Order.STATUS_PENDING));

        return "admin/dashboard";
    }
}