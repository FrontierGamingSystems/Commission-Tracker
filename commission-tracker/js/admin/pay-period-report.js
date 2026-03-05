// Pay Period Report - Admin bi-weekly CSV download
const PayPeriodReportView = {
  async render() {
    const period = getCurrentPayPeriod();
    return `
      <div class="admin-page">
        <h2>Pay Period Report</h2>
        <div class="report-controls">
          <div class="grid">
            <label>Start Date <input type="date" id="report-start" value="${period.start}"></label>
            <label>End Date <input type="date" id="report-end" value="${period.end}"></label>
          </div>
          <button onclick="PayPeriodReportView.generate()">Generate Report</button>
        </div>
        <div id="report-content"></div>
      </div>
    `;
  },

  async init() {},

  async generate() {
    const start = document.getElementById('report-start').value;
    const end = document.getElementById('report-end').value;
    const container = document.getElementById('report-content');
    container.innerHTML = '<div aria-busy="true">Generating report...</div>';

    try {
      const data = await API.getPayPeriodReport(start, end);

      if (!data || data.length === 0) {
        container.innerHTML = '<p class="empty-state">No commission data for this period.</p>';
        return;
      }

      const totalComm = data.reduce((s, r) => s + Number(r.total_commission), 0);
      const totalRef = data.reduce((s, r) => s + Number(r.referral_bonuses), 0);
      const totalTier = data.reduce((s, r) => s + Number(r.tier_bonuses), 0);
      const grandTotal = data.reduce((s, r) => s + Number(r.grand_total), 0);

      container.innerHTML = `
        <article>
          <header>
            <h3>Pay Period: ${formatDate(start)} - ${formatDate(end)}</h3>
            <button onclick="PayPeriodReportView.downloadCSV()">Download CSV</button>
          </header>

          <div class="report-summary">
            <span>Employees: <strong>${data.length}</strong></span>
            <span>Commission: <strong>${formatCurrency(totalComm)}</strong></span>
            <span>Referral Bonuses: <strong>${formatCurrency(totalRef)}</strong></span>
            <span>Tier Bonuses: <strong>${formatCurrency(totalTier)}</strong></span>
            <span>Grand Total: <strong>${formatCurrency(grandTotal)}</strong></span>
          </div>

          <table id="report-table">
            <thead>
              <tr>
                <th>ID</th><th>Name</th><th>Position</th><th>Sessions</th>
                <th>Shares</th><th>Commission</th><th>Referral $</th><th>Tier $</th><th>Total</th>
              </tr>
            </thead>
            <tbody>
              ${data.map(r => `
                <tr>
                  <td>${escapeHtml(r.employee_code)}</td>
                  <td>${escapeHtml(r.first_name)} ${escapeHtml(r.last_name)}</td>
                  <td>${escapeHtml(r.position)}</td>
                  <td>${r.sessions_worked}</td>
                  <td>${r.total_shares}</td>
                  <td>${formatCurrency(r.total_commission)}</td>
                  <td>${formatCurrency(r.referral_bonuses)}</td>
                  <td>${formatCurrency(r.tier_bonuses)}</td>
                  <td><strong>${formatCurrency(r.grand_total)}</strong></td>
                </tr>
              `).join('')}
            </tbody>
            <tfoot>
              <tr>
                <td colspan="5"><strong>TOTALS</strong></td>
                <td><strong>${formatCurrency(totalComm)}</strong></td>
                <td><strong>${formatCurrency(totalRef)}</strong></td>
                <td><strong>${formatCurrency(totalTier)}</strong></td>
                <td><strong>${formatCurrency(grandTotal)}</strong></td>
              </tr>
            </tfoot>
          </table>
        </article>
      `;

      this.reportData = data;
      this.reportStart = start;
      this.reportEnd = end;
    } catch (err) {
      container.innerHTML = `<article><p class="text-error">${escapeHtml(err.message)}</p></article>`;
    }
  },

  downloadCSV() {
    if (!this.reportData) return;

    const headers = ['Employee ID', 'First Name', 'Last Name', 'Position', 'Sessions Worked', 'Total Shares', 'Commission', 'Referral Bonuses', 'Tier Bonuses', 'Grand Total'];
    const rows = this.reportData.map(r => [
      r.employee_code, r.first_name, r.last_name, r.position,
      r.sessions_worked, r.total_shares,
      Number(r.total_commission).toFixed(2),
      Number(r.referral_bonuses).toFixed(2),
      Number(r.tier_bonuses).toFixed(2),
      Number(r.grand_total).toFixed(2)
    ]);

    const csv = [headers, ...rows].map(row =>
      row.map(cell => `"${String(cell).replace(/"/g, '""')}"`).join(',')
    ).join('\n');

    const blob = new Blob([csv], { type: 'text/csv' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `commission-report-${this.reportStart}-to-${this.reportEnd}.csv`;
    a.click();
    URL.revokeObjectURL(url);
    Toast.success('CSV downloaded');
  }
};
