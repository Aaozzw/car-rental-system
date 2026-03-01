<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>${car != null ? '编辑车辆' : '添加车辆'} - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="car"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">${car != null ? '编辑车辆' : '添加车辆'}</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/car/list" class="btn btn-ghost btn-sm">← 返回列表</a>
      </div>
    </div>

    <div class="page-content" style="max-width:760px;">
      <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger" data-auto-close>❌ ${errorMsg}</div>
      </c:if>

      <div class="card">
        <div class="card-header">
          <span class="card-title">${car != null ? '编辑车辆信息' : '录入新车辆'}</span>
        </div>
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/admin/car/${car != null ? 'update' : 'save'}"
                method="post">
            <c:if test="${car != null}">
              <input type="hidden" name="id" value="${car.id}">
            </c:if>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">车牌号 *</label>
                <input type="text" name="carNo" class="form-control"
                       placeholder="如：京A12345" required
                       value="${car != null ? car.carNo : ''}"
                       ${car != null ? 'readonly' : ''}>
                <c:if test="${car != null}">
                  <div class="form-hint">车牌号不可修改</div>
                </c:if>
              </div>
              <div class="form-group">
                <label class="form-label">状态 *</label>
                <select name="status" class="form-control" required>
                  <option value="1" ${(car == null || car.status == 1) ? 'selected' : ''}>可租赁</option>
                  <option value="0" ${(car != null && car.status == 0) ? 'selected' : ''}>维修中</option>
                  <option value="2" ${(car != null && car.status == 2) ? 'selected' : ''}>已租出</option>
                </select>
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">品牌 *</label>
                <input type="text" name="brand" class="form-control"
                       placeholder="如：丰田" required
                       value="${car != null ? car.brand : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">型号 *</label>
                <input type="text" name="model" class="form-control"
                       placeholder="如：凯美瑞" required
                       value="${car != null ? car.model : ''}">
              </div>
            </div>

            <div class="form-row col-3">
              <div class="form-group">
                <label class="form-label">颜色</label>
                <input type="text" name="color" class="form-control"
                       placeholder="如：白色"
                       value="${car != null ? car.color : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">出厂年份</label>
                <input type="number" name="year" class="form-control"
                       placeholder="如：2023" min="2000" max="2030"
                       value="${car != null ? car.year : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">座位数 *</label>
                <select name="seats" class="form-control" required>
                  <c:forEach begin="2" end="9" var="s">
                    <option value="${s}" ${(car != null && car.seats == s) ? 'selected' : (car == null && s == 5) ? 'selected' : ''}>${s}座</option>
                  </c:forEach>
                </select>
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">燃油类型</label>
                <select name="fuelType" class="form-control">
                  <option value="汽油"     ${(car != null && car.fuelType=='汽油')     ? 'selected' : ''}>汽油</option>
                  <option value="柴油"     ${(car != null && car.fuelType=='柴油')     ? 'selected' : ''}>柴油</option>
                  <option value="纯电动"   ${(car != null && car.fuelType=='纯电动')   ? 'selected' : ''}>纯电动</option>
                  <option value="混合动力" ${(car != null && car.fuelType=='混合动力') ? 'selected' : ''}>混合动力</option>
                </select>
              </div>
              <div class="form-group">
                <label class="form-label">变速箱</label>
                <select name="transmission" class="form-control">
                  <option value="自动" ${(car != null && car.transmission=='自动') ? 'selected' : ''}>自动</option>
                  <option value="手动" ${(car != null && car.transmission=='手动') ? 'selected' : ''}>手动</option>
                </select>
              </div>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">日租金（元）*</label>
                <input type="number" name="dailyPrice" class="form-control"
                       placeholder="0.00" step="0.01" min="0" required
                       value="${car != null ? car.dailyPrice : ''}">
              </div>
              <div class="form-group">
                <label class="form-label">押金（元）*</label>
                <input type="number" name="deposit" class="form-control"
                       placeholder="0.00" step="0.01" min="0" required
                       value="${car != null ? car.deposit : '0'}">
              </div>
            </div>

            <div class="form-group">
              <label class="form-label">里程数（公里）</label>
              <input type="number" name="mileage" class="form-control"
                     placeholder="0" min="0"
                     value="${car != null ? car.mileage : '0'}">
            </div>

            <div class="form-group">
              <label class="form-label">车辆图片URL</label>
              <input type="text" name="imageUrl" class="form-control"
                     placeholder="图片链接（选填）"
                     value="${car != null ? car.imageUrl : ''}">
            </div>

            <div class="form-group">
              <label class="form-label">车辆描述</label>
              <textarea name="description" class="form-control"
                        placeholder="车辆特点、配置说明等（选填）">${car != null ? car.description : ''}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
              <button type="submit" class="btn btn-primary">
                ${car != null ? '💾 保存修改' : '➕ 添加车辆'}
              </button>
              <a href="${pageContext.request.contextPath}/admin/car/list" class="btn btn-ghost">取消</a>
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
