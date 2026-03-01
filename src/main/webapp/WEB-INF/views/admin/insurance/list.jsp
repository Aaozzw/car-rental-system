<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>保险管理 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="insurance"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">保险管理</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/insurance/add" class="btn btn-primary btn-sm">+ 录入保险</a>
      </div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>

      <%-- 即将到期提醒横幅 --%>
      <c:if test="${expiringInsuranceCount > 0}">
        <div class="alert alert-warning" style="margin-bottom:16px;">
          ⚠️ 有 <strong>${expiringInsuranceCount}</strong> 条保险将在 30 天内到期，请及时续保！
        </div>
      </c:if>

      <%-- 筛选 --%>
      <div class="card" style="margin-bottom:16px;">
        <div class="card-body" style="padding:12px 16px;">
          <form method="get" class="filter-bar">
            <select name="status" class="form-control" style="width:130px;">
              <option value="">全部状态</option>
              <option value="1" ${param.status=='1'?'selected':''}>有效</option>
              <option value="0" ${param.status=='0'?'selected':''}>已过期</option>
            </select>
            <button type="submit" class="btn btn-primary btn-sm">筛选</button>
            <a href="${pageContext.request.contextPath}/admin/insurance/list" class="btn btn-ghost btn-sm">重置</a>
          </form>
        </div>
      </div>

      <div class="card">
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>车辆</th>
                <th>保险类型</th>
                <th>保险公司</th>
                <th>保单号</th>
                <th>保额</th>
                <th>生效日期</th>
                <th>到期日期</th>
                <th>剩余天数</th>
                <th>状态</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty insurances}">
                  <c:forEach var="ins" items="${insurances}">
                    <c:set var="daysLeft" value="${ins.daysToExpire}"/>
                    <tr>
                      <td>
                        <div class="td-primary">${ins.car.brand} ${ins.car.model}</div>
                        <div class="mono" style="font-size:.75rem;color:var(--accent);">${ins.car.carNo}</div>
                      </td>
                      <td><span class="badge badge-info">${ins.insuranceType}</span></td>
                      <td>${ins.company}</td>
                      <td class="mono" style="font-size:.78rem;">${ins.policyNo}</td>
                      <td class="mono">
                        <fmt:formatNumber value="${ins.amount}" pattern="¥#,##0"/>
                      </td>
                      <td style="font-size:.82rem;">
                        <fmt:formatDate value="${ins.startDate}" pattern="yyyy-MM-dd"/>
                      </td>
                      <td style="font-size:.82rem;">
                        <fmt:formatDate value="${ins.endDate}" pattern="yyyy-MM-dd"/>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${daysLeft < 0}">
                            <span class="mono" style="color:var(--danger);font-weight:700;">已过期</span>
                          </c:when>
                          <c:when test="${daysLeft <= 30}">
                            <span class="mono" style="color:var(--warning);font-weight:700;">${daysLeft} 天</span>
                          </c:when>
                          <c:otherwise>
                            <span class="mono" style="color:var(--success);">${daysLeft} 天</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${ins.status == 1}"><span class="badge badge-success">有效</span></c:when>
                          <c:otherwise>                  <span class="badge badge-gray">已过期</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <div style="display:flex;gap:5px;">
                          <a href="${pageContext.request.contextPath}/admin/insurance/edit/${ins.id}"
                             class="btn btn-ghost btn-sm">编辑</a>
                          <a href="javascript:void(0)"
                             onclick="confirmDelete('${pageContext.request.contextPath}/admin/insurance/delete/${ins.id}','确认删除该保险记录？')"
                             class="btn btn-danger btn-sm">删除</a>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <tr>
                    <td colspan="10" style="text-align:center;padding:40px;color:var(--text-muted);">
                      暂无保险记录
                    </td>
                  </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>

        <c:if test="${pageInfo.pages > 1}">
          <div class="pagination" style="padding:16px;">
            <a href="?page=${pageInfo.pageNum-1}&status=${param.status}"
               class="page-link ${pageInfo.hasPreviousPage?'':'disabled'}">‹</a>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
              <a href="?page=${i}&status=${param.status}"
                 class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
            </c:forEach>
            <a href="?page=${pageInfo.pageNum+1}&status=${param.status}"
               class="page-link ${pageInfo.hasNextPage?'':'disabled'}">›</a>
          </div>
        </c:if>
      </div>
    </div>
  </div>
</div>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
