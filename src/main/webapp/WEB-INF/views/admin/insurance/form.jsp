<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>${insurance != null ? '编辑保险' : '录入保险'} - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="insurance"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">${insurance != null ? '编辑保险信息' : '录入保险信息'}</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/insurance/list" class="btn btn-ghost btn-sm">← 返回列表</a>
      </div>
    </div>

    <div class="page-content" style="max-width:680px;">
      <div class="card">
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/admin/insurance/${insurance != null ? 'update' : 'save'}"
                method="post">
            <c:if test="${insurance != null}">
              <input type="hidden" name="id" value="${insurance.id}">
            </c:if>

            <div class="form-group">
              <label class="form-label">关联车辆 *</label>
              <select name="carId" class="form-control" required>
                <option value="">— 请选择车辆 —</option>
                <c:forEach var="car" items="${cars}">
                  <option value="${car.id}"
                    ${insurance != null && insurance.carId == car.id ? 'selected' : ''}>
                    ${car.carNo} · ${car.brand} ${car.model}
                  </option>
                </c:forEach>
              </select>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">保险类型 *</label>
                <select name="insuranceType" class="form-control" required>
                  <c:set var="cur" value="${insurance != null ? insurance.insuranceType : ''}"/>
                  <option value="交强险"     ${cur=='交强险'     ?'selected':''}>交强险</option>
                  <option value="商业险"     ${cur=='商业险'     ?'selected':''}>商业险</option>
                  <option value="第三者责任险" ${cur=='第三者责任险'?'selected':''}>第三者责任险</option>
                  <option value="车损险"     ${cur=='车损险'     ?'selected':''}>车损险</option>
                  <option value="全险"       ${cur=='全险'       ?'selected':''}>全险（综合）</option>
                </select>
              </div>
              <div class="form-group">
                <label class="form-label">保险公司 *</label>
                <input type="text" name="company" class="form-control"
                       placeholder="如：平安保险" required
                       value="${insurance != null ? insurance.company : ''}">
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">保单号 *</label>
                <input type="text" name="policyNo" class="form-control"
                       placeholder="保单编号" required
                       value="${insurance != null ? insurance.policyNo : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">保险金额（元）*</label>
                <input type="number" name="amount" class="form-control"
                       placeholder="0.00" step="0.01" min="0" required
                       value="${insurance != null ? insurance.amount : ''}">
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">生效日期 *</label>
                <input type="date" name="startDate" class="form-control" required
                       value="${insurance != null ? insurance.startDate : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">到期日期 *</label>
                <input type="date" name="endDate" class="form-control" required
                       value="${insurance != null ? insurance.endDate : ''}">
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">状态</label>
                <select name="status" class="form-control">
                  <option value="1" ${(insurance == null || insurance.status == 1) ? 'selected' : ''}>有效</option>
                  <option value="0" ${(insurance != null && insurance.status == 0) ? 'selected' : ''}>已过期</option>
                </select>
              </div>
              <div class="form-group">
                <label class="form-label">提前提醒天数</label>
                <input type="number" name="remindDays" class="form-control"
                       placeholder="30" min="1" max="365"
                       value="${insurance != null ? insurance.remindDays : '30'}">
                <div class="form-hint">到期前多少天发出提醒</div>
              </div>
            </div>

            <div class="form-group">
              <label class="form-label">备注</label>
              <textarea name="remark" class="form-control"
                        placeholder="其他说明（选填）">${insurance != null ? insurance.remark : ''}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
              <button type="submit" class="btn btn-primary">
                ${insurance != null ? '💾 保存修改' : '➕ 录入保险'}
              </button>
              <a href="${pageContext.request.contextPath}/admin/insurance/list" class="btn btn-ghost">取消</a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
