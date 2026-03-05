// Admin Commission Overview - See all employees' commission
const CommissionOverviewView = {
  async render() {
    return `
      <div class="admin-page">
        <h2>Commission Overview</h2>
        <div class="history-controls">
          <label>Start Date <input type="date" id="overview-start"></label>
          <label>End Date <input type="date" id="overview-end"></label>
          <button onclick="CommissionOverviewView.load()">View</button>
          <button class="secondary" onclick="CommissionOverviewView.showAll()">All Time</button>
        </div>
        <div id="overview-content"></div>
      </div>
    `;
  },

  async init() {
    // Default to last 30 days
    const end = new Date();
    const start = new Date();
    start.setDate(start.getDate() - 30);
    document.getElementById('overview-start').value = start.toISOString().split('T')[0];
    document.getElementById('overview-end').value = end.toISOString().split('T')[0];
    await this.load();
  },

  async showAll() {
    document.getElementById('overview-start').value = '2020-01-01';
    document.getElementById('overview-end').value = new Date().toISOString().split('T')[0];
    await this.load();
  },

  async load() {
    const start = document.getElementById('overview-start').value;
    const end = document.getElementById('overview-end').value;
    const container = document.getElementById('overview-content');

    // Get all sessions in range
    const sessions = await API.getSessions({ startDate: start, endDate: end, status: 'completed' });
    const sessionIds = new Set(sessions.map(s => s.id));

    // Get all payouts
    const { data: allPayouts } = await db.from('commission_payouts').select('*');
    const payoutsInRange = (allPayouts || []).filter(p => sessionIds.has(p.session_id));

    // Group by employee
    const byEmp = {};
    payoutsInRange.forEach(p => {
      if (!byEmp[p.employee_id]) byEmp[p.employee_id] = { payouts: [], total: 0, sessions: 0 };
      byEmp[p.employee_id].payouts.push(p);
      byEmp[p.employee_id].total += Number(p.payout_amount);
      byEmp[p.employee_id].sessions += 1;
    });

    // Get employee details
    const employees = await API.getEmployees(false);
    const empMap = {};
    employees.forEach(e => { empMap[e.id] = e; });

    // Build sorted list
    const rows = Object.entries(byEmp)
      .map(([empId, data]) => ({ emp: empMap[empId], ...data }))
      .filter(r => r.emp)
      .sort((a, b) => b.total - a.total);

    const grandTotal = rows.reduce((s, r) => s + r.total, 0);
    const totalSessions = sessions.length;
    const qualifyingSessions = sessions.filter(s => {
      return s.actual_rpa != null && s.actual_rpa > (s.target_rpa || 0);
    }).length;

    container.innerHTML = `
      <article>
        <div class="report-summary">
          <span>Period: <strong>${formatDate(start)} - ${formatDate(end)}</strong></span>
          <span>Total Sessions: <strong>${totalSessions}</strong></span>
          <span>Qualifying: <strong>${qualifyingSessions}</strong></span>
          <span>Total Commission: <strong>${formatCurrency(grandTotal)}</strong></span>
          <span>Employees Paid: <strong>${rows.length}</strong></span>
        </div>
      </article>

      ${rows.length === 0 ? '<p class="empty-state">No commission data for this period.</p>' : `
        <table>
          <thead>
            <tr><th>#</th><th>Employee</th><th>Position</th><th>Sessions</th><th>Total Commission</th><th>Avg/Session</th></tr>
          </thead>
          <tbody>
            ${rows.map((r, i) => `
              <tr>
                <td>${i + 1}</td>
                <td>${escapeHtml(r.emp.first_name)} ${escapeHtml(r.emp.last_name)}</td>
                <td>${escapeHtml(r.emp.position)}</td>
                <td>${r.sessions}</td>
                <td><strong>${formatCurrency(r.total)}</strong></td>
                <td>${formatCurrency(r.total / r.sessions)}</td>
              </tr>
            `).join('')}
          </tbody>
          <tfoot>
            <tr><td colspan="4"><strong>TOTAL</strong></td><td><strong>${formatCurrency(grandTotal)}</strong></td><td></td></tr>
          </tfoot>
        </table>
      `}
    `;
  }
};
