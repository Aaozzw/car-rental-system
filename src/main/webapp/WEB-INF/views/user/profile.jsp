<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>个人中心 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/common/header.jsp" %>

<main style="max-width:800px;margin:0 auto;padding:32px 40px;">
  <div class="page-title" style="margin-bottom:24px;">个人中心</div>

  <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>
  <c:if test="${not empty errorMsg}">  <div class="alert alert-danger"  data-auto-close>❌ ${errorMsg}</div></c:if>

  <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;">
    <%-- 基本信息 --%>
    <div class="card">
      <div class="card-header"><span class="card-title">基本信息</span></div>
      <div class="card-body">
        <form action="${pageContext.request.contextPath}/user/profile/update" method="post">
          <div class="form-group">
            <label class="form-label">用户名</label>
            <input type="text" class="form-control" value="${user.username}" readonly
                   style="opacity:.6;cursor:not-allowed;">
          </div>
          <div class="form-group">
            <label class="form-label">真实姓名</label>
            <input type="text" name="realName" class="form-control"
                   value="${user.realName}" required>
          </div>
          <div class="form-group">
            <label class="form-label">手机号</label>
            <input type="tel" name="phone" class="form-control"
                   value="${user.phone}" required>
          </div>
          <div class="form-group">
            <label class="form-label">邮箱</label>
            <input type="email" name="email" class="form-control"
                   value="${user.email}">
          </div>
          <div class="form-group">
            <label class="form-label">身份证号</label>
            <input type="text" class="form-control" value="${user.idCard}" readonly
                   style="opacity:.6;cursor:not-allowed;">
          </div>
          <button type="submit" class="btn btn-primary">保存修改</button>
        </form>
      </div>
    </div>

    <%-- 修改密码 --%>
    <div class="card">
      <div class="card-header"><span class="card-title">修改密码</span></div>
      <div class="card-body">
        <form action="${pageContext.request.contextPath}/user/profile/changePwd" method="post"
              onsubmit="return checkPwd()">
          <div class="form-group">
            <label class="form-label">当前密码</label>
            <input type="password" name="oldPassword" class="form-control"
                   placeholder="输入当前密码" required>
          </div>
          <div class="form-group">
            <label class="form-label">新密码</label>
            <input type="password" name="newPassword" id="np" class="form-control"
                   placeholder="至少6位" required>
          </div>
          <div class="form-group">
            <label class="form-label">确认新密码</label>
            <input type="password" name="confirmPassword" id="cp" class="form-control"
                   placeholder="再次输入新密码" required>
          </div>
          <div id="pwdErr" class="form-error" style="display:none;margin-bottom:12px;"></div>
          <button type="submit" class="btn btn-primary">修改密码</button>
        </form>
      </div>
    </div>
  </div>

  <%-- 快捷入口 --%>
  <div class="card" style="margin-top:20px;">
    <div class="card-header"><span class="card-title">快捷操作</span></div>
    <div class="card-body" style="display:flex;gap:12px;flex-wrap:wrap;">
      <a href="${pageContext.request.contextPath}/car/list"  class="btn btn-secondary">🚗 去租车</a>
      <a href="${pageContext.request.contextPath}/order/my"  class="btn btn-secondary">📋 我的订单</a>
      <a href="${pageContext.request.contextPath}/user/logout" class="btn btn-ghost">🚪 退出登录</a>
    </div>
  </div>
</main>

<%@ include file="/WEB-INF/views/common/footer.jsp" %>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
<script>
function checkPwd() {
  const np = document.getElementById('np').value;
  const cp = document.getElementById('cp').value;
  const e  = document.getElementById('pwdErr');
  if (np !== cp) { e.textContent='两次密码不一致'; e.style.display='block'; return false; }
  if (np.length < 6) { e.textContent='新密码至少6位'; e.style.display='block'; return false; }
  e.style.display = 'none'; return true;
}
</script>
</body>
</html>
