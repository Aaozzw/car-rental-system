<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>车辆管理 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="car"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">车辆管理</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/car/add" class="btn btn-primary btn-sm">+ 添加车辆</a>
      </div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>
      <c:if test="${not empty errorMsg}">  <div class="alert alert-danger"  data-auto-close>❌ ${errorMsg}</div></c:if>

      <%-- 筛选 --%>
      <div class="card" style="margin-bottom:20px;">
        <div class="card-body" style="padding:14px 20px;">
          <form method="get" class="filter-bar">
            <input type="text" name="brand" class="form-control" placeholder="品牌" value="${param.brand}" style="width:130px;">
            <input type="text" name="model" class="form-control" placeholder="型号" value="${param.model}" style="width:130px;">
            <select name="status" class="form-control" style="width:120px;">
              <option value="">全部状态</option>
              <option value="1" ${param.status=='1'?'selected':''}>可租赁</option>
              <option value="2" ${param.status=='2'?'selected':''}>已租出</option>
              <option value="0" ${param.status=='0'?'selected':''}>维修中</option>
            </select>
            <button type="submit" class="btn btn-primary btn-sm">搜索</button>
            <a href="${pageContext.request.contextPath}/admin/car/list" class="btn btn-ghost btn-sm">重置</a>
          </form>
        </div>
      </div>

      <%-- 表格 --%>
      <div class="card">
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>ID</th>
                <th>车牌号</th>
                <th>品牌/型号</th>
                <th>年份</th>
                <th>座位</th>
                <th>日租金</th>
                <th>押金</th>
                <th>状态</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty cars}">
                  <c:forEach var="car" items="${cars}">
                    <tr>
                      <td class="mono text-muted">#${car.id}</td>
                      <td class="td-primary mono">${car.carNo}</td>
                      <td>
                        <div style="font-weight:600;">${car.brand}</div>
                        <div style="font-size:.78rem;color:var(--text-muted);">${car.model}</div>
                      </td>
                      <td>${car.year != null ? car.year.concat('年') : '--'}</td>
                      <td>${car.seats}座</td>
                      <td class="mono text-accent">
                        <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/>
                      </td>
                      <td class="mono">
                        <fmt:formatNumber value="${car.deposit}" pattern="¥#,##0"/>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${car.status == 1}"><span class="badge badge-success">可租赁</span></c:when>
                          <c:when test="${car.status == 2}"><span class="badge badge-warning">已租出</span></c:when>
                          <c:otherwise><span class="badge badge-danger">维修中</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <div style="display:flex;gap:6px;flex-wrap:wrap;">
                          <a href="${pageContext.request.contextPath}/admin/car/edit/${car.id}"
                             class="btn btn-ghost btn-sm">编辑</a>
                          <c:if test="${car.status != 2}">
                            <a href="javascript:void(0)"
                               onclick="confirmDelete('${pageContext.request.contextPath}/admin/car/delete/${car.id}','确认删除车辆 ${car.carNo}？')"
                               class="btn btn-danger btn-sm">删除</a>
                          </c:if>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <tr>
                    <td colspan="9" style="text-align:center;padding:40px;color:var(--text-muted);">暂无车辆数据</td>
                  </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>

        <%-- 分页 --%>
        <c:if test="${pageInfo.pages > 1}">
          <div class="pagination" style="padding:16px;">
            <a href="?page=${pageInfo.pageNum-1}&brand=${param.brand}&model=${param.model}&status=${param.status}"
               class="page-link ${pageInfo.hasPreviousPage?'':'disabled'}">‹ 上一页</a>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
              <a href="?page=${i}&brand=${param.brand}&model=${param.model}&status=${param.status}"
                 class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
            </c:forEach>
            <a href="?page=${pageInfo.pageNum+1}&brand=${param.brand}&model=${param.model}&status=${param.status}"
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
