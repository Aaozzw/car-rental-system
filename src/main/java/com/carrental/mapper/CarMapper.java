package com.carrental.mapper;

import com.carrental.entity.Car;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 车辆 Mapper 接口
 */
public interface CarMapper {

    Car selectById(Long id);

    Car selectByCarNo(String carNo);

    /** 分页查询车辆列表（支持前台和后台） */
    List<Car> selectList(@Param("brand")  String brand,
                         @Param("model")  String model,
                         @Param("status") Integer status);

    /** 查询可租赁车辆（前台展示） */
    List<Car> selectAvailable();

    int insert(Car car);

    int update(Car car);

    /** 仅更新状态 */
    int updateStatus(@Param("id") Long id, @Param("status") Integer status);

    int deleteById(Long id);

    /** 统计各状态车辆数量（用于数据统计） */
    int countByStatus(@Param("status") Integer status);
}