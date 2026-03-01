package com.carrental.service.impl;

import com.carrental.common.exception.BusinessException;
import com.carrental.entity.User;
import com.carrental.mapper.UserMapper;
import com.carrental.service.UserService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired private UserMapper      userMapper;
    @Autowired private PasswordEncoder passwordEncoder;

    @Override
    @Transactional
    public void register(User user) {
        // 1. 用户名唯一校验
        if (userMapper.selectByUsername(user.getUsername()) != null) {
            throw new BusinessException("用户名已存在，请换一个");
        }
        // 2. 身份证唯一校验
        if (userMapper.selectByIdCard(user.getIdCard()) != null) {
            throw new BusinessException("该身份证已被注册");
        }
        // 3. 密码加密
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        // 4. 默认为普通用户、正常状态
        user.setRole(User.ROLE_USER);
        user.setStatus(User.STATUS_NORMAL);
        userMapper.insert(user);
    }

    @Override
    public User getById(Long id) {
        return userMapper.selectById(id);
    }

    @Override
    public User getByUsername(String username) {
        return userMapper.selectByUsername(username);
    }

    @Override
    public PageInfo<User> listPage(int pageNum, int pageSize,
                                   String username, String realName,
                                   Integer role, Integer status) {
        PageHelper.startPage(pageNum, pageSize);
        List<User> list = userMapper.selectList(username, realName, role, status);
        return new PageInfo<>(list);
    }

    @Override
    @Transactional
    public void updateProfile(User user) {
        // 只允许更新部分字段（realName / phone / email / avatar）
        User exist = userMapper.selectById(user.getId());
        if (exist == null) throw new BusinessException("用户不存在");
        userMapper.update(user);
    }

    @Override
    @Transactional
    public void changePassword(Long userId, String oldPwd, String newPwd) {
        User user = userMapper.selectById(userId);
        if (user == null) throw new BusinessException("用户不存在");
        if (!passwordEncoder.matches(oldPwd, user.getPassword())) {
            throw new BusinessException("原密码错误");
        }
        if (newPwd.length() < 6) {
            throw new BusinessException("新密码至少6位");
        }
        userMapper.updatePassword(userId, passwordEncoder.encode(newPwd));
    }

    @Override
    @Transactional
    public void updateStatus(Long userId, Integer status) {
        User user = userMapper.selectById(userId);
        if (user == null) throw new BusinessException("用户不存在");
        if (user.isAdmin()) throw new BusinessException("不能修改管理员状态");
        userMapper.updateStatus(userId, status);
    }

    @Override
    public int countTotal() {
        return userMapper.countTotal();
    }
}