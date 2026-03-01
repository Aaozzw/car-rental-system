package com.carrental.mapper;

import com.carrental.entity.Order;
import org.apache.ibatis.annotations.Param;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * 订单 Mapper 接口
 */
public interface OrderMapper {

    Order selectById(Long id);

    Order selectByOrderNo(String orderNo);

    /** 查询用户的订单列表 */
    List<Order> selectByUserId(@Param("userId") Long userId,
                               @Param("orderStatus") Integer orderStatus);

    /** 管理员查询所有订单（含关联用户/车辆信息） */
    List<Order> selectList(@Param("orderNo")     String orderNo,
                           @Param("userId")      Long userId,
                           @Param("carId")       Long carId,
                           @Param("orderStatus") Integer orderStatus,
                           @Param("payStatus")   Integer payStatus);

    int insert(Order order);

    int update(Order order);

    /** 更新订单状态 */
    int updateOrderStatus(@Param("id")          Long id,
                          @Param("orderStatus") Integer orderStatus);

    /** 更新支付状态 */
    int updatePayStatus(@Param("id")        Long id,
                        @Param("payStatus") Integer payStatus);

    /** 统计订单总收入（已支付） */
    BigDecimal sumTotalAmount();

    /** 按月统计订单数量（近12个月，用于报表） */
    List<Map<String, Object>> countByMonth();

    /** 统计各状态订单数 */
    int countByStatus(@Param("orderStatus") Integer orderStatus);
}