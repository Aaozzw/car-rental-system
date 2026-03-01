package com.carrental.controller.admin;

import com.carrental.entity.Order;
import com.carrental.mapper.InsuranceMapper;
import com.carrental.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.ModelAttribute;

/**
 * 管理后台 Controller 基类
 *
 * 使用 @ModelAttribute 在每次请求前自动注入侧边栏徽标数据，
 * 所有 Admin Controller 继承此类即可，无需每个方法单独调用。
 *
 * 解决问题：
 *  - pendingOrderCount  （待审核订单数，侧边栏红点）
 *  - expiringInsuranceCount（30天内到期保险数，侧边栏黄点）
 */
@PreAuthorize("hasRole('ADMIN')")
public abstract class AdminBaseController {

    @Autowired protected OrderService    orderService;
    @Autowired protected InsuranceMapper insuranceMapper;

    /** 每次请求自动执行，结果合并进 Model */
    @ModelAttribute("pendingOrderCount")
    public int pendingOrderCount() {
        return orderService.countByStatus(Order.STATUS_PENDING);
    }

    @ModelAttribute("expiringInsuranceCount")
    public int expiringInsuranceCount() {
        return insuranceMapper.countExpiringSoon(30);
    }
}