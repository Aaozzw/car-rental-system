package com.carrental.entity;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;

/**
 * 保险信息实体类（对应 t_insurance 表）
 */
@Data
public class Insurance {
    private Long id;
    private Long carId;
    /** 保险类型 */
    private String insuranceType;
    /** 保险公司 */
    private String company;
    /** 保单号 */
    private String policyNo;
    /** 保险金额 */
    private BigDecimal amount;
    /** 生效日期 */
    private LocalDate startDate;
    /** 到期日期 */
    private LocalDate endDate;
    /** 状态: 0=已过期, 1=有效 */
    private Integer status;
    /** 提前提醒天数 */
    private Integer remindDays;
    private String remark;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    /** 关联车辆（查询时JOIN填充） */
    private Car car;

    /** 距到期天数（正数=未到期，负数=已过期） */
    public long getDaysToExpire() {
        return ChronoUnit.DAYS.between(LocalDate.now(), endDate);
    }

    /** 是否即将到期（在提醒天数内） */
    public boolean isExpiringSoon() {
        long days = getDaysToExpire();
        return days >= 0 && days <= (remindDays != null ? remindDays : 30);
    }
}