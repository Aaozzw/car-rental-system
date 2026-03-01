<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>控制台 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">

  <%-- 侧边栏 --%>
  <c:set var="currentMenu" value="dashboard"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <%-- 主内容 --%>
  <div class="main-content">
    <%-- 顶栏 --%>
    <div class="topbar">
      <button class="icon-btn" onclick="toggleSidebar()" style="display:none" id="menuBtn">☰</button>
      <div class="topbar-title">控制台</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/car/add" class="btn btn-primary btn-sm">+ 添加车辆</a>
      </div>
    </div>

    <div class="page-content">
      <%-- Flash 消息 --%>
      <c:if test="${not empty successMsg}">
        <div class="alert alert-success" data-auto-close>✅ ${successMsg}</div>
      </c:if>

      <%-- 统计卡片 --%>
      <div class="stats-grid">
        <div class="stat-card orange">
          <div class="stat-icon">🚗</div>
          <div class="stat-value">${totalCars != null ? totalCars : 0}</div>
          <div class="stat-label">在库车辆总数</div>
          <div class="stat-change up">↑ 可用 ${availableCars != null ? availableCars : 0} 辆</div>
        </div>
        <div class="stat-card green">
          <div class="stat-icon">📋</div>
          <div class="stat-value">${totalOrders != null ? totalOrders : 0}</div>
          <div class="stat-label">订单总数</div>
          <div class="stat-change up">待审核 ${pendingOrders != null ? pendingOrders : 0} 笔</div>
        </div>
        <div class="stat-card blue">
          <div class="stat-icon">👥</div>
          <div class="stat-value">${totalUsers != null ? totalUsers : 0}</div>
          <div class="stat-label">注册用户</div>
          <div class="stat-change up">↑ 本月新增</div>
        </div>
        <div class="stat-card red">
          <div class="stat-icon">💰</div>
          <div class="stat-value font-mono" style="font-size:1.4rem;">
            <fmt:formatNumber value="${totalRevenue != null ? totalRevenue : 0}" pattern="¥#,##0"/>
          </div>
          <div class="stat-label">累计收入</div>
          <div class="stat-change up">已支付订单</div>
        </div>
      </div>

      <%-- 内容区：最新订单 + 车辆状态 --%>
      <div style="display:grid;grid-template-columns:1fr 340px;gap:20px;">

        <%-- 最新订单 --%>
        <div class="card">
          <div class="card-header">
            <span class="card-title">最新订单</span>
            <a href="${pageContext.request.contextPath}/admin/order/list" class="btn btn-ghost btn-sm">查看全部</a>
          </div>
          <div class="table-wrap">
            <table class="data-table">
              <thead>
                <tr>
                  <th>订单编号</th>
                  <th>用户</th>
                  <th>车辆</th>
                  <th>金额</th>
                  <th>状态</th>
                  <th>操作</th>
                </tr>
              </thead>
              <tbody>
                <c:choose>
                  <c:when test="${not empty recentOrders}">
                    <c:forEach var="order" items="${recentOrders}">
                      <tr>
                        <td class="mono">${order.orderNo}</td>
                        <td class="td-primary">${order.user.realName}</td>
                        <td>${order.car.brand} ${order.car.model}</td>
                        <td class="mono text-accent">
                          <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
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
                          <a href="${pageContext.request.contextPath}/admin/order/detail/${order.id}"
                             class="btn btn-ghost btn-sm">详情</a>
                        </td>
                      </tr>
                    </c:forEach>
                  </c:when>
                  <c:otherwise>
                    <tr>
                      <td colspan="6" style="text-align:center;padding:32px;color:var(--text-muted);">暂无订单数据</td>
                    </tr>
                  </c:otherwise>
                </c:choose>
              </tbody>
            </table>
          </div>
        </div>

        <%-- 右侧：车辆状态 + 快捷操作 --%>
        <div style="display:flex;flex-direction:column;gap:16px;">

          <%-- 车辆状态分布 --%>
          <div class="card">
            <div class="card-header"><span class="card-title">🚗 车辆状态</span></div>
            <div class="card-body">
              <c:set var="total" value="${(availableCars + rentedCars + repairCars) > 0 ? (availableCars + rentedCars + repairCars) : 1}"/>
              <div style="margin-bottom:14px;">
                <div style="display:flex;justify-content:space-between;font-size:.8rem;margin-bottom:6px;">
                  <span style="color:var(--success)">● 可租赁</span>
                  <span class="font-mono">${availableCars != null ? availableCars : 0}</span>
                </div>
                <div style="height:6px;background:var(--bg-hover);border-radius:3px;">
                  <div style="height:100%;background:var(--success);border-radius:3px;
                              width:${availableCars * 100 / total}%;transition:width .6s;"></div>
                </div>
              </div>
              <div style="margin-bottom:14px;">
                <div style="display:flex;justify-content:space-between;font-size:.8rem;margin-bottom:6px;">
                  <span style="color:var(--accent)">● 已租出</span>
                  <span class="font-mono">${rentedCars != null ? rentedCars : 0}</span>
                </div>
                <div style="height:6px;background:var(--bg-hover);border-radius:3px;">
                  <div style="height:100%;background:var(--accent);border-radius:3px;
                              width:${rentedCars * 100 / total}%;transition:width .6s;"></div>
                </div>
              </div>
              <div>
                <div style="display:flex;justify-content:space-between;font-size:.8rem;margin-bottom:6px;">
                  <span style="color:var(--danger)">● 维修中</span>
                  <span class="font-mono">${repairCars != null ? repairCars : 0}</span>
                </div>
                <div style="height:6px;background:var(--bg-hover);border-radius:3px;">
                  <div style="height:100%;background:var(--danger);border-radius:3px;
                              width:${repairCars * 100 / total}%;transition:width .6s;"></div>
                </div>
              </div>
            </div>
          </div>

          <%-- 快捷操作 --%>
          <div class="card">
            <div class="card-header"><span class="card-title">⚡ 快捷操作</span></div>
            <div class="card-body" style="display:flex;flex-direction:column;gap:8px;">
              <a href="${pageContext.request.contextPath}/admin/car/add"      class="btn btn-secondary">🚗 添加新车辆</a>
              <a href="${pageContext.request.contextPath}/admin/order/list?orderStatus=0" class="btn btn-secondary">📋 审核待处理订单</a>
              <a href="${pageContext.request.contextPath}/admin/insurance/list" class="btn btn-secondary">🛡️ 查看保险到期提醒</a>
              <a href="${pageContext.request.contextPath}/admin/stats"          class="btn btn-secondary">📈 查看数据统计</a>
            </div>
          </div>

        </div>
      </div>
    </div>
  </div>
</div>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
<script>
  // 移动端菜单按钮显示
  if (window.innerWidth <= 768) {
    document.getElementById('menuBtn').style.display = 'flex';
  }
</script>
</body>
</html>
