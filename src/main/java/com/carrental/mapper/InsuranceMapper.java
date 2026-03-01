package com.carrental.mapper;

import com.carrental.entity.Insurance;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface InsuranceMapper {
    Insurance selectById(Long id);
    List<Insurance> selectByCar(@Param("carId") Long carId);
    List<Insurance> selectList(@Param("carId") Long carId, @Param("status") Integer status);
    /** 查询即将到期的保险（用于提醒） */
    List<Insurance> selectExpiringSoon(@Param("days") int days);
    int insert(Insurance insurance);
    int update(Insurance insurance);
    int deleteById(Long id);
    int countExpiringSoon(@Param("days") int days);
}