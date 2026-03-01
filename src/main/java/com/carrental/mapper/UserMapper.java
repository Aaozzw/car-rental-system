package com.carrental.mapper;

import com.carrental.entity.User;
import org.apache.ibatis.annotations.Param;
import java.util.List;

/**
 * 用户 Mapper 接口
 */
public interface UserMapper {

    /** 根据ID查询 */
    User selectById(Long id);

    /** 根据用户名查询（登录用） */
    User selectByUsername(String username);

    /** 根据身份证号查询 */
    User selectByIdCard(String idCard);

    /** 分页查询用户列表（管理员用） */
    List<User> selectList(@Param("username")  String username,
                          @Param("realName")  String realName,
                          @Param("role")      Integer role,
                          @Param("status")    Integer status);

    /** 新增用户 */
    int insert(User user);

    /** 更新用户信息 */
    int update(User user);

    /** 更新账户状态 */
    int updateStatus(@Param("id") Long id, @Param("status") Integer status);

    /** 修改密码 */
    int updatePassword(@Param("id") Long id, @Param("password") String password);

    /** 统计用户总数 */
    int countTotal();
}