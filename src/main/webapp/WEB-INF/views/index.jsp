<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>车享租车 - 首页</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>

<%-- 头部 --%>
<c:set var="currentMenu" value="home"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<%-- Hero --%>
<section class="hero">
  <div class="hero-eyebrow">🚗 品质租车服务</div>
  <h1>驾享自由<br><span>每一段旅程</span>，由你掌控</h1>
  <p>精选优质车辆，透明价格，便捷租还，让出行更轻松。</p>
  <div class="hero-actions">
    <a href="${pageContext.request.contextPath}/car/list" class="btn btn-primary btn-lg">
      🔍 立即选车
    </a>
    <a href="${pageContext.request.contextPath}/user/register" class="btn btn-ghost btn-lg">
      免费注册
    </a>
  </div>
</section>

<%-- 数字展示 --%>
<section style="padding:40px;display:flex;justify-content:center;gap:0;border-bottom:1px solid var(--border);">
  <div style="text-align:center;padding:0 40px;border-right:1px solid var(--border);">
    <div style="font-size:2rem;font-weight:800;font-family:var(--font-mono);color:var(--accent)">200+</div>
    <div style="font-size:.82rem;color:var(--text-muted);margin-top:4px;">在库车辆</div>
  </div>
  <div style="text-align:center;padding:0 40px;border-right:1px solid var(--border);">
    <div style="font-size:2rem;font-weight:800;font-family:var(--font-mono);color:var(--accent)">10K+</div>
    <div style="font-size:.82rem;color:var(--text-muted);margin-top:4px;">累计订单</div>
  </div>
  <div style="text-align:center;padding:0 40px;border-right:1px solid var(--border);">
    <div style="font-size:2rem;font-weight:800;font-family:var(--font-mono);color:var(--accent)">99%</div>
    <div style="font-size:.82rem;color:var(--text-muted);margin-top:4px;">好评率</div>
  </div>
  <div style="text-align:center;padding:0 40px;">
    <div style="font-size:2rem;font-weight:800;font-family:var(--font-mono);color:var(--accent)">7×24</div>
    <div style="font-size:.82rem;color:var(--text-muted);margin-top:4px;">全天候服务</div>
  </div>
</section>

<%-- 推荐车辆 --%>
<section style="padding:50px 40px;">
  <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:28px;">
    <div>
      <div style="font-size:.75rem;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--accent);margin-bottom:6px;">精选车辆</div>
      <h2 style="font-size:1.6rem;font-weight:800;letter-spacing:-.5px;">热门在租车型</h2>
    </div>
    <a href="${pageContext.request.contextPath}/car/list" class="btn btn-ghost">查看全部 →</a>
  </div>

  <div class="car-grid">
    <c:choose>
      <c:when test="${not empty featuredCars}">
        <c:forEach var="car" items="${featuredCars}">
          <a href="${pageContext.request.contextPath}/car/detail/${car.id}" style="color:inherit;text-decoration:none;">
            <div class="car-card">
              <c:choose>
                <c:when test="${not empty car.imageUrl}">
                  <img src="${car.imageUrl}" alt="${car.brand} ${car.model}" class="car-card-img" style="display:block;">
                </c:when>
                <c:otherwise>
                  <div class="car-card-img">🚗</div>
                </c:otherwise>
              </c:choose>
              <div class="car-card-body">
                <div class="car-card-brand">${car.brand}</div>
                <div class="car-card-name">${car.model}</div>
                <div class="car-card-meta">
                  <span>🪑 ${car.seats}座</span>
                  <span>⛽ ${car.fuelType}</span>
                  <span>⚙️ ${car.transmission}</span>
                </div>
              </div>
              <div class="car-card-footer">
                <div class="car-price">
                  <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/>
                  <small>/天</small>
                </div>
                <span class="badge badge-success">可租赁</span>
              </div>
            </div>
          </a>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <%-- 暂无数据时的占位卡片 --%>
        <c:forEach begin="1" end="4">
          <div class="car-card" style="pointer-events:none;opacity:.5;">
            <div class="car-card-img">🚗</div>
            <div class="car-card-body">
              <div class="car-card-brand">车辆加载中</div>
              <div class="car-card-name">--</div>
            </div>
            <div class="car-card-footer">
              <div class="car-price">--</div>
              <span class="badge badge-gray">--</span>
            </div>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </div>
</section>

<%-- 特点展示 --%>
<section style="padding:50px 40px;background:var(--bg-card);border-top:1px solid var(--border);border-bottom:1px solid var(--border);">
  <h2 style="text-align:center;font-size:1.4rem;font-weight:800;letter-spacing:-.5px;margin-bottom:36px;">为什么选择我们</h2>
  <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;max-width:900px;margin:0 auto;">
    <c:forEach items="${[['🚗','品质保证','所有车辆定期保养，出行无忧'],['💳','透明定价','无隐形费用，日租金一目了然'],['⚡','快速取还','线上下单，门店快速提取'],['🛡️','全险保障','商业险+交强险，安心驾驶']]}" var="feat">
      <div style="background:var(--bg-base);border:1px solid var(--border);border-radius:var(--radius-lg);padding:24px;text-align:center;transition:all .2s;" onmouseover="this.style.borderColor='var(--accent)'" onmouseout="this.style.borderColor='var(--border)'">
        <div style="font-size:32px;margin-bottom:12px;">${feat[0]}</div>
        <div style="font-weight:700;margin-bottom:6px;">${feat[1]}</div>
        <div style="font-size:.82rem;color:var(--text-secondary);">${feat[2]}</div>
      </div>
    </c:forEach>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
