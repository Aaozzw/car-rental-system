<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>登录 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="auth-page">
  <div class="auth-bg-deco"></div>
  <div class="auth-bg-deco-2"></div>

  <div class="auth-card">
    <div class="auth-logo">
      <div class="icon-wrap">🚗</div>
      <h1>欢迎回来</h1>
      <p>登录车享租车管理系统</p>
    </div>

    <%-- 错误/成功提示 --%>
    <c:if test="${param.error != null}">
      <div class="alert alert-danger" data-auto-close>
        ❌ 用户名或密码错误，请重试
      </div>
    </c:if>
    <c:if test="${param.logout != null}">
      <div class="alert alert-success" data-auto-close>
        ✅ 已安全退出
      </div>
    </c:if>
    <c:if test="${param.registered != null}">
      <div class="alert alert-success" data-auto-close>
        ✅ 注册成功，请登录
      </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/user/doLogin" method="post">
      <div class="form-group">
        <label class="form-label">用户名</label>
        <input type="text" name="username" class="form-control"
               placeholder="请输入用户名" required autofocus
               value="${param.username}">
      </div>

      <div class="form-group">
        <label class="form-label">密码</label>
        <input type="password" name="password" class="form-control"
               placeholder="请输入密码" required>
      </div>

      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;font-size:.82rem;">
        <label style="display:flex;align-items:center;gap:6px;cursor:pointer;color:var(--text-secondary);">
          <input type="checkbox" name="rememberMe" style="accent-color:var(--accent);">
          记住我（7天）
        </label>
        <a href="#" style="color:var(--text-muted);">忘记密码？</a>
      </div>

      <button type="submit" class="btn btn-primary btn-block btn-lg">
        登录
      </button>
    </form>

    <div class="auth-divider"></div>
    <div class="auth-footer">
      还没有账号？
      <a href="${pageContext.request.contextPath}/user/register">立即注册</a>
      &nbsp;·&nbsp;
      <a href="${pageContext.request.contextPath}/">返回首页</a>
    </div>
  </div>
</div>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
