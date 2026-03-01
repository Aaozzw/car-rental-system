<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>${car.brand} ${car.model} - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="cars"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:1100px;margin:0 auto;padding:32px 40px;">
  <div style="margin-bottom:20px;">
    <a href="${pageContext.request.contextPath}/car/list"
       style="color:var(--text-muted);font-size:.85rem;">← 返回车辆列表</a>
  </div>

  <c:if test="${not empty errorMsg}">
    <div class="alert alert-danger" data-auto-close>❌ ${errorMsg}</div>
  </c:if>

  <div style="display:grid;grid-template-columns:1fr 380px;gap:28px;align-items:start;">
    <%-- 左侧：图片 + 详情 --%>
    <div>
      <c:choose>
        <c:when test="${not empty car.imageUrl}">
          <img src="${car.imageUrl}" alt="${car.brand} ${car.model}"
               style="width:100%;height:320px;object-fit:cover;border-radius:var(--radius-lg);margin-bottom:20px;">
        </c:when>
        <c:otherwise>
          <div style="width:100%;height:280px;background:var(--bg-card);border:1px solid var(--border);
                      border-radius:var(--radius-lg);display:flex;align-items:center;
                      justify-content:center;font-size:64px;margin-bottom:20px;">🚗</div>
        </c:otherwise>
      </c:choose>

      <div class="card">
        <div class="card-header">
          <span class="card-title">车辆参数</span>
          <c:choose>
            <c:when test="${car.status == 1}"><span class="badge badge-success">✓ 可租赁</span></c:when>
            <c:when test="${car.status == 2}"><span class="badge badge-warning">已租出</span></c:when>
            <c:otherwise><span class="badge badge-danger">维修中</span></c:otherwise>
          </c:choose>
        </div>
        <div class="card-body">
          <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;">
            <%-- Bug Fix：Integer 字段不能在 EL 里调 .concat()，改为直接拼接 --%>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">品牌</div>
              <div style="font-weight:600;">${car.brand}</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">型号</div>
              <div style="font-weight:600;">${car.model}</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">年份</div>
              <div style="font-weight:600;">${car.year != null ? car.year : '--'} <c:if test="${car.year != null}">款</c:if></div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">颜色</div>
              <div style="font-weight:600;">${not empty car.color ? car.color : '--'}</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">燃油类型</div>
              <div style="font-weight:600;">${car.fuelType}</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">变速箱</div>
              <div style="font-weight:600;">${car.transmission}</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">座位数</div>
              <div style="font-weight:600;">${car.seats} 座</div>
            </div>
            <div style="background:var(--bg-hover);border-radius:8px;padding:12px;">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">里程数</div>
              <div style="font-weight:600;">${car.mileage != null ? car.mileage : 0} km</div>
            </div>
          </div>
          <c:if test="${not empty car.description}">
            <div style="margin-top:16px;padding-top:16px;border-top:1px solid var(--border);">
              <div style="font-size:.8rem;font-weight:700;text-transform:uppercase;letter-spacing:.5px;
                          color:var(--text-muted);margin-bottom:8px;">车辆描述</div>
              <div style="font-size:.88rem;color:var(--text-secondary);line-height:1.7;">${car.description}</div>
            </div>
          </c:if>
        </div>
      </div>
    </div>

    <%-- 右侧：价格 + 下单 --%>
    <div style="position:sticky;top:80px;">
      <div class="card" style="margin-bottom:14px;">
        <div class="card-body">
          <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;
                      letter-spacing:1px;color:var(--accent);margin-bottom:4px;">${car.brand}</div>
          <h1 style="font-size:1.5rem;font-weight:800;letter-spacing:-.5px;margin-bottom:16px;">
            ${car.model}
          </h1>
          <div style="display:flex;align-items:baseline;gap:6px;margin-bottom:6px;">
            <span style="font-size:2rem;font-weight:800;color:var(--accent);font-family:var(--font-mono);">
              <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/>
            </span>
            <span style="color:var(--text-muted);">/ 天</span>
          </div>
          <div style="font-size:.82rem;color:var(--text-secondary);margin-bottom:20px;">
            押金：<span class="mono">
              <fmt:formatNumber value="${car.deposit}" pattern="¥#,##0"/>
            </span>（归还后退回）
          </div>

          <c:choose>
            <c:when test="${car.status == 1}">
              <sec:authorize access="isAuthenticated()">
                <a href="${pageContext.request.contextPath}/order/create/${car.id}"
                   class="btn btn-primary btn-block btn-lg">🚗 立即租车</a>
              </sec:authorize>
              <sec:authorize access="isAnonymous()">
                <a href="${pageContext.request.contextPath}/user/login"
                   class="btn btn-primary btn-block btn-lg">登录后租车</a>
                <div style="text-align:center;font-size:.78rem;color:var(--text-muted);margin-top:8px;">
                  还没有账号？<a href="${pageContext.request.contextPath}/user/register">立即注册</a>
                </div>
              </sec:authorize>
            </c:when>
            <c:otherwise>
              <button class="btn btn-block btn-lg" disabled
                      style="background:var(--bg-hover);color:var(--text-muted);cursor:not-allowed;">
                暂不可租赁
              </button>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <div class="card">
        <div class="card-body" style="padding:14px;">
          <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;
                      letter-spacing:.5px;color:var(--text-muted);margin-bottom:10px;">租车须知</div>
          <div style="font-size:.8rem;color:var(--text-secondary);line-height:1.8;">
            📌 需提供有效驾照<br>
            📌 租期最短1天<br>
            📌 押金在还车确认后原路退回<br>
            📌 违章产生的费用由租用方承担<br>
            📌 损坏车辆需承担相应维修费用
          </div>
        </div>
      </div>
    </div>
  </div>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
