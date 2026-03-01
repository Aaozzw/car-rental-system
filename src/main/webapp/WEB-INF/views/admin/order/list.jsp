<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>订单管理 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="order"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">订单管理</div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>

      <%-- 状态快速筛选 Tab --%>
      <div style="display:flex;gap:6px;margin-bottom:16px;flex-wrap:wrap;">
        <a href="?orderStatus=" class="btn btn-sm ${empty param.orderStatus ? 'btn-primary' : 'btn-ghost'}">全部</a>
        <a href="?orderStatus=0" class="btn btn-sm ${param.orderStatus=='0' ? 'btn-primary' : 'btn-ghost'}">待审核</a>
        <a href="?orderStatus=1" class="btn btn-sm ${param.orderStatus=='1' ? 'btn-primary' : 'btn-ghost'}">已确认</a>
        <a href="?orderStatus=2" class="btn btn-sm ${param.orderStatus=='2' ? 'btn-primary' : 'btn-ghost'}">租赁中</a>
        <a href="?orderStatus=3" class="btn btn-sm ${param.orderStatus=='3' ? 'btn-primary' : 'btn-ghost'}">已归还</a>
        <a href="?orderStatus=4" class="btn btn-sm ${param.orderStatus=='4' ? 'btn-primary' : 'btn-ghost'}">已取消</a>
      </div>

      <%-- 高级筛选 --%>
      <div class="card" style="margin-bottom:16px;">
        <div class="card-body" style="padding:12px 16px;">
          <form method="get" class="filter-bar">
            <input type="hidden" name="orderStatus" value="${param.orderStatus}">
            <input type="text" name="orderNo" class="form-control" placeholder="订单编号" value="${param.orderNo}" style="width:180px;">
            <button type="submit" class="btn btn-primary btn-sm">搜索</button>
            <a href="${pageContext.request.contextPath}/admin/order/list" class="btn btn-ghost btn-sm">重置</a>
          </form>
        </div>
      </div>

      <div class="card">
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>订单编号</th>
                <th>用户</th>
                <th>车辆</th>
                <th>租期</th>
                <th>金额</th>
                <th>支付</th>
                <th>订单状态</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty orders}">
                  <c:forEach var="order" items="${orders}">
                    <tr>
                      <td class="mono" style="font-size:.78rem;">${order.orderNo}</td>
                      <td>
                        <div class="td-primary">${order.user.realName}</div>
                        <div style="font-size:.75rem;color:var(--text-muted);">${order.user.phone}</div>
                      </td>
                      <td>
                        <div>${order.car.brand} ${order.car.model}</div>
                        <div class="mono" style="font-size:.75rem;color:var(--text-muted);">${order.car.carNo}</div>
                      </td>
                      <td style="font-size:.8rem;">
                        <fmt:formatDate value="${order.startDate}" pattern="MM/dd"/>
                        ~
                        <fmt:formatDate value="${order.endDate}" pattern="MM/dd"/>
                        <div style="color:var(--text-muted);">${order.days}天</div>
                      </td>
                      <td class="mono text-accent">
                        <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${order.payStatus == 0}"><span class="badge badge-warning">未支付</span></c:when>
                          <c:when test="${order.payStatus == 1}"><span class="badge badge-success">已支付</span></c:when>
                          <c:otherwise><span class="badge badge-gray">已退款</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${order.orderStatus == 0}"><span class="badge badge-warning">待审核</span></c:when>
                          <c:when test="${order.orderStatus == 1}"><span class="badge badge-info">已确认</span></c:when>
                          <c:when test="${order.orderStatus == 2}"><span class="badge badge-orange">租赁中</span></c:when>
                          <c:when test="${order.orderStatus == 3}"><span class="badge badge-success">已归还</span></c:when>
                          <c:otherwise><span class="badge badge-gray">已取消</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <div style="display:flex;gap:4px;flex-wrap:wrap;">
                          <a href="${pageContext.request.contextPath}/admin/order/detail/${order.id}"
                             class="btn btn-ghost btn-sm">详情</a>
                          <c:if test="${order.orderStatus == 0}">
                            <a href="${pageContext.request.contextPath}/admin/order/confirm/${order.id}"
                               class="btn btn-success btn-sm">✓ 审核</a>
                          </c:if>
                          <c:if test="${order.orderStatus == 2}">
                            <a href="${pageContext.request.contextPath}/admin/order/return/${order.id}"
                               onclick="return confirm('确认已还车？')"
                               class="btn btn-ghost btn-sm">还车</a>
                          </c:if>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <tr>
                    <td colspan="8" style="text-align:center;padding:40px;color:var(--text-muted);">暂无订单数据</td>
                  </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>

        <c:if test="${pageInfo.pages > 1}">
          <div class="pagination" style="padding:16px;">
            <a href="?page=${pageInfo.pageNum-1}&orderStatus=${param.orderStatus}"
               class="page-link ${pageInfo.hasPreviousPage?'':'disabled'}">‹</a>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
              <a href="?page=${i}&orderStatus=${param.orderStatus}"
                 class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
            </c:forEach>
            <a href="?page=${pageInfo.pageNum+1}&orderStatus=${param.orderStatus}"
               class="page-link ${pageInfo.hasNextPage?'':'disabled'}">›</a>
          </div>
        </c:if>
      </div>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
