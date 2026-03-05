// Admin Dashboard
const AdminDashboardView = {
  async render() {
    return `
      <div class="admin-page">
        <h2>Admin Dashboard</h2>
        <div class="admin-grid">
          <article class="admin-card clickable" onclick="location.hash='#/admin/commission'">
            <h3>Commission Overview</h3>
            <p>View all employee commission earnings across all sessions</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/employees'">
            <h3>Employees</h3>
            <p>Manage staff roster, positions, and contact info</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/sessions'">
            <h3>Sessions</h3>
            <p>Create sessions, enter results, assign shares</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/rpa'">
            <h3>RPA Config</h3>
            <p>Set RPA averages and adjustments per day/location</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/reports'">
            <h3>Pay Period Reports</h3>
            <p>Generate and download bi-weekly commission reports</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/tiers'">
            <h3>Tiers & Bonuses</h3>
            <p>Configure tier titles, thresholds, and bonus amounts</p>
          </article>
          <article class="admin-card clickable" onclick="location.hash='#/admin/referrals'">
            <h3>Referral Config</h3>
            <p>Set referral bonus amounts per tier and review submissions</p>
          </article>
        </div>
      </div>
    `;
  },

  async init() {}
};
