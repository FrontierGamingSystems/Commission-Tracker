// Tier & Bonus Configuration - Admin can edit tier names, thresholds, bonuses
const TierConfigView = {
  tiers: [],

  async render() {
    return `
      <div class="admin-page">
        <div class="page-header">
          <h2>Tiers & Bonuses</h2>
          <button onclick="TierConfigView.showAddForm()">+ Add Tier</button>
        </div>
        <p>Configure tier titles, the cumulative commission threshold to reach each tier, and any personal bonus awarded when an employee reaches that tier.</p>
        <div id="tier-config-content"></div>
      </div>
    `;
  },

  async init() {
    this.tiers = await API.getTierTitles();
    this.renderTable();
  },

  renderTable() {
    const container = document.getElementById('tier-config-content');
    container.innerHTML = `
      <table>
        <thead><tr><th>Order</th><th>Title</th><th>Min Commission</th><th>Personal Bonus</th><th></th></tr></thead>
        <tbody>
          ${this.tiers.map(t => `
            <tr>
              <td>${t.ordinal}</td>
              <td>
                <input type="text" value="${escapeHtml(t.title)}" id="tier-title-${t.id}" class="compact-input">
              </td>
              <td>
                <input type="number" step="1" value="${t.min_cumulative_commission}" id="tier-min-${t.id}" class="compact-input">
              </td>
              <td>
                <input type="number" step="1" value="${t.bonus_amount}" id="tier-bonus-${t.id}" class="compact-input">
              </td>
              <td>
                <button class="secondary compact-btn" onclick="TierConfigView.saveTier(${t.id})">Save</button>
                <button class="secondary compact-btn outline" onclick="TierConfigView.deleteTier(${t.id})">Del</button>
              </td>
            </tr>
          `).join('')}
        </tbody>
      </table>
    `;
  },

  async saveTier(id) {
    const title = document.getElementById(`tier-title-${id}`).value;
    const minComm = parseFloat(document.getElementById(`tier-min-${id}`).value);
    const bonus = parseFloat(document.getElementById(`tier-bonus-${id}`).value);
    const tier = this.tiers.find(t => t.id === id);

    try {
      await API.upsertTierTitle({ id, title, min_cumulative_commission: minComm, bonus_amount: bonus, ordinal: tier.ordinal });
      Toast.success('Tier updated');
      this.tiers = await API.getTierTitles();
      this.renderTable();
    } catch (err) {
      Toast.error(err.message);
    }
  },

  async deleteTier(id) {
    const confirmed = await Modal.confirm('Delete Tier', 'Are you sure? This cannot be undone.');
    if (!confirmed) return;
    try {
      await API.deleteTierTitle(id);
      Toast.success('Tier deleted');
      this.tiers = await API.getTierTitles();
      this.renderTable();
    } catch (err) {
      Toast.error(err.message);
    }
  },

  showAddForm() {
    const nextOrdinal = this.tiers.length > 0 ? Math.max(...this.tiers.map(t => t.ordinal)) + 1 : 1;
    Modal.show('Add Tier', `
      <form onsubmit="TierConfigView.addTier(event)">
        <label>Title <input type="text" name="title" required placeholder="e.g. Diamond"></label>
        <label>Minimum Cumulative Commission <input type="number" step="1" name="min_comm" required></label>
        <label>Personal Bonus Amount <input type="number" step="1" name="bonus" value="0"></label>
        <input type="hidden" name="ordinal" value="${nextOrdinal}">
        <button type="submit">Add Tier</button>
      </form>
    `);
  },

  async addTier(e) {
    e.preventDefault();
    const fd = new FormData(e.target);
    try {
      await API.upsertTierTitle({
        title: fd.get('title'),
        min_cumulative_commission: parseFloat(fd.get('min_comm')),
        bonus_amount: parseFloat(fd.get('bonus') || 0),
        ordinal: parseInt(fd.get('ordinal'))
      });
      Modal.close();
      Toast.success('Tier added');
      this.tiers = await API.getTierTitles();
      this.renderTable();
    } catch (err) {
      Toast.error(err.message);
    }
  }
};
