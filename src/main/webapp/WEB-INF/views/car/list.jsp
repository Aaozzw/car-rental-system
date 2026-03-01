<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="pg"  uri="http://github.com/pagehelper/PageHelper" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>全部车辆 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="cars"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:1280px;margin:0 auto;padding:32px 40px;">
  <div class="page-header">
    <div class="page-header-left">
      <div class="page-title">全部车辆</div>
      <div class="page-subtitle">精选优质车辆，透明价格，安心出行</div>
    </div>
  </div>

  <%-- 筛选栏 --%>
  <div class="card" style="margin-bottom:24px;">
    <div class="card-body" style="padding:16px 20px;">
      <form method="get" action="" class="filter-bar">
        <input type="text" name="brand" class="form-control" placeholder="🔍 品牌搜索"
               value="${param.brand}" style="width:160px;">
        <input type="text" name="model" class="form-control" placeholder="型号"
               value="${param.model}" style="width:140px;">
        <select name="seats" class="form-control" style="width:120px;">
          <option value="">全部座位</option>
          <option value="5"  ${param.seats=='5'  ? 'selected':''}>5座</option>
          <option value="7"  ${param.seats=='7'  ? 'selected':''}>7座</option>
        </select>
        <select name="fuelType" class="form-control" style="width:140px;">
          <option value="">全部类型</option>
          <option value="汽油"   ${param.fuelType=='汽油'   ? 'selected':''}>汽油</option>
          <option value="纯电动" ${param.fuelType=='纯电动' ? 'selected':''}>纯电动</option>
          <option value="混合动力" ${param.fuelType=='混合动力' ? 'selected':''}>混合动力</option>
        </select>
        <button type="submit" class="btn btn-primary">筛选</button>
        <a href="${pageContext.request.contextPath}/car/list" class="btn btn-ghost">重置</a>
      </form>
    </div>
  </div>

  <%-- 车辆列表 --%>
  <c:choose>
    <c:when test="${not empty cars}">
      <div class="car-grid">
        <c:forEach var="car" items="${cars}">
          <a href="${pageContext.request.contextPath}/car/detail/${car.id}"
             style="color:inherit;text-decoration:none;">
            <div class="car-card">
              <c:choose>
                <c:when test="${not empty car.imageUrl}">
                  <img src="${car.imageUrl}" alt="${car.brand} ${car.model}"
                       class="car-card-img" style="display:block;">
                </c:when>
                <c:otherwise>
                  <div class="car-card-img">🚗</div>
                </c:otherwise>
              </c:choose>
              <div class="car-card-body">
                <div class="car-card-brand">${car.brand}</div>
                <div class="car-card-name">${car.model}
                  <c:if test="${car.year != null}">
                    <small style="font-weight:400;color:var(--text-muted);font-size:.8rem;">${car.year}款</small>
                  </c:if>
                </div>
                <div class="car-card-meta">
                  <span>🪑 ${car.seats}座</span>
                  <span>⛽ ${car.fuelType}</span>
                  <span>⚙️ ${car.transmission}</span>
                </div>
                <c:if test="${not empty car.description}">
                  <div style="font-size:.78rem;color:var(--text-muted);margin-top:8px;
                              overflow:hidden;display:-webkit-box;-webkit-line-clamp:2;
                              -webkit-box-orient:vertical;">${car.description}</div>
                </c:if>
              </div>
              <div class="car-card-footer">
                <div class="car-price">
                  <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/>
                  <small>/天</small>
                </div>
                <c:choose>
                  <c:when test="${car.status == 1}"><span class="badge badge-success">可租赁</span></c:when>
                  <c:when test="${car.status == 2}"><span class="badge badge-warning">已租出</span></c:when>
                  <c:otherwise><span class="badge badge-gray">维修中</span></c:otherwise>
                </c:choose>
              </div>
            </div>
          </a>
        </c:forEach>
      </div>

      <%-- 分页 --%>
      <c:if test="${pageInfo.pages > 1}">
        <div class="pagination">
          <a href="?page=${pageInfo.pageNum - 1}&brand=${param.brand}&model=${param.model}"
             class="page-link ${pageInfo.hasPreviousPage ? '' : 'disabled'}">‹</a>
          <c:forEach begin="1" end="${pageInfo.pages}" var="i">
            <a href="?page=${i}&brand=${param.brand}&model=${param.model}"
               class="page-link ${pageInfo.pageNum == i ? 'active' : ''}">${i}</a>
          </c:forEach>
          <a href="?page=${pageInfo.pageNum + 1}&brand=${param.brand}&model=${param.model}"
             class="page-link ${pageInfo.hasNextPage ? '' : 'disabled'}">›</a>
        </div>
      </c:if>
    </c:when>
    <c:otherwise>
      <div class="empty-state">
        <div class="empty-icon">🚗</div>
        <p>暂无符合条件的车辆</p>
        <a href="${pageContext.request.contextPath}/car/list" class="btn btn-ghost" style="margin-top:12px;">查看全部</a>
      </div>
    </c:otherwise>
  </c:choose>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
