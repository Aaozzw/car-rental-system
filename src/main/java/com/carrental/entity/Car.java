package com.carrental.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 车辆实体类（对应 t_car 表）
 */
@Data
public class Car {
    private Long id;
    /** 车牌号 */
    private String carNo;
    /** 品牌 */
    private String brand;
    /** 型号 */
    private String model;
    /** 颜色 */
    private String color;
    /** 出厂年份 */
    private Integer year;
    /** 里程数（公里） */
    private Integer mileage;
    /** 座位数 */
    private Integer seats;
    /** 燃油类型 */
    private String fuelType;
    /** 变速箱 */
    private String transmission;
    /** 日租金 */
    private BigDecimal dailyPrice;
    /** 押金 */
    private BigDecimal deposit;
    /**
     * 状态: 0=维修中, 1=可租赁, 2=已租出
     */
    private Integer status;
    /** 描述 */
    private String description;
    /** 图片路径 */
    private String imageUrl;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 状态常量
    public static final int STATUS_REPAIR    = 0;  // 维修中
    public static final int STATUS_AVAILABLE = 1;  // 可租赁
    public static final int STATUS_RENTED    = 2;  // 已租出

    /** 获取状态文字描述 */
    public String getStatusText() {
        if (status == null) return "";
        switch (status) {
            case STATUS_REPAIR:    return "维修中";
            case STATUS_AVAILABLE: return "可租赁";
            case STATUS_RENTED:    return "已租出";
            default:               return "未知";
        }
    }
}