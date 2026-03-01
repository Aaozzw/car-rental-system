package com.carrental.entity;

import lombok.Data;
import java.time.LocalDateTime;

/**
 * 用户实体类（对应 t_user 表）
 */
@Data
public class User {
    /** 用户ID */
    private Long id;
    /** 用户名（登录名） */
    private String username;
    /** 密码（BCrypt加密） */
    private String password;
    /** 真实姓名 */
    private String realName;
    /** 手机号 */
    private String phone;
    /** 邮箱 */
    private String email;
    /** 身份证号 */
    private String idCard;
    /**
     * 角色: 0=普通用户, 1=管理员
     * 使用常量访问: User.ROLE_USER / User.ROLE_ADMIN
     */
    private Integer role;
    /** 账户状态: 0=禁用, 1=正常 */
    private Integer status;
    /** 头像路径 */
    private String avatar;
    /** 创建时间 */
    private LocalDateTime createdAt;
    /** 更新时间 */
    private LocalDateTime updatedAt;

    // 角色常量
    public static final int ROLE_USER  = 0;
    public static final int ROLE_ADMIN = 1;

    // 状态常量
    public static final int STATUS_DISABLED = 0;
    public static final int STATUS_NORMAL   = 1;

    /** 是否管理员 */
    public boolean isAdmin() {
        return ROLE_ADMIN == this.role;
    }
}