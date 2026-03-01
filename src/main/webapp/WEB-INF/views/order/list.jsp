<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>我的订单 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="orders"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:1100px;margin:0 auto;padding:32px 40px;">
  <div class="page-header">
    <div>
      <div class="page-title">我的订单</div>
      <div class="page-subtitle">查看您的全部租赁记录</div>
    </div>
    <a href="${pageContext.request.contextPath}/car/list" class="btn btn-primary">+ 新建租赁</a>
  </div>

  <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>

  <%-- 状态 Tab --%>
  <div style="display:flex;gap:6px;margin-bottom:16px;flex-wrap:wrap;">
    <a href="?orderStatus=" class="btn btn-sm ${empty param.orderStatus ? 'btn-primary' : 'btn-ghost'}">全部</a>
    <a href="?orderStatus=0" class="btn btn-sm ${param.orderStatus=='0' ? 'btn-primary' : 'btn-ghost'}">待审核</a>
    <a href="?orderStatus=2" class="btn btn-sm ${param.orderStatus=='2' ? 'btn-primary' : 'btn-ghost'}">租赁中</a>
    <a href="?orderStatus=3" class="btn btn-sm ${param.orderStatus=='3' ? 'btn-primary' : 'btn-ghost'}">已归还</a>
    <a href="?orderStatus=4" class="btn btn-sm ${param.orderStatus=='4' ? 'btn-primary' : 'btn-ghost'}">已取消</a>
  </div>

  <c:choose>
    <c:when test="${not empty orders}">
      <div style="display:flex;flex-direction:column;gap:14px;">
        <c:forEach var="order" items="${orders}">
          <div class="card" style="overflow:visible;">
            <div style="padding:18px 20px;">
              <%-- 顶部：订单号 + 状态 --%>
              <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:14px;gap:10px;">
                <div style="font-size:.8rem;color:var(--text-muted);">
                  订单编号：<span class="mono" style="color:var(--text-secondary);">${order.orderNo}</span>
                  &nbsp;·&nbsp;
                  <fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm"/>
                </div>
                <c:choose>
                  <c:when test="${order.orderStatus == 0}"><span class="badge badge-warning">⏳ 待审核</span></c:when>
                  <c:when test="${order.orderStatus == 1}"><span class="badge badge-info">✅ 已确认</span></c:when>
                  <c:when test="${order.orderStatus == 2}"><span class="badge badge-orange">🚗 租赁中</span></c:when>
                  <c:when test="${order.orderStatus == 3}"><span class="badge badge-success">🏁 已归还</span></c:when>
                  <c:otherwise><span class="badge badge-gray">❌ 已取消</span></c:otherwise>
                </c:choose>
              </div>

              <%-- 中部：车辆信息 + 租期金额 --%>
              <div style="display:flex;gap:16px;align-items:center;flex-wrap:wrap;">
                <div style="width:56px;height:56px;background:var(--bg-hover);border-radius:10px;
                            display:flex;align-items:center;justify-content:center;font-size:28px;flex-shrink:0;">
                  🚗
                </div>
                <div style="flex:1;min-width:200px;">
                  <div style="font-size:1rem;font-weight:700;">${order.car.brand} ${order.car.model}</div>
                  <div style="font-size:.8rem;color:var(--text-muted);margin-top:2px;">${order.car.carNo}</div>
                  <div style="font-size:.8rem;color:var(--text-secondary);margin-top:6px;">
                    📅 <fmt:formatDate value="${order.startDate}" pattern="yyyy/MM/dd"/>
                    ~
                    <fmt:formatDate value="${order.endDate}" pattern="yyyy/MM/dd"/>
                    （${order.days}天）
                  </div>
                </div>
                <div style="text-align:right;">
                  <div class="mono text-accent" style="font-size:1.25rem;font-weight:800;">
                    <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
                  </div>
                  <div style="font-size:.75rem;color:var(--text-muted);">
                    <c:choose>
                      <c:when test="${order.payStatus == 0}">💳 未支付</c:when>
                      <c:when test="${order.payStatus == 1}">✅ 已支付</c:when>
                      <c:otherwise>↩ 已退款</c:otherwise>
                    </c:choose>
                  </div>
                </div>
              </div>

              <%-- 底部操作 --%>
              <div style="display:flex;gap:8px;margin-top:14px;padding-top:14px;border-top:1px solid var(--border);">
                <a href="${pageContext.request.contextPath}/order/detail/${order.id}"
                   class="btn btn-ghost btn-sm">查看详情</a>
                <c:if test="${order.orderStatus == 2}">
                  <a href="${pageContext.request.contextPath}/order/renew/${order.id}"
                     class="btn btn-secondary btn-sm">续租</a>
                </c:if>
                <c:if test="${order.orderStatus == 0}">
                  <a href="${pageContext.request.contextPath}/order/cancel/${order.id}"
                     onclick="return confirm('确认取消订单？')"
                     class="btn btn-danger btn-sm">取消订单</a>
                </c:if>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>

      <c:if test="${pageInfo.pages > 1}">
        <div class="pagination">
          <c:forEach begin="1" end="${pageInfo.pages}" var="i">
            <a href="?page=${i}&orderStatus=${param.orderStatus}"
               class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
          </c:forEach>
        </div>
      </c:if>
    </c:when>
    <c:otherwise>
      <div class="empty-state">
        <div class="empty-icon">📋</div>
        <p>暂无订单记录</p>
        <a href="${pageContext.request.contextPath}/car/list" class="btn btn-primary" style="margin-top:12px;">去租车</a>
      </div>
    </c:otherwise>
  </c:choose>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
