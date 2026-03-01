<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%-- 前台公共头部导航 --%>

<header class="pub-header">
  <a href="${pageContext.request.contextPath}/" class="pub-logo">
    <span class="icon">🚗</span>
    车享<span>租车</span>
  </a>

  <nav class="pub-nav">
    <a href="${pageContext.request.contextPath}/"
       class="${currentMenu == 'home' ? 'active' : ''}">首页</a>
    <a href="${pageContext.request.contextPath}/car/list"
       class="${currentMenu == 'cars' ? 'active' : ''}">全部车辆</a>
    <sec:authorize access="isAuthenticated()">
      <a href="${pageContext.request.contextPath}/order/my"
         class="${currentMenu == 'orders' ? 'active' : ''}">我的订单</a>
    </sec:authorize>
  </nav>

  <div class="pub-header-right">
    <sec:authorize access="isAuthenticated()">
      <sec:authentication property="name" var="loginName"/>
      <a href="${pageContext.request.contextPath}/user/profile"
         class="btn btn-ghost btn-sm">👤 ${loginName}</a>
      <sec:authorize access="hasRole('ADMIN')">
        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="btn btn-secondary btn-sm">⚙️ 后台</a>
      </sec:authorize>
      <a href="${pageContext.request.contextPath}/user/logout"
         class="btn btn-ghost btn-sm">退出</a>
    </sec:authorize>
    <sec:authorize access="isAnonymous()">
      <a href="${pageContext.request.contextPath}/user/login"
         class="btn btn-ghost btn-sm">登录</a>
      <a href="${pageContext.request.contextPath}/user/register"
         class="btn btn-primary btn-sm">注册</a>
    </sec:authorize>
  </div>
</header>
