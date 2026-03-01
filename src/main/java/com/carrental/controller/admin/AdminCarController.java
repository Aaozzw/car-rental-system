package com.carrental.controller.admin;

import com.carrental.common.exception.BusinessException;
import com.carrental.entity.Car;
import com.carrental.service.CarService;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * 管理后台：车辆管理（增删改查）
 */
@Controller
@RequestMapping("/admin/car")
@PreAuthorize("hasRole('ADMIN')")
public class AdminCarController {

    @Autowired private CarService carService;

    /** 列表页 */
    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1")  int     pageNum,
                       @RequestParam(defaultValue = "15") int     pageSize,
                       @RequestParam(required = false)    String  brand,
                       @RequestParam(required = false)    String  model,
                       @RequestParam(required = false)    Integer status,
                       Model mv) {
        PageInfo<Car> pageInfo = carService.listPage(pageNum, pageSize, brand, model, status);
        mv.addAttribute("cars",     pageInfo.getList());
        mv.addAttribute("pageInfo", pageInfo);
        return "admin/car/list";
    }

    /** 添加车辆页（GET） */
    @GetMapping("/add")
    public String addPage() {
        return "admin/car/form";
    }

    /** 保存新车辆（POST） */
    @PostMapping("/save")
    public String save(@ModelAttribute Car car, RedirectAttributes ra) {
        try {
            carService.save(car);
            ra.addFlashAttribute("successMsg", "车辆添加成功：" + car.getCarNo());
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
            return "redirect:/admin/car/add";
        }
        return "redirect:/admin/car/list";
    }

    /** 编辑车辆页（GET） */
    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Long id, Model mv) {
        Car car = carService.getById(id);
        mv.addAttribute("car", car);
        return "admin/car/form";
    }

    /** 更新车辆（POST） */
    @PostMapping("/update")
    public String update(@ModelAttribute Car car, RedirectAttributes ra) {
        try {
            carService.update(car);
            ra.addFlashAttribute("successMsg", "车辆信息已更新");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/car/list";
    }

    /** 删除车辆 */
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes ra) {
        try {
            carService.delete(id);
            ra.addFlashAttribute("successMsg", "车辆已删除");
        } catch (BusinessException e) {
            ra.addFlashAttribute("errorMsg", e.getMessage());
        }
        return "redirect:/admin/car/list";
    }
}