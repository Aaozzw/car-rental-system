<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>录入违章 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="violation"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">录入违章记录</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/violation/list" class="btn btn-ghost btn-sm">← 返回列表</a>
      </div>
    </div>

    <div class="page-content" style="max-width:680px;">
      <div class="card">
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/admin/violation/save" method="post">

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">违章车辆 *</label>
                <select name="carId" class="form-control" required>
                  <option value="">— 请选择车辆 —</option>
                  <c:forEach var="car" items="${cars}">
                    <option value="${car.id}">${car.carNo} · ${car.brand} ${car.model}</option>
                  </c:forEach>
                </select>
              </div>
              <div class="form-group">
                <label class="form-label">违章日期 *</label>
                <input type="date" name="violationDate" class="form-control" required>
              </div>
            </div>

            <div class="form-group">
              <label class="form-label">违章地点 *</label>
              <input type="text" name="location" class="form-control"
                     placeholder="如：北京市朝阳区建国路100号" required>
            </div>

            <div class="form-group">
              <label class="form-label">违章内容 *</label>
              <textarea name="description" class="form-control" required
                        placeholder="如：超速行驶（超过规定时速20%以上）"></textarea>
            </div>

            <div class="form-row col-2">
              <div class="form-group">
                <label class="form-label">罚款金额（元）</label>
                <input type="number" name="fineAmount" class="form-control"
                       placeholder="0" step="0.01" min="0" value="0">
              </div>
              <div class="form-group">
                <label class="form-label">扣分数</label>
                <input type="number" name="deductPoints" class="form-control"
                       placeholder="0" min="0" max="12" value="0">
              </div>
            </div>

            <div class="form-group">
              <label class="form-label">备注</label>
              <textarea name="remark" class="form-control"
                        placeholder="其他补充说明（选填）"></textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
              <button type="submit" class="btn btn-primary">➕ 录入违章</button>
              <a href="${pageContext.request.contextPath}/admin/violation/list" class="btn btn-ghost">取消</a>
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
