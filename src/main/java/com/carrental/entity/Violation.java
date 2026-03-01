package com.carrental.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

/**
 * 违章记录实体类（对应 t_violation 表）
 */
@Data
public class Violation {
    private Long id;
    private Long carId;
    private Long orderId;
    private Long userId;
    /** 违章日期 */
    private LocalDate violationDate;
    /** 违章地点 */
    private String location;
    /** 违章内容描述 */
    private String description;
    /** 罚款金额 */
    private BigDecimal fineAmount;
    /** 扣分数 */
    private Integer deductPoints;
    /** 处理状态: 0=未处理, 1=已处理 */
    private Integer payStatus;
    private String remark;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    /** 关联对象（查询时JOIN填充） */
    private Car car;
    private User user;
    private Order order;

    public String getPayStatusText() {
        return payStatus != null && payStatus == 1 ? "已处理" : "未处理";
    }
}