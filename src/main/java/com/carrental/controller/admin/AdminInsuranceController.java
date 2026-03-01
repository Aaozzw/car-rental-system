package com.carrental.controller.admin;

import com.carrental.common.exception.BusinessException;
import com.carrental.entity.Insurance;
import com.carrental.mapper.CarMapper;
import com.carrental.mapper.InsuranceMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.util.List;

/**
 * 管理后台：保险管理
 */
@Controller
@RequestMapping("/admin/insurance")
@PreAuthorize("hasRole('ADMIN')")
public class AdminInsuranceController {

    @Autowired private InsuranceMapper insuranceMapper;
    @Autowired private CarMapper       carMapper;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1")  int     pageNum,
                       @RequestParam(defaultValue = "15") int     pageSize,
                       @RequestParam(required = false)    Integer status,
                       Model mv) {
        PageHelper.startPage(pageNum, pageSize);
        List<Insurance> list = insuranceMapper.selectList(null, status);
        PageInfo<Insurance> pageInfo = new PageInfo<>(list);
        mv.addAttribute("insurances", pageInfo.getList());
        mv.addAttribute("pageInfo",   pageInfo);
        // 即将到期提醒数（30天内）
        mv.addAttribute("expiringInsuranceCount", insuranceMapper.countExpiringSoon(30));
        return "admin/insurance/list";
    }

    @GetMapping("/add")
    public String addPage(Model mv) {
        mv.addAttribute("cars", carMapper.selectList(null, null, null));
        return "admin/insurance/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute Insurance insurance, RedirectAttributes ra) {
        if (insurance.getStatus() == null) insurance.setStatus(1);
        if (insurance.getRemindDays() == null) insurance.setRemindDays(30);
        insuranceMapper.insert(insurance);
        ra.addFlashAttribute("successMsg", "保险信息已录入");
        return "redirect:/admin/insurance/list";
    }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Long id, Model mv) {
        mv.addAttribute("insurance", insuranceMapper.selectById(id));
        mv.addAttribute("cars",      carMapper.selectList(null, null, null));
        return "admin/insurance/form";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute Insurance insurance, RedirectAttributes ra) {
        insuranceMapper.update(insurance);
        ra.addFlashAttribute("successMsg", "保险信息已更新");
        return "redirect:/admin/insurance/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes ra) {
        insuranceMapper.deleteById(id);
        ra.addFlashAttribute("successMsg", "已删除");
        return "redirect:/admin/insurance/list";
    }
}