// Utility functions

function formatCurrency(amount) {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD' }).format(amount || 0);
}

function formatDate(dateStr) {
  if (!dateStr) return '';
  const d = new Date(dateStr + 'T00:00:00');
  return d.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' });
}

function formatDateShort(dateStr) {
  if (!dateStr) return '';
  const d = new Date(dateStr + 'T00:00:00');
  return d.toLocaleDateString('en-US', { month: 'short', day: 'numeric' });
}

function dayName(dow) {
  return ['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'][dow] || '';
}

function getSession() {
  try {
    return JSON.parse(localStorage.getItem('vc_session'));
  } catch { return null; }
}

function isAdmin() {
  const s = getSession();
  return s && s.role === 'admin';
}

function logout() {
  localStorage.removeItem('vc_session');
  window.location.href = 'index.html';
}

function escapeHtml(str) {
  if (!str) return '';
  const div = document.createElement('div');
  div.textContent = str;
  return div.innerHTML;
}

// Get current bi-weekly pay period (assumes periods start on Mondays)
function getCurrentPayPeriod() {
  const now = new Date();
  const start = new Date(now);
  // Find the most recent Monday
  start.setDate(start.getDate() - ((start.getDay() + 6) % 7));
  // If we're in the second week, go back one more week
  const weekOfMonth = Math.floor((start.getDate() - 1) / 7);
  if (weekOfMonth % 2 === 1) {
    start.setDate(start.getDate() - 7);
  }
  start.setHours(0, 0, 0, 0);
  const end = new Date(start);
  end.setDate(end.getDate() + 13);
  return {
    start: start.toISOString().split('T')[0],
    end: end.toISOString().split('T')[0]
  };
}

function debounce(fn, ms) {
  let timer;
  return function (...args) {
    clearTimeout(timer);
    timer = setTimeout(() => fn.apply(this, args), ms);
  };
}
