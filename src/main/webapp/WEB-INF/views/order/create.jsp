<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>下单租车 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="cars"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:900px;margin:0 auto;padding:32px 40px;">
  <div style="margin-bottom:20px;">
    <a href="${pageContext.request.contextPath}/car/detail/${car.id}"
       style="color:var(--text-muted);font-size:.85rem;">← 返回车辆详情</a>
  </div>

  <div class="page-title" style="margin-bottom:24px;">确认租车订单</div>

  <c:if test="${not empty errorMsg}"><div class="alert alert-danger" data-auto-close>❌ ${errorMsg}</div></c:if>

  <div style="display:grid;grid-template-columns:1fr 360px;gap:20px;align-items:start;">
    <%-- 左侧：表单 --%>
    <div class="card">
      <div class="card-header"><span class="card-title">填写租赁信息</span></div>
      <div class="card-body">
        <form action="${pageContext.request.contextPath}/order/create" method="post">
          <input type="hidden" name="carId" value="${car.id}">
          <input type="hidden" id="dailyPrice" value="${car.dailyPrice}">

          <div class="form-row col-2">
            <div class="form-group">
              <label class="form-label">开始日期 *</label>
              <input type="date" name="startDate" id="startDate" class="form-control"
                     required
                     min="<fmt:formatDate value='${today}' pattern='yyyy-MM-dd'/>"
                     onchange="calcDays()">
            </div>
            <div class="form-group">
              <label class="form-label">归还日期 *</label>
              <input type="date" name="endDate" id="endDate" class="form-control"
                     required
                     min="<fmt:formatDate value='${today}' pattern='yyyy-MM-dd'/>"
                     onchange="calcDays()">
            </div>
          </div>

          <%-- 费用预览 --%>
          <div style="background:var(--bg-hover);border:1px solid var(--border);border-radius:var(--radius);
                      padding:14px 16px;margin-bottom:18px;">
            <div style="display:flex;justify-content:space-between;font-size:.85rem;margin-bottom:8px;">
              <span style="color:var(--text-secondary);">租赁天数</span>
              <span id="daysDisplay" class="mono" style="font-weight:700;">-- 天</span>
            </div>
            <div style="display:flex;justify-content:space-between;font-size:.85rem;margin-bottom:8px;">
              <span style="color:var(--text-secondary);">日租金</span>
              <span class="mono text-accent">
                <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/> / 天
              </span>
            </div>
            <div style="height:1px;background:var(--border);margin:8px 0;"></div>
            <div style="display:flex;justify-content:space-between;">
              <span style="font-weight:700;">预计费用</span>
              <span id="totalAmount" class="mono text-accent" style="font-size:1.1rem;font-weight:800;">-- 元</span>
            </div>
          </div>

          <div class="form-group">
            <label class="form-label">备注</label>
            <textarea name="remark" class="form-control" placeholder="特殊需求、取车方式等（选填）"></textarea>
          </div>

          <button type="submit" class="btn btn-primary btn-block btn-lg">
            🚗 确认下单
          </button>
          <div style="font-size:.75rem;color:var(--text-muted);text-align:center;margin-top:10px;">
            提交后需等待管理员审核确认
          </div>
        </form>
      </div>
    </div>

    <%-- 右侧：车辆信息 --%>
    <div>
      <div class="card" style="margin-bottom:14px;">
        <c:choose>
          <c:when test="${not empty car.imageUrl}">
            <img src="${car.imageUrl}" alt="${car.brand} ${car.model}"
                 style="width:100%;height:160px;object-fit:cover;">
          </c:when>
          <c:otherwise>
            <div style="width:100%;height:140px;background:var(--bg-hover);
                        display:flex;align-items:center;justify-content:center;font-size:48px;">🚗</div>
          </c:otherwise>
        </c:choose>
        <div class="card-body" style="padding:14px;">
          <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;letter-spacing:1px;color:var(--accent);">${car.brand}</div>
          <div style="font-size:1rem;font-weight:700;margin-top:2px;">${car.model}</div>
          <div style="display:flex;gap:10px;margin-top:10px;font-size:.78rem;color:var(--text-muted);">
            <span>🪑 ${car.seats}座</span>
            <span>⛽ ${car.fuelType}</span>
            <span>⚙️ ${car.transmission}</span>
          </div>
        </div>
      </div>

      <div class="card">
        <div class="card-body" style="padding:14px;">
          <div style="font-size:.75rem;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:var(--text-muted);margin-bottom:10px;">费用说明</div>
          <div style="display:flex;justify-content:space-between;font-size:.85rem;margin-bottom:8px;">
            <span style="color:var(--text-secondary);">日租金</span>
            <span class="mono text-accent font-weight:700;">
              <fmt:formatNumber value="${car.dailyPrice}" pattern="¥#,##0"/>
            </span>
          </div>
          <div style="display:flex;justify-content:space-between;font-size:.85rem;">
            <span style="color:var(--text-secondary);">押金</span>
            <span class="mono">
              <fmt:formatNumber value="${car.deposit}" pattern="¥#,##0"/>
            </span>
          </div>
          <div style="font-size:.72rem;color:var(--text-muted);margin-top:10px;
                      padding-top:10px;border-top:1px solid var(--border);">
            📌 押金在车辆归还确认后原路退回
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
