<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>用户管理 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="user"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">用户管理</div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>
      <c:if test="${not empty errorMsg}">  <div class="alert alert-danger"  data-auto-close>❌ ${errorMsg}</div></c:if>

      <%-- 搜索栏 --%>
      <div class="card" style="margin-bottom:16px;">
        <div class="card-body" style="padding:12px 16px;">
          <form method="get" class="filter-bar">
            <input type="text" name="username" class="form-control"
                   placeholder="用户名搜索" value="${param.username}" style="width:150px;">
            <input type="text" name="realName" class="form-control"
                   placeholder="真实姓名" value="${param.realName}" style="width:150px;">
            <select name="status" class="form-control" style="width:120px;">
              <option value="">全部状态</option>
              <option value="1" ${param.status=='1'?'selected':''}>正常</option>
              <option value="0" ${param.status=='0'?'selected':''}>已禁用</option>
            </select>
            <button type="submit" class="btn btn-primary btn-sm">搜索</button>
            <a href="${pageContext.request.contextPath}/admin/user/list" class="btn btn-ghost btn-sm">重置</a>
          </form>
        </div>
      </div>

      <%-- 用户表格 --%>
      <div class="card">
        <div class="card-header">
          <span class="card-title">普通用户列表</span>
          <span style="font-size:.8rem;color:var(--text-muted);">共 ${pageInfo.total} 位用户</span>
        </div>
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>ID</th>
                <th>用户名</th>
                <th>真实姓名</th>
                <th>手机号</th>
                <th>身份证号</th>
                <th>注册时间</th>
                <th>状态</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty users}">
                  <c:forEach var="user" items="${users}">
                    <tr>
                      <td class="mono text-muted">#${user.id}</td>
                      <td class="td-primary">${user.username}</td>
                      <td>${user.realName}</td>
                      <td class="mono">${user.phone}</td>
                      <td class="mono" style="font-size:.78rem;">
                        <%-- 脱敏显示：只显示前6后4位 --%>
                        ${user.idCard.length() >= 18
                            ? user.idCard.substring(0,6).concat('********').concat(user.idCard.substring(14))
                            : user.idCard}
                      </td>
                      <td style="font-size:.8rem;">
                        <fmt:formatDate value="${user.createdAt}" pattern="yyyy-MM-dd"/>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${user.status == 1}">
                            <span class="badge badge-success">● 正常</span>
                          </c:when>
                          <c:otherwise>
                            <span class="badge badge-danger">● 已禁用</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <div style="display:flex;gap:6px;">
                          <c:choose>
                            <c:when test="${user.status == 1}">
                              <a href="${pageContext.request.contextPath}/admin/user/disable/${user.id}"
                                 onclick="return confirm('确认禁用用户 ${user.username}？')"
                                 class="btn btn-danger btn-sm">禁用</a>
                            </c:when>
                            <c:otherwise>
                              <a href="${pageContext.request.contextPath}/admin/user/enable/${user.id}"
                                 class="btn btn-success btn-sm">启用</a>
                            </c:otherwise>
                          </c:choose>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <tr>
                    <td colspan="8" style="text-align:center;padding:40px;color:var(--text-muted);">
                      暂无用户数据
                    </td>
                  </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>

        <c:if test="${pageInfo.pages > 1}">
          <div class="pagination" style="padding:16px;">
            <a href="?page=${pageInfo.pageNum-1}&username=${param.username}&realName=${param.realName}&status=${param.status}"
               class="page-link ${pageInfo.hasPreviousPage?'':'disabled'}">‹ 上一页</a>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
              <a href="?page=${i}&username=${param.username}&realName=${param.realName}&status=${param.status}"
                 class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
            </c:forEach>
            <a href="?page=${pageInfo.pageNum+1}&username=${param.username}&realName=${param.realName}&status=${param.status}"
               class="page-link ${pageInfo.hasNextPage?'':'disabled'}">下一页 ›</a>
          </div>
        </c:if>
      </div>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
