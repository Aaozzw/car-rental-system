<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>注册 - 车享租车</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="auth-page">
  <div class="auth-bg-deco"></div>
  <div class="auth-bg-deco-2"></div>

  <div class="auth-card" style="max-width:500px;">
    <div class="auth-logo">
      <div class="icon-wrap">🚗</div>
      <h1>创建账号</h1>
      <p>加入车享租车，开始您的驾享之旅</p>
    </div>

    <%-- 错误提示 --%>
    <c:if test="${not empty errorMsg}">
      <div class="alert alert-danger" data-auto-close>${errorMsg}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/user/register" method="post"
          onsubmit="return validateRegForm()">
      <div class="form-row col-2">
        <div class="form-group">
          <label class="form-label">用户名 *</label>
          <input type="text" name="username" class="form-control"
                 placeholder="4-20位字母数字" required
                 value="${param.username}">
        </div>
        <div class="form-group">
          <label class="form-label">真实姓名 *</label>
          <input type="text" name="realName" class="form-control"
                 placeholder="请输入真实姓名" required
                 value="${param.realName}">
        </div>
      </div>

      <div class="form-row col-2">
        <div class="form-group">
          <label class="form-label">密码 *</label>
          <input type="password" name="password" id="password" class="form-control"
                 placeholder="至少6位" required>
        </div>
        <div class="form-group">
          <label class="form-label">确认密码 *</label>
          <input type="password" name="confirmPassword" id="confirmPassword" class="form-control"
                 placeholder="再次输入密码" required>
        </div>
      </div>

      <div class="form-row col-2">
        <div class="form-group">
          <label class="form-label">手机号 *</label>
          <input type="tel" name="phone" class="form-control"
                 placeholder="11位手机号" required
                 value="${param.phone}">
        </div>
        <div class="form-group">
          <label class="form-label">邮箱</label>
          <input type="email" name="email" class="form-control"
                 placeholder="选填" value="${param.email}">
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">身份证号 *</label>
        <input type="text" name="idCard" class="form-control"
               placeholder="18位身份证号码" required maxlength="18"
               value="${param.idCard}">
        <div class="form-hint">用于实名认证，信息安全加密存储</div>
      </div>

      <div id="formError" class="form-error" style="display:none;margin-bottom:12px;"></div>

      <button type="submit" class="btn btn-primary btn-block btn-lg">
        立即注册
      </button>
    </form>

    <div class="auth-divider"></div>
    <div class="auth-footer">
      已有账号？
      <a href="${pageContext.request.contextPath}/user/login">立即登录</a>
      &nbsp;·&nbsp;
      <a href="${pageContext.request.contextPath}/">返回首页</a>
    </div>
  </div>
</div>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
<script>
function validateRegForm() {
  const pwd  = document.getElementById('password').value;
  const pwd2 = document.getElementById('confirmPassword').value;
  const errEl = document.getElementById('formError');
  if (pwd.length < 6) {
    errEl.textContent = '密码至少6位'; errEl.style.display = 'block'; return false;
  }
  if (pwd !== pwd2) {
    errEl.textContent = '两次密码不一致'; errEl.style.display = 'block'; return false;
  }
  errEl.style.display = 'none';
  return true;
}
</script>
</body>
</html>
