<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <title>数据统计 - 管理后台</title>
  <%@ include file="/WEB-INF/views/common/head-includes.jsp" %>
</head>
<body>
<div class="app-layout">
  <c:set var="currentMenu" value="stats"/>
  <%@ include file="/WEB-INF/views/common/admin-sidebar.jsp" %>

  <%-- ★ 所有 EL 值提前转成 JS 变量，script 块里不再出现 ${} ★ --%>
  <c:set var="utilRate"     value="${totalCars   > 0 ? rentedCars    * 100 / totalCars   : 0}"/>
  <c:set var="completeRate" value="${totalOrders > 0 ? returnedOrders * 100 / totalOrders : 0}"/>

  <div class="main-content">
    <div class="topbar">
      <div class="topbar-title">数据统计与报表</div>
      <div class="topbar-actions">
        <span style="font-size:.78rem;color:var(--text-muted);">数据实时统计</span>
      </div>
    </div>

    <div class="page-content">

      <%-- ① 四格汇总卡片 --%>
      <div class="stats-grid" style="margin-bottom:20px;">
        <div class="stat-card orange">
          <div class="stat-icon">💰</div>
          <div class="stat-value" style="font-size:1.4rem;">
            <fmt:formatNumber value="${totalRevenue}" pattern="¥#,##0"/>
          </div>
          <div class="stat-label">累计总收入</div>
          <div class="stat-change up">已支付订单合计</div>
        </div>
        <div class="stat-card green">
          <div class="stat-icon">📋</div>
          <div class="stat-value">${totalOrders}</div>
          <div class="stat-label">订单总数</div>
          <div class="stat-change up">租赁中 ${rentingOrders} · 已归还 ${returnedOrders}</div>
        </div>
        <div class="stat-card blue">
          <div class="stat-icon">🚗</div>
          <div class="stat-value">${totalCars}</div>
          <div class="stat-label">在库车辆</div>
          <div class="stat-change up">可用 ${availableCars} · 出租 ${rentedCars}</div>
        </div>
        <div class="stat-card red">
          <div class="stat-icon">👥</div>
          <div class="stat-value">${totalUsers}</div>
          <div class="stat-label">注册用户数</div>
          <div class="stat-change up">累计注册</div>
        </div>
      </div>

      <%-- ② 折线图 + 饼图 --%>
      <div style="display:grid;grid-template-columns:2fr 1fr;gap:16px;margin-bottom:16px;">
        <div class="card">
          <div class="card-header">
            <span class="card-title">📈 近12个月订单趋势</span>
          </div>
          <div class="card-body" style="padding:12px;">
            <div id="chartLine" style="height:280px;"></div>
          </div>
        </div>
        <div class="card">
          <div class="card-header">
            <span class="card-title">🚗 车辆状态分布</span>
          </div>
          <div class="card-body" style="padding:12px;">
            <div id="chartPie" style="height:280px;"></div>
          </div>
        </div>
      </div>

      <%-- ③ 横向柱图 + 数字明细 --%>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;">
        <div class="card">
          <div class="card-header"><span class="card-title">📊 订单状态分布</span></div>
          <div class="card-body" style="padding:12px;">
            <div id="chartBar" style="height:240px;"></div>
          </div>
        </div>

        <div class="card">
          <div class="card-header"><span class="card-title">🔢 详细数据</span></div>
          <div class="card-body">

            <%-- 车辆明细 --%>
            <div style="padding:10px 0;border-bottom:1px solid var(--border);">
              <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;
                          letter-spacing:.5px;color:var(--text-muted);margin-bottom:8px;">车辆</div>
              <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;">
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">总车辆数</span>
                  <span class="mono" style="font-weight:700;">${totalCars}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">可租赁</span>
                  <span class="mono" style="font-weight:700;color:#22c55e;">${availableCars}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">已租出</span>
                  <span class="mono" style="font-weight:700;color:var(--accent);">${rentedCars}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">维修中</span>
                  <span class="mono" style="font-weight:700;color:#ef4444;">${repairCars}</span>
                </div>
              </div>
            </div>

            <%-- 订单明细 --%>
            <div style="padding:10px 0;border-bottom:1px solid var(--border);">
              <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;
                          letter-spacing:.5px;color:var(--text-muted);margin-bottom:8px;">订单</div>
              <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;">
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">待审核</span>
                  <span class="mono" style="font-weight:700;color:#eab308;">${pendingOrders}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">租赁中</span>
                  <span class="mono" style="font-weight:700;color:var(--accent);">${rentingOrders}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">已归还</span>
                  <span class="mono" style="font-weight:700;color:#22c55e;">${returnedOrders}</span>
                </div>
                <div style="display:flex;justify-content:space-between;font-size:.83rem;">
                  <span style="color:var(--text-secondary);">已取消</span>
                  <span class="mono" style="font-weight:700;color:var(--text-muted);">${cancelOrders}</span>
                </div>
              </div>
            </div>

            <%-- 利用率进度条 --%>
            <div style="padding:10px 0;">
              <div style="font-size:.72rem;font-weight:700;text-transform:uppercase;
                          letter-spacing:.5px;color:var(--text-muted);margin-bottom:8px;">利用率</div>

              <div style="display:flex;justify-content:space-between;font-size:.83rem;margin-bottom:5px;">
                <span style="color:var(--text-secondary);">车辆出租率</span>
                <span class="mono" style="font-weight:700;color:var(--accent);">${utilRate}%</span>
              </div>
              <div style="height:7px;background:var(--bg-hover);border-radius:4px;margin-bottom:12px;">
                <%-- 用 style 标签输出宽度，避免 EL 写在 CSS 属性值里被 VSCode 报错 --%>
                <div id="barUtil" style="height:100%;background:var(--accent);border-radius:4px;"></div>
              </div>

              <div style="display:flex;justify-content:space-between;font-size:.83rem;margin-bottom:5px;">
                <span style="color:var(--text-secondary);">订单完成率</span>
                <span class="mono" style="font-weight:700;color:#22c55e;">${completeRate}%</span>
              </div>
              <div style="height:7px;background:var(--bg-hover);border-radius:4px;">
                <div id="barComplete" style="height:100%;background:#22c55e;border-radius:4px;"></div>
              </div>
              <%-- 通过 JS 赋值宽度，彻底绕开 EL 在 style 属性里的问题 --%>
              <script>
                document.getElementById('barUtil').style.width     = '<c:out value="${utilRate}" default="0"/>%';
                document.getElementById('barComplete').style.width = '<c:out value="${completeRate}" default="0"/>%';
              </script>
            </div>

          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.staticfile.org/echarts/5.4.3/echarts.min.js"></script>
<script src="${pageContext.request.contextPath}/static/js/main.js"></script>
<script>
// ★ 所有来自服务端的值，在这里统一用 JSP 输出为 JS 变量 ★
// 注意：中文字符串用 JSP 输出，但放在 HTML 注释外，仅作数值使用
var jsAvailableCars  = <c:out value="${availableCars}"  default="0"/>;
var jsRentedCars     = <c:out value="${rentedCars}"     default="0"/>;
var jsRepairCars     = <c:out value="${repairCars}"     default="0"/>;
var jsCancelOrders   = <c:out value="${cancelOrders}"   default="0"/>;
var jsReturnedOrders = <c:out value="${returnedOrders}" default="0"/>;
var jsRentingOrders  = <c:out value="${rentingOrders}"  default="0"/>;
var jsPendingOrders  = <c:out value="${pendingOrders}"  default="0"/>;

// 月度数据
var rawMonthData = [];
try {
  var jsonStr = '<c:out value="${monthDataJson}" default="[]"/>';
  rawMonthData = JSON.parse(jsonStr);
} catch (e) {
  rawMonthData = [];
}

// 补全近 12 个月
var months = [], counts = [];
for (var i = 11; i >= 0; i--) {
  var d = new Date();
  d.setDate(1);
  d.setMonth(d.getMonth() - i);
  var key = d.getFullYear() + '-' + ('0' + (d.getMonth() + 1)).slice(-2);
  months.push(key);
  var found = rawMonthData.filter(function(r) { return r.month === key; });
  counts.push(found.length > 0 ? parseInt(found[0].count) : 0);
}

var DARK = '#1e2230', BORDER = '#2e3448', TEXT = '#f0f2f8', MUTED = '#4a5568';

// ── 折线图 ──────────────────────────────────────────
var line = echarts.init(document.getElementById('chartLine'));
line.setOption({
  backgroundColor: 'transparent',
  grid: { top: 20, right: 20, bottom: 44, left: 46 },
  tooltip: {
    trigger: 'axis',
    backgroundColor: DARK, borderColor: BORDER,
    textStyle: { color: TEXT },
    formatter: function(p) {
      return p[0].axisValue + '<br/>订单量：<b>' + p[0].value + '</b> 笔';
    }
  },
  xAxis: {
    type: 'category', data: months,
    axisLabel: { color: MUTED, fontSize: 11, rotate: 30 },
    axisLine: { lineStyle: { color: '#252a38' } },
    splitLine: { show: false }
  },
  yAxis: {
    type: 'value', minInterval: 1,
    axisLabel: { color: MUTED, fontSize: 11 },
    splitLine: { lineStyle: { color: '#161922' } }
  },
  series: [{
    data: counts, type: 'line', smooth: true,
    symbol: 'circle', symbolSize: 6,
    lineStyle: { color: '#f97316', width: 2.5 },
    itemStyle: { color: '#f97316', borderColor: '#fff', borderWidth: 2 },
    areaStyle: {
      color: {
        type: 'linear', x: 0, y: 0, x2: 0, y2: 1,
        colorStops: [
          { offset: 0, color: 'rgba(249,115,22,.28)' },
          { offset: 1, color: 'rgba(249,115,22,0)' }
        ]
      }
    }
  }]
});

// ── 饼图 ────────────────────────────────────────────
var pie = echarts.init(document.getElementById('chartPie'));
pie.setOption({
  backgroundColor: 'transparent',
  tooltip: {
    trigger: 'item',
    backgroundColor: DARK, borderColor: BORDER,
    textStyle: { color: TEXT },
    formatter: '{b}: {c} 辆 ({d}%)'
  },
  legend: { bottom: 8, textStyle: { color: '#8892a4', fontSize: 12 } },
  series: [{
    type: 'pie', radius: ['42%', '68%'], center: ['50%', '44%'],
    avoidLabelOverlap: false,
    label: { show: false },
    emphasis: { label: { show: true, fontSize: 14, fontWeight: 'bold', color: TEXT } },
    data: [
      { value: jsAvailableCars, name: '可租赁', itemStyle: { color: '#22c55e' } },
      { value: jsRentedCars,    name: '已租出', itemStyle: { color: '#f97316' } },
      { value: jsRepairCars,    name: '维修中', itemStyle: { color: '#ef4444' } }
    ]
  }]
});

// ── 横向柱图 ────────────────────────────────────────
var bar = echarts.init(document.getElementById('chartBar'));
bar.setOption({
  backgroundColor: 'transparent',
  grid: { top: 10, right: 50, bottom: 10, left: 10, containLabel: true },
  tooltip: {
    trigger: 'axis', axisPointer: { type: 'none' },
    backgroundColor: DARK, borderColor: BORDER, textStyle: { color: TEXT }
  },
  xAxis: {
    type: 'value',
    axisLabel: { color: MUTED },
    splitLine: { lineStyle: { color: '#161922' } }
  },
  yAxis: {
    type: 'category',
    data: ['已取消', '已归还', '租赁中', '待审核'],
    axisLabel: { color: '#8892a4', fontSize: 12 },
    axisLine: { lineStyle: { color: '#252a38' } }
  },
  series: [{
    type: 'bar', barMaxWidth: 22,
    data: [
      { value: jsCancelOrders,   itemStyle: { color: '#4a5568', borderRadius: [0,4,4,0] } },
      { value: jsReturnedOrders, itemStyle: { color: '#22c55e', borderRadius: [0,4,4,0] } },
      { value: jsRentingOrders,  itemStyle: { color: '#f97316', borderRadius: [0,4,4,0] } },
      { value: jsPendingOrders,  itemStyle: { color: '#eab308', borderRadius: [0,4,4,0] } }
    ],
    label: { show: true, position: 'right', color: '#8892a4', fontSize: 11 }
  }]
});

window.addEventListener('resize', function() {
  line.resize(); pie.resize(); bar.resize();
});
</script>
</body>
</html>
