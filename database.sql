-- ============================================================
-- 汽车租赁管理系统 - 数据库设计
-- 数据库: MySQL 8.x
-- 字符集: utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS car_rental DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE car_rental;

-- ============================================================
-- 1. 用户表 (t_user)
-- ============================================================
CREATE TABLE t_user (
    id          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    username    VARCHAR(50)  NOT NULL COMMENT '用户名（登录名）',
    password    VARCHAR(100) NOT NULL COMMENT '密码（BCrypt加密）',
    real_name   VARCHAR(50)  NOT NULL COMMENT '真实姓名',
    phone       VARCHAR(20)  NOT NULL COMMENT '手机号',
    email       VARCHAR(100)          COMMENT '邮箱',
    id_card     VARCHAR(18)  NOT NULL COMMENT '身份证号',
    role        TINYINT      NOT NULL DEFAULT 0 COMMENT '角色: 0=普通用户, 1=管理员',
    status      TINYINT      NOT NULL DEFAULT 1 COMMENT '账户状态: 0=禁用, 1=正常',
    avatar      VARCHAR(255)          COMMENT '头像路径',
    created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_username (username),
    UNIQUE KEY uk_id_card (id_card),
    KEY idx_phone (phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ============================================================
-- 2. 车辆信息表 (t_car)
-- ============================================================
CREATE TABLE t_car (
    id            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '车辆ID',
    car_no        VARCHAR(20)  NOT NULL COMMENT '车牌号',
    brand         VARCHAR(50)  NOT NULL COMMENT '品牌（如：丰田）',
    model         VARCHAR(50)  NOT NULL COMMENT '型号（如：凯美瑞）',
    color         VARCHAR(20)           COMMENT '颜色',
    year          YEAR                  COMMENT '出厂年份',
    mileage       INT          NOT NULL DEFAULT 0 COMMENT '里程数（公里）',
    seats         TINYINT      NOT NULL DEFAULT 5 COMMENT '座位数',
    fuel_type     VARCHAR(20)           COMMENT '燃油类型（汽油/柴油/新能源）',
    transmission  VARCHAR(10)           COMMENT '变速箱（自动/手动）',
    daily_price   DECIMAL(10,2) NOT NULL COMMENT '日租金（元）',
    deposit       DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '押金（元）',
    status        TINYINT      NOT NULL DEFAULT 1 COMMENT '状态: 0=维修中, 1=可租赁, 2=已租出',
    description   TEXT                  COMMENT '车辆描述',
    image_url     VARCHAR(255)          COMMENT '车辆图片',
    created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_car_no (car_no),
    KEY idx_status (status),
    KEY idx_daily_price (daily_price)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='车辆信息表';

-- ============================================================
-- 3. 订单表 (t_order)
-- ============================================================
CREATE TABLE t_order (
    id            BIGINT        NOT NULL AUTO_INCREMENT COMMENT '订单ID',
    order_no      VARCHAR(30)   NOT NULL COMMENT '订单编号（唯一，业务用）',
    user_id       BIGINT        NOT NULL COMMENT '用户ID',
    car_id        BIGINT        NOT NULL COMMENT '车辆ID',
    start_date    DATE          NOT NULL COMMENT '租赁开始日期',
    end_date      DATE          NOT NULL COMMENT '预计归还日期',
    actual_return_date DATE             COMMENT '实际归还日期',
    days          INT           NOT NULL COMMENT '租赁天数',
    daily_price   DECIMAL(10,2) NOT NULL COMMENT '下单时的日租金（快照）',
    total_amount  DECIMAL(10,2) NOT NULL COMMENT '应付金额',
    deposit       DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '押金（快照）',
    pay_status    TINYINT       NOT NULL DEFAULT 0 COMMENT '支付状态: 0=未支付, 1=已支付, 2=已退款',
    order_status  TINYINT       NOT NULL DEFAULT 0 COMMENT '订单状态: 0=待审核, 1=已确认, 2=租赁中, 3=已归还, 4=已取消',
    remark        VARCHAR(500)           COMMENT '备注',
    created_at    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user_id (user_id),
    KEY idx_car_id (car_id),
    KEY idx_order_status (order_status),
    CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES t_user (id),
    CONSTRAINT fk_order_car  FOREIGN KEY (car_id)  REFERENCES t_car (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ============================================================
-- 4. 保险信息表 (t_insurance)
-- ============================================================
CREATE TABLE t_insurance (
    id             BIGINT        NOT NULL AUTO_INCREMENT COMMENT '保险ID',
    car_id         BIGINT        NOT NULL COMMENT '车辆ID',
    insurance_type VARCHAR(50)   NOT NULL COMMENT '保险类型（交强险/商业险/第三者险等）',
    company        VARCHAR(100)  NOT NULL COMMENT '保险公司',
    policy_no      VARCHAR(50)   NOT NULL COMMENT '保单号',
    amount         DECIMAL(12,2) NOT NULL COMMENT '保险金额（元）',
    start_date     DATE          NOT NULL COMMENT '生效日期',
    end_date       DATE          NOT NULL COMMENT '到期日期',
    status         TINYINT       NOT NULL DEFAULT 1 COMMENT '状态: 0=已过期, 1=有效',
    remind_days    INT           NOT NULL DEFAULT 30 COMMENT '提前提醒天数',
    remark         VARCHAR(500)            COMMENT '备注',
    created_at     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_car_id (car_id),
    KEY idx_end_date (end_date),
    CONSTRAINT fk_insurance_car FOREIGN KEY (car_id) REFERENCES t_car (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='保险信息表';

-- ============================================================
-- 5. 违章记录表 (t_violation)
-- ============================================================
CREATE TABLE t_violation (
    id              BIGINT        NOT NULL AUTO_INCREMENT COMMENT '违章ID',
    car_id          BIGINT        NOT NULL COMMENT '车辆ID',
    order_id        BIGINT                 COMMENT '关联订单ID（可选）',
    user_id         BIGINT                 COMMENT '责任用户ID（可选）',
    violation_date  DATE          NOT NULL COMMENT '违章日期',
    location        VARCHAR(200)  NOT NULL COMMENT '违章地点',
    description     VARCHAR(500)  NOT NULL COMMENT '违章内容',
    fine_amount     DECIMAL(10,2) NOT NULL DEFAULT 0 COMMENT '罚款金额（元）',
    deduct_points   INT           NOT NULL DEFAULT 0 COMMENT '扣分数',
    pay_status      TINYINT       NOT NULL DEFAULT 0 COMMENT '处理状态: 0=未处理, 1=已处理',
    remark          VARCHAR(500)            COMMENT '备注',
    created_at      DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at      DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_car_id (car_id),
    KEY idx_order_id (order_id),
    KEY idx_user_id (user_id),
    CONSTRAINT fk_violation_car   FOREIGN KEY (car_id)   REFERENCES t_car (id),
    CONSTRAINT fk_violation_order FOREIGN KEY (order_id) REFERENCES t_order (id),
    CONSTRAINT fk_violation_user  FOREIGN KEY (user_id)  REFERENCES t_user (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='违章记录表';

-- ============================================================
-- 初始化数据
-- ============================================================

-- 初始管理员账号（密码: admin123，BCrypt加密后替换）
INSERT INTO t_user (username, password, real_name, phone, email, id_card, role, status)
VALUES ('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBpwTL31qlzLKy', '系统管理员', '13800000000', 'admin@carrental.com', '110101199001011234', 1, 1);

-- 测试用户（密码: user123）
INSERT INTO t_user (username, password, real_name, phone, email, id_card, role, status)
VALUES ('testuser', '$2a$10$6oBd/tTi1sH28CIX7MFCsu6l2ub9A.qrT4LLsX/L2j5s7LKBMR7Wm', '张三', '13912345678', 'zhangsan@test.com', '310101199506151234', 0, 1);

-- 测试车辆数据
INSERT INTO t_car (car_no, brand, model, color, year, mileage, seats, fuel_type, transmission, daily_price, deposit, status, description)
VALUES
('京A12345', '丰田', '凯美瑞', '白色', 2022, 15000, 5, '汽油', '自动', 350.00, 2000.00, 1, '舒适型轿车，适合商务出行'),
('京B67890', '宝马', '3系',   '黑色', 2023, 8000,  5, '汽油', '自动', 600.00, 5000.00, 1, '豪华运动型轿车'),
('京C11111', '大众', '帕萨特', '银色', 2021, 30000, 5, '汽油', '自动', 280.00, 1500.00, 2, '经济实用型轿车'),
('京D22222', '特斯拉', 'Model 3', '白色', 2023, 5000, 5, '纯电动', '自动', 450.00, 3000.00, 1, '新能源纯电轿车，续航500km');