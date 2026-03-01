<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>违章管理 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="violation"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">违章记录管理</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/violation/add" class="btn btn-primary btn-sm">+ 录入违章</a>
      </div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>

      <%-- 快速筛选 --%>
      <div style="display:flex;gap:6px;margin-bottom:14px;">
        <a href="?payStatus="  class="btn btn-sm ${empty param.payStatus  ?'btn-primary':'btn-ghost'}">全部</a>
        <a href="?payStatus=0" class="btn btn-sm ${param.payStatus=='0'   ?'btn-primary':'btn-ghost'}">⚠️ 未处理</a>
        <a href="?payStatus=1" class="btn btn-sm ${param.payStatus=='1'   ?'btn-primary':'btn-ghost'}">✅ 已处理</a>
      </div>

      <div class="card">
        <div class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>车辆</th>
                <th>责任用户</th>
                <th>违章日期</th>
                <th>违章地点</th>
                <th>违章内容</th>
                <th>罚款金额</th>
                <th>扣分</th>
                <th>处理状态</th>
                <th>操作</th>
              </tr>
            </thead>
            <tbody>
              <c:choose>
                <c:when test="${not empty violations}">
                  <c:forEach var="v" items="${violations}">
                    <tr>
                      <td>
                        <div class="td-primary">${v.car.brand} ${v.car.model}</div>
                        <div class="mono" style="font-size:.75rem;color:var(--accent);">${v.car.carNo}</div>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${v.user != null}">${v.user.realName}</c:when>
                          <c:otherwise><span style="color:var(--text-muted);">未指定</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td style="font-size:.82rem;">
                        <fmt:formatDate value="${v.violationDate}" pattern="yyyy-MM-dd"/>
                      </td>
                      <td style="max-width:140px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"
                          title="${v.location}">${v.location}</td>
                      <td style="max-width:180px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"
                          title="${v.description}">${v.description}</td>
                      <td class="mono" style="color:var(--danger);font-weight:700;">
                        <fmt:formatNumber value="${v.fineAmount}" pattern="¥#,##0"/>
                      </td>
                      <td>
                        <c:if test="${v.deductPoints > 0}">
                          <span class="badge badge-danger">${v.deductPoints} 分</span>
                        </c:if>
                        <c:if test="${v.deductPoints == 0}">
                          <span style="color:var(--text-muted);">—</span>
                        </c:if>
                      </td>
                      <td>
                        <c:choose>
                          <c:when test="${v.payStatus == 1}">
                            <span class="badge badge-success">已处理</span>
                          </c:when>
                          <c:otherwise>
                            <span class="badge badge-warning">未处理</span>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td>
                        <div style="display:flex;gap:5px;">
                          <c:if test="${v.payStatus == 0}">
                            <a href="${pageContext.request.contextPath}/admin/violation/handle/${v.id}"
                               onclick="return confirm('标记该违章为已处理？')"
                               class="btn btn-success btn-sm">✓ 处理</a>
                          </c:if>
                          <span style="color:var(--text-muted);font-size:.78rem;padding:5px 0;">
                            <fmt:formatDate value="${v.createdAt}" pattern="MM/dd"/>
                          </span>
                        </div>
                      </td>
                    </tr>
                  </c:forEach>
                </c:when>
                <c:otherwise>
                  <tr>
                    <td colspan="9" style="text-align:center;padding:40px;color:var(--text-muted);">
                      暂无违章记录
                    </td>
                  </tr>
                </c:otherwise>
              </c:choose>
            </tbody>
          </table>
        </div>

        <c:if test="${pageInfo.pages > 1}">
          <div class="pagination" style="padding:16px;">
            <a href="?page=${pageInfo.pageNum-1}&payStatus=${param.payStatus}"
               class="page-link ${pageInfo.hasPreviousPage?'':'disabled'}">‹</a>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
              <a href="?page=${i}&payStatus=${param.payStatus}"
                 class="page-link ${pageInfo.pageNum==i?'active':''}">${i}</a>
            </c:forEach>
            <a href="?page=${pageInfo.pageNum+1}&payStatus=${param.payStatus}"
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
