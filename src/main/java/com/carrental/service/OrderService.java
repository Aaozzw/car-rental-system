package com.carrental.service;

import com.carrental.entity.Order;
import com.github.pagehelper.PageInfo;

import java.time.LocalDate;

/**
 * 订单业务接口
 */
public interface OrderService {

    Order getById(Long id);

    Order getByOrderNo(String orderNo);

    /** 用户下单 */
    Order createOrder(Long userId, Long carId,
                      LocalDate startDate, LocalDate endDate, String remark);

    /** 管理员确认订单（待审核 → 已确认 → 自动标记车辆为租赁中） */
    void confirmOrder(Long orderId);

    /** 用户/管理员取消订单 */
    void cancelOrder(Long orderId, Long operatorUserId);

    /** 续租（延长还车日期，重新计算费用） */
    void renewOrder(Long orderId, LocalDate newEndDate);

    /** 还车（标记已归还，车辆状态变为可租赁） */
    void returnCar(Long orderId);

    /** 标记已支付（简化版，真实支付对接扩展） */
    void markPaid(Long orderId);

    /** 用户分页查询自己的订单 */
    PageInfo<Order> listByUser(Long userId, Integer orderStatus, int pageNum, int pageSize);

    /** 管理员分页查询所有订单 */
    PageInfo<Order> listPage(String orderNo, Long userId, Long carId,
                             Integer orderStatus, Integer payStatus,
                             int pageNum, int pageSize);

    /** 最新N条订单（管理员控制台用） */
    PageInfo<Order> listRecent(int limit);

    // 统计
    int countByStatus(Integer orderStatus);
    java.math.BigDecimal sumTotalRevenue();
}