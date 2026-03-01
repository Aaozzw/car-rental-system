/**
 * 汽车租赁管理系统 - 全局 JS
 */

/* ── 移动端侧边栏 ─────────────────────────────────── */
function toggleSidebar() {
  document.querySelector('.sidebar')?.classList.toggle('open');
}

/* ── Modal 工具 ──────────────────────────────────── */
function openModal(id) {
  const overlay = document.getElementById(id);
  if (overlay) overlay.classList.add('show');
}
function closeModal(id) {
  const overlay = document.getElementById(id);
  if (overlay) overlay.classList.remove('show');
}
// 点击遮罩关闭
document.addEventListener('click', function(e) {
  if (e.target.classList.contains('modal-overlay')) {
    e.target.classList.remove('show');
  }
});

/* ── Flash 消息自动消失 ───────────────────────────── */
document.addEventListener('DOMContentLoaded', function () {
  const alerts = document.querySelectorAll('.alert[data-auto-close]');
  alerts.forEach(function(el) {
    setTimeout(function() {
      el.style.transition = 'opacity .4s';
      el.style.opacity = '0';
      setTimeout(function() { el.remove(); }, 400);
    }, 3000);
  });
});

/* ── 确认删除 ────────────────────────────────────── */
function confirmDelete(url, msg) {
  if (confirm(msg || '确认删除？此操作不可恢复。')) {
    window.location.href = url;
  }
}

/* ── 表格全选 ────────────────────────────────────── */
function initCheckAll() {
  const checkAll = document.getElementById('checkAll');
  const checks = document.querySelectorAll('.row-check');
  if (!checkAll) return;
  checkAll.addEventListener('change', function() {
    checks.forEach(c => c.checked = checkAll.checked);
  });
}
document.addEventListener('DOMContentLoaded', initCheckAll);

/* ── 日期租期计算（下单页用） ─────────────────────── */
function calcDays() {
  const start = document.getElementById('startDate')?.value;
  const end   = document.getElementById('endDate')?.value;
  const priceEl = document.getElementById('dailyPrice');
  const totalEl = document.getElementById('totalAmount');
  const daysEl  = document.getElementById('daysDisplay');
  if (!start || !end || !priceEl) return;
  const s = new Date(start), e = new Date(end);
  const days = Math.ceil((e - s) / 86400000);
  if (days < 1) {
    daysEl && (daysEl.textContent = '--');
    totalEl && (totalEl.textContent = '--');
    return;
  }
  const price = parseFloat(priceEl.value || 0);
  const total = days * price;
  daysEl  && (daysEl.textContent = days + ' 天');
  totalEl && (totalEl.textContent = '¥ ' + total.toFixed(2));
}

/* ── 数字格式化 ──────────────────────────────────── */
function fmtMoney(num) {
  return '¥' + parseFloat(num).toLocaleString('zh-CN', {minimumFractionDigits: 2});
}