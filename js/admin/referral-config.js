// Referral Config - Admin can set bonus amounts per tier and review submissions
const ReferralConfigView = {
  bonuses: [],
  submissions: [],

  async render() {
    return `
      <div class="admin-page">
        <h2>Referral Configuration</h2>

        <article>
          <header><h3>Referral Bonus Amounts by Tier</h3></header>
          <p>When a referred employee reaches a tier, the referrer earns the bonus amount below.</p>
          <div id="referral-bonus-table"></div>
        </article>

        <article>
          <header><h3>Referral Submissions</h3></header>
          <p>Employees submit referrals here. A manager should follow up manually.</p>
          <div id="referral-submissions-table"></div>
        </article>
      </div>
    `;
  },

  async init() {
    const [bonuses, submissions] = await Promise.all([
      API.getReferralBonuses(),
      API.getReferralSubmissions()
    ]);
    this.bonuses = bonuses;
    this.submissions = submissions;
    this.renderBonuses();
    this.renderSubmissions();
  },

  renderBonuses() {
    document.getElementById('referral-bonus-table').innerHTML = `
      <table>
        <thead><tr><th>Tier</th><th>Bonus Amount</th><th></th></tr></thead>
        <tbody>
          ${this.bonuses.map(b => `
            <tr>
              <td>${escapeHtml(b.trigger_value)}</td>
              <td><input type="number" step="1" value="${b.bonus_amount}" id="refbonus-${b.id}" class="compact-input"></td>
              <td><button class="secondary compact-btn" onclick="ReferralConfigView.saveBonus(${b.id})">Save</button></td>
            </tr>
          `).join('')}
        </tbody>
      </table>
    `;
  },

  async saveBonus(id) {
    const amount = parseFloat(document.getElementById(`refbonus-${id}`).value);
    const bonus = this.bonuses.find(b => b.id === id);
    try {
      await API.upsertReferralBonus({ ...bonus, bonus_amount: amount });
      Toast.success('Saved');
    } catch (err) {
      Toast.error(err.message);
    }
  },

  renderSubmissions() {
    const container = document.getElementById('referral-submissions-table');
    if (this.submissions.length === 0) {
      container.innerHTML = '<p class="empty-state">No referral submissions yet.</p>';
      return;
    }

    container.innerHTML = `
      <table>
        <thead><tr><th>Submitted</th><th>Referral Name</th><th>Email</th><th>Phone</th><th>Status</th><th></th></tr></thead>
        <tbody>
          ${this.submissions.map(s => `
            <tr>
              <td>${formatDateShort(s.created_at?.split('T')[0])}</td>
              <td>${escapeHtml(s.referral_name)}</td>
              <td>${escapeHtml(s.referral_email || '')}</td>
              <td>${escapeHtml(s.referral_phone || '')}</td>
              <td>
                <select onchange="ReferralConfigView.updateStatus('${s.id}', this.value)">
                  ${['pending','contacted','hired','declined'].map(st =>
                    `<option value="${st}" ${s.status === st ? 'selected' : ''}>${st}</option>`
                  ).join('')}
                </select>
              </td>
              <td>${s.notes ? escapeHtml(s.notes) : ''}</td>
            </tr>
          `).join('')}
        </tbody>
      </table>
    `;
  },

  async updateStatus(id, status) {
    try {
      await db.from('referral_submissions').update({ status, updated_at: new Date().toISOString() }).eq('id', id);
      Toast.success('Status updated');
    } catch (err) {
      Toast.error(err.message);
    }
  }
};
