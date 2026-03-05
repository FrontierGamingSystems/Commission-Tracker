// Navigation component
function renderNav() {
  const session = getSession();
  const admin = isAdmin();
  const name = session?.display_name || 'User';

  if (admin) {
    return `
      <nav class="app-nav">
        <ul>
          <li><a href="#/admin" class="nav-brand"><strong>Vanguard</strong></a></li>
        </ul>
        <ul class="nav-links">
          <li><a href="#/admin">Dashboard</a></li>
          <li><a href="#/admin/sessions">Sessions</a></li>
          <li><a href="#/admin/employees">Employees</a></li>
          <li><a href="#/admin/commission">Commission</a></li>
          <li><a href="#/admin/reports">Reports</a></li>
        </ul>
        <ul>
          <li><span class="nav-user">${escapeHtml(name)}</span></li>
          <li><a href="#" onclick="logout();return false;" class="nav-logout">Logout</a></li>
        </ul>
      </nav>
    `;
  }

  // Employee: minimal nav
  return `
    <nav class="app-nav">
      <ul>
        <li><a href="#/rewards" class="nav-brand"><strong>Vanguard</strong></a></li>
      </ul>
      <ul class="nav-links">
        <li><a href="#/rewards" class="active">My Rewards</a></li>
        <li><a href="#" onclick="RewardsView.showReferralForm();return false" class="nav-refer">Refer a Friend &mdash; earn up to $650</a></li>
      </ul>
      <ul>
        <li><span class="nav-user">${escapeHtml(name)}</span></li>
        <li><a href="#" onclick="logout();return false;" class="nav-logout">Logout</a></li>
      </ul>
    </nav>
  `;
}
