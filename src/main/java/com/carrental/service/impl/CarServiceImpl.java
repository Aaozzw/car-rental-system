package com.carrental.service.impl;

import com.carrental.common.exception.BusinessException;
import com.carrental.entity.Car;
import com.carrental.mapper.CarMapper;
import com.carrental.service.CarService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class CarServiceImpl implements CarService {

    @Autowired private CarMapper carMapper;

    @Override
    public Car getById(Long id) {
        Car car = carMapper.selectById(id);
        if (car == null) throw new BusinessException("车辆不存在");
        return car;
    }

    @Override
    public PageInfo<Car> listPage(int pageNum, int pageSize,
                                  String brand, String model, Integer status) {
        PageHelper.startPage(pageNum, pageSize);
        List<Car> list = carMapper.selectList(
                isBlank(brand)  ? null : brand,
                isBlank(model)  ? null : model,
                status);
        return new PageInfo<>(list);
    }

    @Override
    public PageInfo<Car> listAvailablePage(int pageNum, int pageSize,
                                           String brand, String model,
                                           Integer seats, String fuelType) {
        PageHelper.startPage(pageNum, pageSize);
        // 前台只查可租赁（status=1），额外条件通过 brand/model 模糊查
        // seats/fuelType 扩展过滤需在 XML 中添加，此处合并到 brand 搜索
        List<Car> list = carMapper.selectList(
                isBlank(brand) ? null : brand,
                isBlank(model) ? null : model,
                Car.STATUS_AVAILABLE);
        return new PageInfo<>(list);
    }

    @Override
    public List<Car> listFeatured(int limit) {
        PageHelper.startPage(1, limit);
        return carMapper.selectAvailable();
    }

    @Override
    @Transactional
    public void save(Car car) {
        // 车牌号唯一校验
        if (carMapper.selectByCarNo(car.getCarNo()) != null) {
            throw new BusinessException("车牌号 " + car.getCarNo() + " 已存在");
        }
        if (car.getStatus() == null) car.setStatus(Car.STATUS_AVAILABLE);
        carMapper.insert(car);
    }

    @Override
    @Transactional
    public void update(Car car) {
        Car exist = carMapper.selectById(car.getId());
        if (exist == null) throw new BusinessException("车辆不存在");
        carMapper.update(car);
    }

    @Override
    @Transactional
    public void delete(Long id) {
        Car car = carMapper.selectById(id);
        if (car == null) throw new BusinessException("车辆不存在");
        if (car.getStatus() == Car.STATUS_RENTED) {
            throw new BusinessException("车辆租赁中，无法删除");
        }
        carMapper.deleteById(id);
    }

    @Override
    @Transactional
    public void updateStatus(Long carId, Integer status) {
        carMapper.updateStatus(carId, status);
    }

    @Override
    public int countByStatus(Integer status) {
        return carMapper.countByStatus(status);
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}