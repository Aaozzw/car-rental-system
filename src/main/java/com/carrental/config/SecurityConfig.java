package com.carrental.config;

import com.carrental.service.impl.UserDetailServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.method.configuration.EnableGlobalMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

/**
 * Spring Security 配置
 */
@Configuration
@EnableWebSecurity
@EnableGlobalMethodSecurity(prePostEnabled = true)  // 开启方法级权限注解 @PreAuthorize
public class SecurityConfig extends WebSecurityConfigurerAdapter {

    @Autowired
    private UserDetailServiceImpl userDetailService;

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Override
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(userDetailService)
            .passwordEncoder(passwordEncoder());
    }

    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
            // 权限控制
            .authorizeRequests()
                // 静态资源和公开页面放行
                .antMatchers("/static/**", "/", "/index", "/car/list", "/car/detail/**",
                             "/user/register", "/user/login", "/error").permitAll()
                // 管理员专属路径
                .antMatchers("/admin/**").hasRole("ADMIN")
                // 其余需要登录
                .anyRequest().authenticated()
            .and()

            // 登录配置
            .formLogin()
                .loginPage("/user/login")           // 自定义登录页
                .loginProcessingUrl("/user/doLogin") // 表单提交地址
                .defaultSuccessUrl("/index")         // 登录成功跳转
                .failureUrl("/user/login?error=true")
                .usernameParameter("username")
                .passwordParameter("password")
                .permitAll()
            .and()

            // 退出配置
            .logout()
                .logoutUrl("/user/logout")
                .logoutSuccessUrl("/user/login?logout=true")
                .permitAll()
            .and()

            // 记住我（7天有效）
            .rememberMe()
                .tokenValiditySeconds(7 * 24 * 60 * 60)
                .rememberMeParameter("rememberMe")
            .and()

            // 关闭CSRF（JSP表单中用 <sec:csrfInput/> 处理，或简单起见关闭）
            .csrf().disable();
    }
}