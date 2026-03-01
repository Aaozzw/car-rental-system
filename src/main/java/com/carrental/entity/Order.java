package com.carrental.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 订单实体类（对应 t_order 表）
 */
@Data
public class Order {
    private Long id;
    /** 订单编号（业务号，如: CR20240101001） */
    private String orderNo;
    /** 用户ID */
    private Long userId;
    /** 车辆ID */
    private Long carId;
    /** 租赁开始日期 */
    private LocalDate startDate;
    /** 预计归还日期 */
    private LocalDate endDate;
    /** 实际归还日期 */
    private LocalDate actualReturnDate;
    /** 租赁天数 */
    private Integer days;
    /** 下单时的日租金（快照，防止价格变动影响历史订单） */
    private BigDecimal dailyPrice;
    /** 应付金额 */
    private BigDecimal totalAmount;
    /** 押金（快照） */
    private BigDecimal deposit;
    /**
     * 支付状态: 0=未支付, 1=已支付, 2=已退款
     */
    private Integer payStatus;
    /**
     * 订单状态: 0=待审核, 1=已确认, 2=租赁中, 3=已归还, 4=已取消
     */
    private Integer orderStatus;
    /** 备注 */
    private String remark;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 支付状态常量
    public static final int PAY_UNPAID   = 0;
    public static final int PAY_PAID     = 1;
    public static final int PAY_REFUNDED = 2;

    // 订单状态常量
    public static final int STATUS_PENDING   = 0;  // 待审核
    public static final int STATUS_CONFIRMED = 1;  // 已确认
    public static final int STATUS_RENTING   = 2;  // 租赁中
    public static final int STATUS_RETURNED  = 3;  // 已归还
    public static final int STATUS_CANCELLED = 4;  // 已取消

    // 关联对象（查询时JOIN用）
    /** 用户信息（关联查询填充） */
    private User user;
    /** 车辆信息（关联查询填充） */
    private Car car;

    public String getOrderStatusText() {
        if (orderStatus == null) return "";
        switch (orderStatus) {
            case STATUS_PENDING:   return "待审核";
            case STATUS_CONFIRMED: return "已确认";
            case STATUS_RENTING:   return "租赁中";
            case STATUS_RETURNED:  return "已归还";
            case STATUS_CANCELLED: return "已取消";
            default:               return "未知";
        }
    }

    public String getPayStatusText() {
        if (payStatus == null) return "";
        switch (payStatus) {
            case PAY_UNPAID:   return "未支付";
            case PAY_PAID:     return "已支付";
            case PAY_REFUNDED: return "已退款";
            default:           return "未知";
        }
    }
}