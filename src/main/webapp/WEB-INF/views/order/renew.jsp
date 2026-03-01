<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>续租申请 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<c:set var="currentMenu" value="orders"/>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:640px;margin:0 auto;padding:32px 40px;">
  <div style="margin-bottom:20px;">
    <a href="${pageContext.request.contextPath}/order/detail/${order.id}"
       style="color:var(--text-muted);font-size:.85rem;">← 返回订单详情</a>
  </div>

  <div class="page-title" style="margin-bottom:6px;">申请续租</div>
  <div class="page-subtitle" style="margin-bottom:24px;">延长归还日期，费用自动重新计算</div>

  <c:if test="${not empty errorMsg}"><div class="alert alert-danger" data-auto-close>❌ ${errorMsg}</div></c:if>

  <%-- 当前订单概要 --%>
  <div class="card" style="margin-bottom:20px;">
    <div class="card-body">
      <div style="display:flex;gap:14px;align-items:center;">
        <div style="width:52px;height:52px;background:var(--bg-hover);border-radius:10px;
                    display:flex;align-items:center;justify-content:center;font-size:26px;flex-shrink:0;">🚗</div>
        <div style="flex:1;">
          <div style="font-weight:700;">${order.car.brand} ${order.car.model}</div>
          <div class="mono" style="font-size:.82rem;color:var(--accent);">${order.car.carNo}</div>
        </div>
        <div style="text-align:right;">
          <div style="font-size:.72rem;color:var(--text-muted);">日租金</div>
          <div class="mono text-accent" style="font-weight:700;">
            <fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0"/> / 天
          </div>
        </div>
      </div>

      <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px;margin-top:14px;
                  padding-top:14px;border-top:1px solid var(--border);">
        <div style="background:var(--bg-hover);border-radius:8px;padding:10px;text-align:center;">
          <div style="font-size:.68rem;color:var(--text-muted);margin-bottom:3px;">当前开始</div>
          <div class="mono" style="font-size:.85rem;font-weight:600;">
            <fmt:formatDate value="${order.startDate}" pattern="MM/dd"/>
          </div>
        </div>
        <div style="background:var(--bg-hover);border-radius:8px;padding:10px;text-align:center;">
          <div style="font-size:.68rem;color:var(--text-muted);margin-bottom:3px;">当前结束</div>
          <div class="mono" style="font-size:.85rem;font-weight:600;color:var(--warning);">
            <fmt:formatDate value="${order.endDate}" pattern="MM/dd"/>
          </div>
        </div>
        <div style="background:var(--bg-hover);border-radius:8px;padding:10px;text-align:center;">
          <div style="font-size:.68rem;color:var(--text-muted);margin-bottom:3px;">已租天数</div>
          <div class="mono" style="font-size:.85rem;font-weight:600;color:var(--accent);">
            ${order.days} 天
          </div>
        </div>
      </div>
    </div>
  </div>

  <%-- 续租表单 --%>
  <div class="card">
    <div class="card-header"><span class="card-title">选择新的归还日期</span></div>
    <div class="card-body">
      <form action="${pageContext.request.contextPath}/order/renew/${order.id}"
            method="post" onsubmit="return validateRenew()">

        <div class="form-group">
          <label class="form-label">新的归还日期 *</label>
          <input type="date" name="newEndDate" id="newEndDate"
                 class="form-control"
                 min="<fmt:formatDate value='${order.endDate}' pattern='yyyy-MM-dd'/>"
                 required
                 onchange="calcRenew()">
          <div class="form-hint">
            必须晚于当前归还日期
            （<fmt:formatDate value="${order.endDate}" pattern="yyyy-MM-dd"/>）
          </div>
        </div>

        <%-- 费用预览 --%>
        <div id="renewPreview" style="display:none;background:var(--bg-hover);border:1px solid var(--border);
                                       border-radius:var(--radius);padding:14px 16px;margin-bottom:18px;">
          <div style="font-size:.75rem;font-weight:700;text-transform:uppercase;letter-spacing:.5px;
                      color:var(--text-muted);margin-bottom:10px;">费用预览</div>
          <div style="display:flex;flex-direction:column;gap:8px;font-size:.85rem;">
            <div style="display:flex;justify-content:space-between;">
              <span style="color:var(--text-secondary);">原始租期</span>
              <span class="mono">${order.days} 天</span>
            </div>
            <div style="display:flex;justify-content:space-between;">
              <span style="color:var(--text-secondary);">续租后总天数</span>
              <span id="newDays" class="mono" style="color:var(--accent);font-weight:700;">-- 天</span>
            </div>
            <div style="display:flex;justify-content:space-between;">
              <span style="color:var(--text-secondary);">日租金</span>
              <span class="mono"><fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0"/></span>
            </div>
            <div style="height:1px;background:var(--border);margin:2px 0;"></div>
            <div style="display:flex;justify-content:space-between;">
              <span style="font-weight:700;">续租后总费用</span>
              <span id="newTotal" class="mono text-accent" style="font-size:1.1rem;font-weight:800;">-- 元</span>
            </div>
            <div style="font-size:.72rem;color:var(--text-muted);">
              （当前已支付：<fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>，差额需补缴）
            </div>
          </div>
        </div>

        <div id="renewErr" class="form-error" style="display:none;margin-bottom:12px;"></div>

        <div style="display:flex;gap:12px;">
          <button type="submit" class="btn btn-primary btn-lg">确认续租</button>
          <a href="${pageContext.request.contextPath}/order/detail/${order.id}"
             class="btn btn-ghost btn-lg">取消</a>
        </div>
      </form>
    </div>
  </div>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
<script>
  const dailyPrice   = ${order.dailyPrice};
  const startDateStr = '<fmt:formatDate value="${order.startDate}" pattern="yyyy-MM-dd"/>';
  const oldEndStr    = '<fmt:formatDate value="${order.endDate}"   pattern="yyyy-MM-dd"/>';

  function calcRenew() {
    const newEndStr = document.getElementById('newEndDate').value;
    const preview   = document.getElementById('renewPreview');
    if (!newEndStr) { preview.style.display = 'none'; return; }

    const start  = new Date(startDateStr);
    const newEnd = new Date(newEndStr);
    const days   = Math.ceil((newEnd - start) / 86400000);

    if (days <= ${order.days}) {
      preview.style.display = 'none'; return;
    }

    const total = days * dailyPrice;
    document.getElementById('newDays').textContent  = days + ' 天';
    document.getElementById('newTotal').textContent = '¥ ' + total.toFixed(2);
    preview.style.display = 'block';
  }

  function validateRenew() {
    const newEnd = document.getElementById('newEndDate').value;
    const err    = document.getElementById('renewErr');
    if (!newEnd || new Date(newEnd) <= new Date(oldEndStr)) {
      err.textContent = '新归还日期必须晚于当前归还日期';
      err.style.display = 'block';
      return false;
    }
    err.style.display = 'none';
    return true;
  }
</script>
</body>
</html>
