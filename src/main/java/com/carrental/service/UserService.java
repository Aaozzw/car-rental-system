package com.carrental.service;

import com.carrental.entity.User;
import com.github.pagehelper.PageInfo;

/**
 * 用户业务接口
 */
public interface UserService {

    /** 用户注册（含校验：用户名唯一、身份证唯一） */
    void register(User user);

    /** 根据ID查询 */
    User getById(Long id);

    /** 根据用户名查询 */
    User getByUsername(String username);

    /** 分页查询用户列表（管理员） */
    PageInfo<User> listPage(int pageNum, int pageSize,
                            String username, String realName,
                            Integer role, Integer status);

    /** 更新个人信息 */
    void updateProfile(User user);

    /** 修改密码（校验旧密码） */
    void changePassword(Long userId, String oldPwd, String newPwd);

    /** 管理员：启用/禁用账户 */
    void updateStatus(Long userId, Integer status);

    /** 统计用户总数 */
    int countTotal();
}