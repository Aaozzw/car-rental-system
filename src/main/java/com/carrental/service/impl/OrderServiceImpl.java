package com.carrental.service.impl;

import com.carrental.common.exception.BusinessException;
import com.carrental.common.utils.OrderNoUtils;
import com.carrental.entity.Car;
import com.carrental.entity.Order;
import com.carrental.entity.User;
import com.carrental.mapper.CarMapper;
import com.carrental.mapper.OrderMapper;
import com.carrental.mapper.UserMapper;
import com.carrental.service.OrderService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Service
public class OrderServiceImpl implements OrderService {

    @Autowired private OrderMapper orderMapper;
    @Autowired private CarMapper   carMapper;
    @Autowired private UserMapper  userMapper;

    // ── 查询 ──────────────────────────────────────────────
    @Override
    public Order getById(Long id) {
        Order order = orderMapper.selectById(id);
        if (order == null) throw new BusinessException("订单不存在");
        return order;
    }

    @Override
    public Order getByOrderNo(String orderNo) {
        return orderMapper.selectByOrderNo(orderNo);
    }

    // ── 下单 ──────────────────────────────────────────────
    @Override
    @Transactional
    public Order createOrder(Long userId, Long carId,
                             LocalDate startDate, LocalDate endDate, String remark) {
        // 1. 参数校验
        if (startDate == null || endDate == null) {
            throw new BusinessException("请选择租赁日期");
        }
        if (!endDate.isAfter(startDate)) {
            throw new BusinessException("归还日期必须晚于开始日期");
        }
        if (startDate.isBefore(LocalDate.now())) {
            throw new BusinessException("开始日期不能早于今天");
        }

        // 2. 校验车辆
        Car car = carMapper.selectById(carId);
        if (car == null) throw new BusinessException("车辆不存在");
        if (car.getStatus() != Car.STATUS_AVAILABLE) {
            throw new BusinessException("车辆当前不可租赁（状态：" + car.getStatusText() + "）");
        }

        // 3. 校验用户
        User user = userMapper.selectById(userId);
        if (user == null) throw new BusinessException("用户不存在");
        if (user.getStatus() == User.STATUS_DISABLED) {
            throw new BusinessException("账户已被禁用，无法下单");
        }

        // 4. 计算费用
        long days = ChronoUnit.DAYS.between(startDate, endDate);
        BigDecimal totalAmount = car.getDailyPrice().multiply(BigDecimal.valueOf(days));

        // 5. 构建订单
        Order order = new Order();
        order.setOrderNo(OrderNoUtils.generate());
        order.setUserId(userId);
        order.setCarId(carId);
        order.setStartDate(startDate);
        order.setEndDate(endDate);
        order.setDays((int) days);
        order.setDailyPrice(car.getDailyPrice());   // 快照当前价格
        order.setTotalAmount(totalAmount);
        order.setDeposit(car.getDeposit());         // 快照押金
        order.setPayStatus(Order.PAY_UNPAID);
        order.setOrderStatus(Order.STATUS_PENDING); // 待审核
        order.setRemark(remark);

        orderMapper.insert(order);
        return order;
    }

    // ── 审核确认 ──────────────────────────────────────────
    @Override
    @Transactional
    public void confirmOrder(Long orderId) {
        Order order = getById(orderId);
        if (order.getOrderStatus() != Order.STATUS_PENDING) {
            throw new BusinessException("只有待审核的订单才能确认");
        }
        // 订单 → 已确认 → 租赁中（直接流转到租赁中，简化流程）
        orderMapper.updateOrderStatus(orderId, Order.STATUS_RENTING);
        // 标记支付（演示系统默认直接标记已支付，生产环境对接支付网关）
        orderMapper.updatePayStatus(orderId, Order.PAY_PAID);
        // 车辆状态改为已租出
        carMapper.updateStatus(order.getCarId(), Car.STATUS_RENTED);
    }

    // ── 取消订单 ──────────────────────────────────────────
    @Override
    @Transactional
    public void cancelOrder(Long orderId, Long operatorUserId) {
        Order order = getById(orderId);
        // 只有待审核的订单可以取消
        if (order.getOrderStatus() != Order.STATUS_PENDING
                && order.getOrderStatus() != Order.STATUS_CONFIRMED) {
            throw new BusinessException("当前订单状态不可取消");
        }
        // 权限校验：普通用户只能取消自己的订单
        User operator = userMapper.selectById(operatorUserId);
        if (!operator.isAdmin() && !order.getUserId().equals(operatorUserId)) {
            throw new BusinessException("无权操作他人订单");
        }
        orderMapper.updateOrderStatus(orderId, Order.STATUS_CANCELLED);
        // 如果已支付，退款（简化：直接改状态）
        if (order.getPayStatus() == Order.PAY_PAID) {
            orderMapper.updatePayStatus(orderId, Order.PAY_REFUNDED);
        }
    }

    // ── 续租 ──────────────────────────────────────────────
    @Override
    @Transactional
    public void renewOrder(Long orderId, LocalDate newEndDate) {
        Order order = getById(orderId);
        if (order.getOrderStatus() != Order.STATUS_RENTING) {
            throw new BusinessException("只有租赁中的订单才能续租");
        }
        if (!newEndDate.isAfter(order.getEndDate())) {
            throw new BusinessException("续租日期必须晚于当前结束日期");
        }
        long totalDays = ChronoUnit.DAYS.between(order.getStartDate(), newEndDate);
        BigDecimal newTotal = order.getDailyPrice().multiply(BigDecimal.valueOf(totalDays));

        Order update = new Order();
        update.setId(orderId);
        update.setEndDate(newEndDate);
        update.setDays((int) totalDays);
        update.setTotalAmount(newTotal);
        orderMapper.update(update);
    }

    // ── 还车 ──────────────────────────────────────────────
    @Override
    @Transactional
    public void returnCar(Long orderId) {
        Order order = getById(orderId);
        if (order.getOrderStatus() != Order.STATUS_RENTING) {
            throw new BusinessException("只有租赁中的订单才能还车");
        }
        Order update = new Order();
        update.setId(orderId);
        update.setActualReturnDate(LocalDate.now());
        update.setOrderStatus(Order.STATUS_RETURNED);
        orderMapper.update(update);
        // 车辆状态恢复为可租赁
        carMapper.updateStatus(order.getCarId(), Car.STATUS_AVAILABLE);
    }

    // ── 支付 ──────────────────────────────────────────────
    @Override
    @Transactional
    public void markPaid(Long orderId) {
        Order order = getById(orderId);
        if (order.getPayStatus() == Order.PAY_PAID) {
            throw new BusinessException("订单已支付");
        }
        orderMapper.updatePayStatus(orderId, Order.PAY_PAID);
    }

    // ── 分页查询 ──────────────────────────────────────────
    @Override
    public PageInfo<Order> listByUser(Long userId, Integer orderStatus,
                                      int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Order> list = orderMapper.selectByUserId(userId, orderStatus);
        return new PageInfo<>(list);
    }

    @Override
    public PageInfo<Order> listPage(String orderNo, Long userId, Long carId,
                                    Integer orderStatus, Integer payStatus,
                                    int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Order> list = orderMapper.selectList(
                isBlank(orderNo) ? null : orderNo,
                userId, carId, orderStatus, payStatus);
        return new PageInfo<>(list);
    }

    @Override
    public PageInfo<Order> listRecent(int limit) {
        PageHelper.startPage(1, limit);
        List<Order> list = orderMapper.selectList(null, null, null, null, null);
        return new PageInfo<>(list);
    }

    // ── 统计 ──────────────────────────────────────────────
    @Override
    public int countByStatus(Integer orderStatus) {
        return orderMapper.countByStatus(orderStatus);
    }

    @Override
    public BigDecimal sumTotalRevenue() {
        BigDecimal rev = orderMapper.sumTotalAmount();
        return rev != null ? rev : BigDecimal.ZERO;
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}