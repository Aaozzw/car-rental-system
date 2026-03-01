package com.carrental;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;

/**
 * 汽车租赁管理系统 - 启动类
 * 继承 SpringBootServletInitializer 支持 war 包部署到外部Tomcat
 */
@SpringBootApplication
@MapperScan("com.carrental.mapper")
public class CarRentalApplication extends SpringBootServletInitializer {

    public static void main(String[] args) {
        SpringApplication.run(CarRentalApplication.class, args);
    }

    @Override
    protected SpringApplicationBuilder configure(SpringApplicationBuilder builder) {
        return builder.sources(CarRentalApplication.class);
    }
}