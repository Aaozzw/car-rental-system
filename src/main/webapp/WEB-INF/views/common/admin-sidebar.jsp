<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%-- 管理后台 - 侧边栏（所有管理页面 include 此文件）--%>

<aside class="sidebar" id="adminSidebar">
  <!-- Logo -->
  <div class="sidebar-logo">
    <div class="logo-icon">🚗</div>
    <div class="logo-text">车享<span>租车</span><br><small style="font-size:.65rem;font-weight:400;color:var(--text-muted);">管理后台</small></div>
  </div>

  <!-- Navigation -->
  <nav class="sidebar-nav">
    <div class="nav-section-title">概览</div>
    <a href="${pageContext.request.contextPath}/admin/dashboard"
       class="nav-item <c:if test='${currentMenu == "dashboard"}'>active</c:if>">
      <span class="nav-icon">📊</span> 控制台
    </a>

    <div class="nav-section-title">业务管理</div>
    <a href="${pageContext.request.contextPath}/admin/order/list"
       class="nav-item <c:if test='${currentMenu == "order"}'>active</c:if>">
      <span class="nav-icon">📋</span> 订单管理
      <c:if test="${pendingOrderCount > 0}">
        <span class="nav-badge">${pendingOrderCount}</span>
      </c:if>
    </a>
    <a href="${pageContext.request.contextPath}/admin/car/list"
       class="nav-item <c:if test='${currentMenu == "car"}'>active</c:if>">
      <span class="nav-icon">🚗</span> 车辆管理
    </a>
    <a href="${pageContext.request.contextPath}/admin/user/list"
       class="nav-item <c:if test='${currentMenu == "user"}'>active</c:if>">
      <span class="nav-icon">👥</span> 用户管理
    </a>

    <div class="nav-section-title">记录管理</div>
    <a href="${pageContext.request.contextPath}/admin/violation/list"
       class="nav-item <c:if test='${currentMenu == "violation"}'>active</c:if>">
      <span class="nav-icon">⚠️</span> 违章记录
    </a>
    <a href="${pageContext.request.contextPath}/admin/insurance/list"
       class="nav-item <c:if test='${currentMenu == "insurance"}'>active</c:if>">
      <span class="nav-icon">🛡️</span> 保险管理
      <c:if test="${expiringInsuranceCount > 0}">
        <span class="nav-badge" style="background:var(--warning)">${expiringInsuranceCount}</span>
      </c:if>
    </a>

    <div class="nav-section-title">数据</div>
    <a href="${pageContext.request.contextPath}/admin/stats"
       class="nav-item <c:if test='${currentMenu == "stats"}'>active</c:if>">
      <span class="nav-icon">📈</span> 数据统计
    </a>

    <div class="nav-section-title">系统</div>
    <a href="${pageContext.request.contextPath}/" class="nav-item">
      <span class="nav-icon">🌐</span> 前台首页
    </a>
    <a href="${pageContext.request.contextPath}/user/logout" class="nav-item">
      <span class="nav-icon">🚪</span> 退出登录
    </a>
  </nav>

  <!-- User Info -->
  <div class="sidebar-footer">
    <div class="user-pill">
      <div class="user-avatar">
        <sec:authentication property="name" var="loginName"/>
        ${loginName.substring(0,1).toUpperCase()}
      </div>
      <div class="user-info">
        <div class="user-name">${loginName}</div>
        <div class="user-role">系统管理员</div>
      </div>
    </div>
  </div>
</aside>
