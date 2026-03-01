package com.carrental.controller.admin;

import com.carrental.entity.Car;
import com.carrental.entity.Order;
import com.carrental.mapper.OrderMapper;
import com.carrental.service.CarService;
import com.carrental.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;
import java.util.Map;

/**
 * 管理后台：数据统计与报表
 * 继承 AdminBaseController → 侧边栏徽标自动注入
 */
@Controller
@RequestMapping("/admin/stats")
public class AdminStatsController extends AdminBaseController {

    @Autowired private CarService  carService;
    @Autowired private UserService userService;
    @Autowired private OrderMapper orderMapper;

    @GetMapping({"", "/"})
    public String stats(Model mv) {
        // ── 车辆统计 ──────────────────────────────────────
        mv.addAttribute("totalCars",      carService.countByStatus(null));
        mv.addAttribute("availableCars",  carService.countByStatus(Car.STATUS_AVAILABLE));
        mv.addAttribute("rentedCars",     carService.countByStatus(Car.STATUS_RENTED));
        mv.addAttribute("repairCars",     carService.countByStatus(Car.STATUS_REPAIR));

        // ── 订单统计 ──────────────────────────────────────
        mv.addAttribute("totalOrders",    orderService.countByStatus(null));
        mv.addAttribute("pendingOrders",  orderService.countByStatus(Order.STATUS_PENDING));
        mv.addAttribute("rentingOrders",  orderService.countByStatus(Order.STATUS_RENTING));
        mv.addAttribute("returnedOrders", orderService.countByStatus(Order.STATUS_RETURNED));
        mv.addAttribute("cancelOrders",   orderService.countByStatus(Order.STATUS_CANCELLED));

        // ── 用户 & 收入 ───────────────────────────────────
        mv.addAttribute("totalUsers",   userService.countTotal());
        mv.addAttribute("totalRevenue", orderService.sumTotalRevenue());

        // ── 近12个月趋势：手动拼 JSON，不依赖 Jackson ─────
        List<Map<String, Object>> monthData = orderMapper.countByMonth();
        mv.addAttribute("monthDataJson", buildMonthJson(monthData));

        return "admin/stats";
    }

    /**
     * 手动把 [{month:"2024-01", count:5},...] 拼成 JSON 字符串
     * 避免额外引入 Jackson 依赖（Spring Boot Web 已内含，但显式 import 在某些配置下会找不到）
     */
    private String buildMonthJson(List<Map<String, Object>> data) {
        if (data == null || data.isEmpty()) return "[]";
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < data.size(); i++) {
            Map<String, Object> row = data.get(i);
            sb.append("{")
              .append("\"month\":\"").append(row.get("month")).append("\",")
              .append("\"count\":").append(row.get("count"))
              .append("}");
            if (i < data.size() - 1) sb.append(",");
        }
        sb.append("]");
        return sb.toString();
    }
}