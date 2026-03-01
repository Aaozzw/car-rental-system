package com.carrental.mapper;

import com.carrental.entity.Violation;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface ViolationMapper {
    Violation selectById(Long id);
    List<Violation> selectList(@Param("carId")     Long carId,
                               @Param("userId")    Long userId,
                               @Param("payStatus") Integer payStatus);
    int insert(Violation violation);
    int update(Violation violation);
    int updatePayStatus(@Param("id") Long id, @Param("payStatus") Integer payStatus);
}