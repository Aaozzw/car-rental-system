<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>订单详情 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="orders"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:820px;margin:0 auto;padding:32px 40px;">
  <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:24px;">
    <a href="${pageContext.request.contextPath}/order/my"
       style="color:var(--text-muted);font-size:.85rem;">← 返回我的订单</a>
    <c:if test="${order.orderStatus == 2}">
      <a href="${pageContext.request.contextPath}/order/renew/${order.id}"
         class="btn btn-primary btn-sm">⏱ 申请续租</a>
    </c:if>
  </div>

  <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>
  <c:if test="${not empty errorMsg}">  <div class="alert alert-danger"  data-auto-close>❌ ${errorMsg}</div></c:if>

  <%-- 状态卡片 --%>
  <div class="card" style="margin-bottom:16px;">
    <div class="card-body" style="padding:20px 24px;">
      <div style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;margin-bottom:20px;">
        <div>
          <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:3px;">订单编号</div>
          <div class="mono" style="font-weight:700;font-size:.95rem;">${order.orderNo}</div>
        </div>
        <div style="display:flex;gap:10px;align-items:center;">
          <c:choose>
            <c:when test="${order.payStatus == 1}"><span class="badge badge-success">✅ 已支付</span></c:when>
            <c:when test="${order.payStatus == 2}"><span class="badge badge-gray">↩ 已退款</span></c:when>
            <c:otherwise>                          <span class="badge badge-warning">💳 待支付</span></c:otherwise>
          </c:choose>
          <c:choose>
            <c:when test="${order.orderStatus == 0}"><span class="badge badge-warning"  style="padding:5px 14px;font-size:.8rem;">⏳ 待审核</span></c:when>
            <c:when test="${order.orderStatus == 1}"><span class="badge badge-info"     style="padding:5px 14px;font-size:.8rem;">✅ 已确认</span></c:when>
            <c:when test="${order.orderStatus == 2}"><span class="badge badge-orange"   style="padding:5px 14px;font-size:.8rem;">🚗 租赁中</span></c:when>
            <c:when test="${order.orderStatus == 3}"><span class="badge badge-success"  style="padding:5px 14px;font-size:.8rem;">🏁 已归还</span></c:when>
            <c:otherwise>                           <span class="badge badge-gray"      style="padding:5px 14px;font-size:.8rem;">❌ 已取消</span></c:otherwise>
          </c:choose>
        </div>
      </div>

      <%-- 步骤条 --%>
      <c:set var="s" value="${order.orderStatus}"/>
      <div style="display:flex;align-items:center;max-width:480px;">
        <c:forEach items="${[['下单','0'],['审核','1'],['租赁中','2'],['已归还','3']]}" var="step" varStatus="vs">
          <c:set var="done" value="${s >= step[1].intValue() && s != 4}"/>
          <div style="display:flex;flex-direction:column;align-items:center;flex:1;position:relative;">
            <div style="width:26px;height:26px;border-radius:50%;z-index:1;position:relative;
                         background:${done ? 'var(--accent)' : 'var(--bg-hover)'};
                         border:2px solid ${done ? 'var(--accent)' : 'var(--border)'};
                         display:flex;align-items:center;justify-content:center;
                         font-size:.65rem;font-weight:700;color:${done ? '#fff' : 'var(--text-muted)'};">
              ${done ? '✓' : vs.index + 1}
            </div>
            <div style="font-size:.68rem;margin-top:4px;color:${done ? 'var(--text-secondary)' : 'var(--text-muted)'};">
              ${step[0]}
            </div>
            <c:if test="${!vs.last}">
              <div style="position:absolute;top:12px;left:50%;width:100%;height:2px;z-index:0;
                           background:${done && s > step[1].intValue() ? 'var(--accent)' : 'var(--border)'};"></div>
            </c:if>
          </div>
        </c:forEach>
      </div>
    </div>
  </div>

  <%-- 车辆信息 --%>
  <div class="card" style="margin-bottom:16px;">
    <div class="card-header"><span class="card-title">🚗 租用车辆</span></div>
    <div class="card-body">
      <div style="display:flex;gap:16px;align-items:center;">
        <div style="width:64px;height:64px;background:var(--bg-hover);border-radius:12px;
                    display:flex;align-items:center;justify-content:center;font-size:32px;flex-shrink:0;">🚗</div>
        <div style="flex:1;">
          <div style="font-size:1.05rem;font-weight:700;">${order.car.brand} ${order.car.model}</div>
          <div class="mono" style="color:var(--accent);font-weight:700;margin-top:4px;">${order.car.carNo}</div>
        </div>
        <div style="text-align:right;">
          <div class="mono text-accent" style="font-size:1.2rem;font-weight:800;">
            <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
          </div>
          <div style="font-size:.75rem;color:var(--text-muted);">
            <fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0"/> × ${order.days}天
          </div>
        </div>
      </div>
    </div>
  </div>

  <%-- 租期 + 费用 --%>
  <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:16px;">
    <div class="card">
      <div class="card-header"><span class="card-title">📅 租期</span></div>
      <div class="card-body">
        <div style="display:flex;flex-direction:column;gap:10px;font-size:.88rem;">
          <div style="display:flex;justify-content:space-between;">
            <span style="color:var(--text-secondary);">开始日期</span>
            <span class="mono"><fmt:formatDate value="${order.startDate}" pattern="yyyy-MM-dd"/></span>
          </div>
          <div style="display:flex;justify-content:space-between;">
            <span style="color:var(--text-secondary);">预计归还</span>
            <span class="mono"><fmt:formatDate value="${order.endDate}" pattern="yyyy-MM-dd"/></span>
          </div>
          <c:if test="${order.actualReturnDate != null}">
            <div style="display:flex;justify-content:space-between;">
              <span style="color:var(--text-secondary);">实际归还</span>
              <span class="mono text-success"><fmt:formatDate value="${order.actualReturnDate}" pattern="yyyy-MM-dd"/></span>
            </div>
          </c:if>
          <div style="display:flex;justify-content:space-between;padding-top:8px;border-top:1px solid var(--border);">
            <span style="font-weight:600;">合计天数</span>
            <span class="mono text-accent" style="font-weight:700;">${order.days} 天</span>
          </div>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-header"><span class="card-title">💰 费用</span></div>
      <div class="card-body">
        <div style="display:flex;flex-direction:column;gap:10px;font-size:.88rem;">
          <div style="display:flex;justify-content:space-between;">
            <span style="color:var(--text-secondary);">日租金</span>
            <span class="mono"><fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0.00"/></span>
          </div>
          <div style="display:flex;justify-content:space-between;">
            <span style="color:var(--text-secondary);">押金</span>
            <span class="mono"><fmt:formatNumber value="${order.deposit}" pattern="¥#,##0.00"/></span>
          </div>
          <div style="display:flex;justify-content:space-between;padding-top:8px;border-top:1px solid var(--border);">
            <span style="font-weight:600;">应付总额</span>
            <span class="mono text-accent" style="font-size:1.05rem;font-weight:800;">
              <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
            </span>
          </div>
        </div>
      </div>
    </div>
  </div>

  <%-- 备注 + 操作 --%>
  <div class="card">
    <div class="card-body" style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;">
      <div>
        <c:if test="${not empty order.remark}">
          <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">备注</div>
          <div style="font-size:.85rem;color:var(--text-secondary);">${order.remark}</div>
        </c:if>
        <div style="font-size:.75rem;color:var(--text-muted);margin-top:6px;">
          下单时间：<fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm:ss"/>
        </div>
      </div>
      <div style="display:flex;gap:8px;">
        <c:if test="${order.orderStatus == 2}">
          <a href="${pageContext.request.contextPath}/order/renew/${order.id}"
             class="btn btn-primary">⏱ 申请续租</a>
        </c:if>
        <c:if test="${order.orderStatus == 0}">
          <a href="${pageContext.request.contextPath}/order/cancel/${order.id}"
             onclick="return confirm('确认取消该订单？')"
             class="btn btn-danger">取消订单</a>
        </c:if>
        <a href="${pageContext.request.contextPath}/order/my" class="btn btn-ghost">返回列表</a>
      </div>
    </div>
  </div>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
