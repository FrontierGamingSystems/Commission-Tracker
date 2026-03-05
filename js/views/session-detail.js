// Session Detail View - Full calculation transparency
const SessionDetailView = {
  async render(params) {
    return `<div id="session-detail-content"><div aria-busy="true">Loading session...</div></div>`;
  },

  async init(params) {
    const sessionId = params.id;
    const container = document.getElementById('session-detail-content');

    try {
      const [session, payouts] = await Promise.all([
        API.getSession(sessionId),
        API.getPayoutsForSession(sessionId)
      ]);

      const computed = API.computeSession(session);
      const threshold = computed.threshold;
      const locationName = session.locations?.name || '';

      container.innerHTML = `
        <article>
          <header>
            <h3>${locationName} - ${formatDate(session.session_date)} ${session.shift}</h3>
            <span class="badge ${computed.isQualifying ? 'badge-success' : 'badge-muted'}">
              ${computed.isQualifying ? 'QUALIFIED' : 'Did Not Qualify'}
            </span>
          </header>

          <div class="session-math">
            <h4>Commission Calculation</h4>
            <table class="math-table">
              <tr><td>Target RPA</td><td><strong>${formatCurrency(threshold)}</strong></td></tr>
              <tr><td>Actual RPA</td><td><strong>${session.actual_rpa != null ? formatCurrency(session.actual_rpa) : 'Not entered'}</strong></td></tr>
              <tr><td>Attendance</td><td>${session.attendance || 'Not entered'}</td></tr>
              <tr><td>Commission Rate</td><td>${((session.comm_rate || 0.15) * 100)}%</td></tr>
              <tr class="separator"><td colspan="2"><hr></td></tr>
              ${computed.isQualifying ? `
                <tr><td>Surplus RPA</td><td>${formatCurrency(session.actual_rpa - threshold)}</td></tr>
                <tr><td>Formula</td><td>(${formatCurrency(session.actual_rpa)} - ${formatCurrency(threshold)}) × ${session.attendance} × ${session.comm_rate}</td></tr>
              ` : ''}
              <tr class="total"><td>Commission Pool</td><td><strong>${formatCurrency(computed.pool)}</strong></td></tr>
            </table>
          </div>

          ${payouts.length > 0 ? `
            <div class="session-payouts">
              <h4>Share Distribution</h4>
              <p>Total shares: ${payouts[0]?.total_shares_in_session || 0} | Per share: ${formatCurrency(computed.pool / (payouts[0]?.total_shares_in_session || 1))}</p>
              <table>
                <thead><tr><th>Employee</th><th>Position</th><th>Shares</th><th>Payout</th></tr></thead>
                <tbody>
                  ${payouts.map(p => `
                    <tr>
                      <td>${escapeHtml(p.employees?.first_name + ' ' + p.employees?.last_name)}</td>
                      <td>${escapeHtml(p.employees?.position || '')}</td>
                      <td>${p.shares}</td>
                      <td>${formatCurrency(p.payout_amount)}</td>
                    </tr>
                  `).join('')}
                </tbody>
              </table>
            </div>
          ` : '<p>No payouts calculated yet.</p>'}
        </article>
      `;
    } catch (err) {
      container.innerHTML = `<article><h3>Error</h3><p>${escapeHtml(err.message)}</p></article>`;
    }
  }
};
