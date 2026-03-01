package com.carrental.service;

import com.carrental.entity.Car;
import com.github.pagehelper.PageInfo;

import java.util.List;

/**
 * 车辆业务接口
 */
public interface CarService {

    Car getById(Long id);

    /** 分页查询（后台管理用，可按状态/品牌/型号过滤） */
    PageInfo<Car> listPage(int pageNum, int pageSize,
                           String brand, String model, Integer status);

    /** 查询可租赁车辆（前台展示，分页） */
    PageInfo<Car> listAvailablePage(int pageNum, int pageSize,
                                    String brand, String model,
                                    Integer seats, String fuelType);

    /** 查询推荐车辆（首页用，取前N辆） */
    List<Car> listFeatured(int limit);

    void save(Car car);

    void update(Car car);

    void delete(Long id);

    /** 更新车辆状态 */
    void updateStatus(Long carId, Integer status);

    // 统计
    int countByStatus(Integer status);
}