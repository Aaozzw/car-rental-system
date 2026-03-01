<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>订单详情 #${order.orderNo} - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="order"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">订单详情</div>
      <div class="topbar-actions">
        <a href="${pageContext.request.contextPath}/admin/order/list" class="btn btn-ghost btn-sm">← 返回列表</a>

        <%-- 操作按钮根据状态动态显示 --%>
        <c:if test="${order.orderStatus == 0}">
          <a href="${pageContext.request.contextPath}/admin/order/confirm/${order.id}"
             class="btn btn-success btn-sm"
             onclick="return confirm('确认审核通过该订单？')">✓ 审核通过</a>
          <a href="${pageContext.request.contextPath}/admin/order/cancel/${order.id}"
             class="btn btn-danger btn-sm"
             onclick="return confirm('确认取消该订单？')">✕ 取消订单</a>
        </c:if>
        <c:if test="${order.orderStatus == 2}">
          <a href="${pageContext.request.contextPath}/admin/order/return/${order.id}"
             class="btn btn-primary btn-sm"
             onclick="return confirm('确认执行还车操作？')">🏁 确认还车</a>
        </c:if>
      </div>
    </div>

    <div class="page-content">
      <c:if test="${not empty successMsg}"><div class="alert alert-success" data-auto-close>✅ ${successMsg}</div></c:if>
      <c:if test="${not empty errorMsg}">  <div class="alert alert-danger"  data-auto-close>❌ ${errorMsg}</div></c:if>

      <%-- 顶部状态条 --%>
      <div class="card" style="margin-bottom:20px;">
        <div class="card-body" style="padding:16px 24px;">
          <div style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;">
            <div>
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">订单编号</div>
              <div class="mono" style="font-size:1rem;font-weight:700;letter-spacing:.5px;">${order.orderNo}</div>
            </div>
            <div style="display:flex;align-items:center;gap:20px;flex-wrap:wrap;">
              <div style="text-align:center;">
                <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">下单时间</div>
                <div style="font-size:.85rem;">
                  <fmt:formatDate value="${order.createdAt}" pattern="yyyy-MM-dd HH:mm"/>
                </div>
              </div>
              <div style="text-align:center;">
                <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">支付状态</div>
                <c:choose>
                  <c:when test="${order.payStatus == 0}"><span class="badge badge-warning">未支付</span></c:when>
                  <c:when test="${order.payStatus == 1}"><span class="badge badge-success">已支付</span></c:when>
                  <c:otherwise>                          <span class="badge badge-gray">已退款</span></c:otherwise>
                </c:choose>
              </div>
              <div style="text-align:center;">
                <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:4px;">订单状态</div>
                <c:choose>
                  <c:when test="${order.orderStatus == 0}"><span class="badge badge-warning" style="font-size:.8rem;padding:5px 12px;">⏳ 待审核</span></c:when>
                  <c:when test="${order.orderStatus == 1}"><span class="badge badge-info"    style="font-size:.8rem;padding:5px 12px;">✅ 已确认</span></c:when>
                  <c:when test="${order.orderStatus == 2}"><span class="badge badge-orange"  style="font-size:.8rem;padding:5px 12px;">🚗 租赁中</span></c:when>
                  <c:when test="${order.orderStatus == 3}"><span class="badge badge-success" style="font-size:.8rem;padding:5px 12px;">🏁 已归还</span></c:when>
                  <c:otherwise>                          <span class="badge badge-gray"     style="font-size:.8rem;padding:5px 12px;">❌ 已取消</span></c:otherwise>
                </c:choose>
              </div>
            </div>
          </div>

          <%-- 进度步骤条 --%>
          <div style="margin-top:20px;padding-top:20px;border-top:1px solid var(--border);">
            <div style="display:flex;align-items:center;justify-content:center;gap:0;max-width:600px;margin:0 auto;">
              <c:set var="s" value="${order.orderStatus}"/>
              <c:forEach items="${[['提交下单','0'],['审核确认','1'],['租赁中','2'],['已归还','3']]}" var="step" varStatus="vs">
                <c:set var="done"   value="${s >= step[1].intValue() && s != 4}"/>
                <c:set var="active" value="${s == step[1].intValue() && s != 4}"/>
                <div style="display:flex;flex-direction:column;align-items:center;flex:1;position:relative;">
                  <div style="width:28px;height:28px;border-radius:50%;
                               background:${done ? 'var(--accent)' : 'var(--bg-hover)'};
                               border:2px solid ${active ? 'var(--accent)' : done ? 'var(--accent)' : 'var(--border)'};
                               display:flex;align-items:center;justify-content:center;
                               font-size:.7rem;font-weight:700;
                               color:${done ? '#fff' : 'var(--text-muted)'};
                               position:relative;z-index:1;">
                    ${done ? '✓' : vs.index + 1}
                  </div>
                  <div style="font-size:.72rem;margin-top:5px;
                               color:${active ? 'var(--accent)' : done ? 'var(--text-secondary)' : 'var(--text-muted)'};">
                    ${step[0]}
                  </div>
                  <c:if test="${!vs.last}">
                    <div style="position:absolute;top:13px;left:50%;width:100%;height:2px;
                                 background:${done && s > step[1].intValue() ? 'var(--accent)' : 'var(--border)'};
                                 z-index:0;"></div>
                  </c:if>
                </div>
              </c:forEach>
            </div>
          </div>
        </div>
      </div>

      <%-- 主体：三列布局 --%>
      <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;margin-bottom:16px;">

        <%-- 用户信息 --%>
        <div class="card">
          <div class="card-header">
            <span class="card-title">👤 租用用户</span>
            <a href="${pageContext.request.contextPath}/admin/user/list?username=${order.user.username}"
               class="btn btn-ghost btn-sm">查看用户</a>
          </div>
          <div class="card-body">
            <div style="display:flex;flex-direction:column;gap:12px;">
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">真实姓名</div>
                <div style="font-weight:600;">${order.user.realName}</div>
              </div>
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">用户名</div>
                <div class="mono">${order.user.username}</div>
              </div>
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">手机号</div>
                <div class="mono">${order.user.phone}</div>
              </div>
            </div>
          </div>
        </div>

        <%-- 车辆信息 --%>
        <div class="card">
          <div class="card-header">
            <span class="card-title">🚗 租用车辆</span>
            <a href="${pageContext.request.contextPath}/admin/car/edit/${order.car.id}"
               class="btn btn-ghost btn-sm">查看车辆</a>
          </div>
          <div class="card-body">
            <div style="display:flex;flex-direction:column;gap:12px;">
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">车辆</div>
                <div style="font-weight:700;">${order.car.brand} ${order.car.model}</div>
              </div>
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">车牌号</div>
                <div class="mono" style="font-size:1rem;font-weight:700;color:var(--accent);">${order.car.carNo}</div>
              </div>
              <div>
                <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:3px;">下单时日租金</div>
                <div class="mono">
                  <fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0.00"/> / 天
                </div>
              </div>
            </div>
          </div>
        </div>

        <%-- 费用信息 --%>
        <div class="card">
          <div class="card-header"><span class="card-title">💰 费用明细</span></div>
          <div class="card-body">
            <div style="display:flex;flex-direction:column;gap:10px;">
              <div style="display:flex;justify-content:space-between;font-size:.85rem;">
                <span style="color:var(--text-secondary);">日租金</span>
                <span class="mono"><fmt:formatNumber value="${order.dailyPrice}" pattern="¥#,##0.00"/></span>
              </div>
              <div style="display:flex;justify-content:space-between;font-size:.85rem;">
                <span style="color:var(--text-secondary);">租赁天数</span>
                <span class="mono">${order.days} 天</span>
              </div>
              <div style="display:flex;justify-content:space-between;font-size:.85rem;">
                <span style="color:var(--text-secondary);">押金</span>
                <span class="mono"><fmt:formatNumber value="${order.deposit}" pattern="¥#,##0.00"/></span>
              </div>
              <div style="height:1px;background:var(--border);margin:4px 0;"></div>
              <div style="display:flex;justify-content:space-between;">
                <span style="font-weight:700;">应付总额</span>
                <span class="mono text-accent" style="font-size:1.15rem;font-weight:800;">
                  <fmt:formatNumber value="${order.totalAmount}" pattern="¥#,##0.00"/>
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <%-- 租期信息 --%>
      <div class="card" style="margin-bottom:16px;">
        <div class="card-header"><span class="card-title">📅 租期信息</span></div>
        <div class="card-body">
          <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:16px;">
            <div style="background:var(--bg-hover);border-radius:10px;padding:14px;">
              <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:5px;">开始日期</div>
              <div style="font-weight:700;font-family:var(--font-mono);">
                <fmt:formatDate value="${order.startDate}" pattern="yyyy-MM-dd"/>
              </div>
            </div>
            <div style="background:var(--bg-hover);border-radius:10px;padding:14px;">
              <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:5px;">预计归还</div>
              <div style="font-weight:700;font-family:var(--font-mono);">
                <fmt:formatDate value="${order.endDate}" pattern="yyyy-MM-dd"/>
              </div>
            </div>
            <div style="background:var(--bg-hover);border-radius:10px;padding:14px;">
              <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:5px;">实际归还</div>
              <div style="font-weight:700;font-family:var(--font-mono);">
                <c:choose>
                  <c:when test="${order.actualReturnDate != null}">
                    <fmt:formatDate value="${order.actualReturnDate}" pattern="yyyy-MM-dd"/>
                  </c:when>
                  <c:otherwise><span style="color:var(--text-muted);">尚未归还</span></c:otherwise>
                </c:choose>
              </div>
            </div>
            <div style="background:var(--bg-hover);border-radius:10px;padding:14px;">
              <div style="font-size:.7rem;color:var(--text-muted);margin-bottom:5px;">租赁天数</div>
              <div style="font-weight:800;font-size:1.3rem;font-family:var(--font-mono);color:var(--accent);">
                ${order.days}<small style="font-size:.8rem;font-weight:400;color:var(--text-muted);"> 天</small>
              </div>
            </div>
          </div>

          <c:if test="${not empty order.remark}">
            <div style="margin-top:16px;padding-top:16px;border-top:1px solid var(--border);">
              <div style="font-size:.72rem;color:var(--text-muted);margin-bottom:6px;">备注</div>
              <div style="font-size:.88rem;color:var(--text-secondary);">${order.remark}</div>
            </div>
          </c:if>
        </div>
      </div>

    </div>
  </div>
</div>

<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
</body>
</html>
