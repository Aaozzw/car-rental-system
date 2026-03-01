package com.carrental.controller.admin;

import com.carrental.entity.Violation;
import com.carrental.mapper.CarMapper;
import com.carrental.mapper.ViolationMapper;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * 管理后台：违章记录管理
 */
@Controller
@RequestMapping("/admin/violation")
@PreAuthorize("hasRole('ADMIN')")
public class AdminViolationController {

    @Autowired private ViolationMapper violationMapper;
    @Autowired private CarMapper       carMapper;

    @GetMapping("/list")
    public String list(@RequestParam(defaultValue = "1")  int     pageNum,
                       @RequestParam(defaultValue = "15") int     pageSize,
                       @RequestParam(required = false)    Integer payStatus,
                       Model mv) {
        PageHelper.startPage(pageNum, pageSize);
        List<Violation> list = violationMapper.selectList(null, null, payStatus);
        PageInfo<Violation> pageInfo = new PageInfo<>(list);
        mv.addAttribute("violations", pageInfo.getList());
        mv.addAttribute("pageInfo",   pageInfo);
        return "admin/violation/list";
    }

    @GetMapping("/add")
    public String addPage(Model mv) {
        mv.addAttribute("cars", carMapper.selectList(null, null, null));
        return "admin/violation/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute Violation violation, RedirectAttributes ra) {
        if (violation.getPayStatus() == null) violation.setPayStatus(0);
        violationMapper.insert(violation);
        ra.addFlashAttribute("successMsg", "违章记录已录入");
        return "redirect:/admin/violation/list";
    }

    /** 标记为已处理 */
    @GetMapping("/handle/{id}")
    public String handle(@PathVariable Long id, RedirectAttributes ra) {
        violationMapper.updatePayStatus(id, 1);
        ra.addFlashAttribute("successMsg", "违章已标记为已处理");
        return "redirect:/admin/violation/list";
    }
}