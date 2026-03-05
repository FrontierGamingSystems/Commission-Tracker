// Unified "My Rewards" Page - Employee Dashboard
const RewardsView = {
  _currentFilter: 'month',
  _currentLocation: null,

  async render() {
    const session = getSession();
    if (!session?.employee_id) {
      return `<article><h3>Welcome, Admin</h3><p>Use the <a href="#/admin">Admin Panel</a> to manage employees and sessions.</p></article>`;
    }
    return `
      <div class="rewards-page">
        <div class="rewards-greeting" id="rewards-greeting"></div>
        <div class="rewards-two-col">
          <div class="rewards-left">
            <article class="leaderboard-card">
              <header>
                <div class="leaderboard-header-row">
                  <h3>Earnings Leaderboard</h3>
                  <div class="lb-filter-row">
                    <div class="lb-loc-tabs" id="lb-loc-tabs"></div>
                    <div class="lb-time-tabs" id="lb-time-tabs">
                      <button class="active" data-filter="month">1 Month</button>
                      <button data-filter="alltime">All Time</button>
                    </div>
                  </div>
                </div>
              </header>
              <div id="lb-table"></div>
              <div class="lb-footer"><button class="lb-all-sessions-btn" onclick="RewardsView.showAllSessions()">See All Sessions</button></div>
            </article>
          </div>
          <div class="rewards-right">
            <div class="hero-cards-row">
              <article class="earnings-hero-card" id="rw-earnings-hero">
                <div class="hero-period-label">Your Commission — Last 30 Days</div>
                <div class="hero-amount" id="rw-period-total">--</div>
                <div class="hero-meta" id="rw-period-meta"></div>
              </article>
              <article class="earnings-hero-card paycheck-card" id="rw-paycheck-hero">
                <div class="hero-period-label">Bonus to Next Paycheck</div>
                <div class="hero-amount" id="rw-paycheck-total">--</div>
                <div class="hero-meta" id="rw-paycheck-meta"></div>
              </article>
            </div>
            <div id="rw-recent-sessions"></div>
            <div class="tier-meter-wrap" id="rw-tier-meter"></div>
          </div>
        </div>
      </div>
    `;
  },

  async init() {
    const session = getSession();
    const eid = session?.employee_id;
    if (!eid) return;

    const now = new Date();
    const monthAgo = new Date(); monthAgo.setDate(monthAgo.getDate() - 30);
    const startDate = monthAgo.toISOString().split('T')[0];
    const endDate = now.toISOString().split('T')[0];

    const payPeriod = getCurrentPayPeriod();

    const [employee, nickname, tier, allTiers, periodPayouts, sessionHistory, locations, paycheckPayouts] = await Promise.all([
      API.getEmployee(eid),
      API.getEmployeeNickname(eid).catch(() => null),
      API.getEmployeeTier(eid).catch(() => null),
      API.getTierTitles(),
      API.getPayoutsForEmployee(eid, startDate, endDate).catch(() => []),
      API.getEmployeeSessionHistory(eid, startDate, endDate).catch(() => []),
      API.getLocations(),
      API.getPayoutsForEmployee(eid, payPeriod.start, payPeriod.end).catch(() => [])
    ]);

    // Populate location tabs
    const locTabsEl = document.getElementById('lb-loc-tabs');
    if (locTabsEl && locations.length > 0) {
      this._locations = locations;
      this._currentLocation = null; // null = combined
      locTabsEl.innerHTML =
        `<button class="active" data-loc="all">Combined</button>` +
        locations.map(loc =>
          `<button data-loc="${loc.id}">${escapeHtml(loc.short_code || loc.name)}</button>`
        ).join('');
    }

    // Greeting with nickname + tier badge
    const greetEl = document.getElementById('rewards-greeting');
    if (greetEl) {
      const displayName = nickname
        ? `${employee.first_name} '${nickname}' ${employee.last_name}`
        : `${employee.first_name} ${employee.last_name}`;
      const tierKey = tier ? (tier.current_title || 'rookie').toLowerCase().replace(/\s+/g, '-') : 'rookie';
      greetEl.innerHTML = `
        <h2>Welcome back, ${escapeHtml(displayName)}</h2>
        ${tier ? `<span class="tier-badge tier-${tierKey}">${tier.current_title || 'Rookie'}</span>` : ''}
        <span class="referral-inline-link" id="rw-referral-link-greeting"></span>
      `;
    }

    // Earnings hero card
    const periodTotal = periodPayouts.reduce((s, p) => s + Number(p.payout_amount), 0);
    const totalEl = document.getElementById('rw-period-total');
    const metaEl = document.getElementById('rw-period-meta');

    if (totalEl) {
      totalEl.textContent = formatCurrency(periodTotal);
      this.countUp(totalEl, 0, periodTotal, 800);
    }
    if (metaEl) {
      const qualCount = sessionHistory.filter(s => s.is_qualifying).length;
      metaEl.innerHTML = `<span>${qualCount} bonus session${qualCount !== 1 ? 's' : ''}</span>`;
    }

    // Paycheck hero card
    const paycheckTotal = paycheckPayouts.reduce((s, p) => s + Number(p.payout_amount), 0);
    const paycheckEl = document.getElementById('rw-paycheck-total');
    const paycheckMeta = document.getElementById('rw-paycheck-meta');
    if (paycheckEl) {
      paycheckEl.textContent = formatCurrency(paycheckTotal);
      this.countUp(paycheckEl, 0, paycheckTotal, 800);
    }
    if (paycheckMeta) {
      const paycheckSessions = paycheckPayouts.length;
      paycheckMeta.innerHTML = `<span>${payPeriod.start} to ${payPeriod.end}</span>`;
    }

    // Recent sessions (all — qualifying + non-qualifying)
    this.renderRecentSessions(sessionHistory, session);

    // Vertical tier meter
    this.renderTierMeter(allTiers, tier);

    // Leaderboard
    this.setupLeaderboardTabs();
    await this.loadLeaderboard(eid);
  },

  // ---- Leaderboard ----
  setupLeaderboardTabs() {
    document.getElementById('lb-time-tabs')?.addEventListener('click', (e) => {
      if (!e.target.matches('button')) return;
      document.querySelectorAll('#lb-time-tabs button').forEach(b => b.classList.remove('active'));
      e.target.classList.add('active');
      this._currentFilter = e.target.dataset.filter;
      this.loadLeaderboard(getSession().employee_id);
    });
    document.getElementById('lb-loc-tabs')?.addEventListener('click', (e) => {
      if (!e.target.matches('button')) return;
      document.querySelectorAll('#lb-loc-tabs button').forEach(b => b.classList.remove('active'));
      e.target.classList.add('active');
      this._currentLocation = e.target.dataset.loc === 'all' ? null : e.target.dataset.loc;
      this.loadLeaderboard(getSession().employee_id);
    });
  },

  async loadLeaderboard(currentEmpId) {
    let startDate, endDate;
    if (this._currentFilter === 'month') {
      const d = new Date(); d.setDate(d.getDate() - 30);
      startDate = d.toISOString().split('T')[0]; endDate = new Date().toISOString().split('T')[0];
    } else { startDate = null; endDate = null; }

    const data = await API.getEarningsLeaderboard(startDate, endDate, this._currentLocation);
    this.renderLeaderboard(data, currentEmpId, 'earnings');
  },

  renderLeaderboard(data, currentEmpId, metric) {
    const tableEl = document.getElementById('lb-table');
    if (!tableEl) return;

    if (data.length === 0) {
      tableEl.innerHTML = '<p class="empty-state">No earnings data for this period.</p>';
      return;
    }

    const top10 = data.slice(0, 10);
    const currentInTop10 = top10.some(d => d.employee_id === currentEmpId);
    const currentEntry = data.find(d => d.employee_id === currentEmpId);
    const currentRank = currentEntry ? data.indexOf(currentEntry) : -1;

    let html = `<table class="earnings-lb-table"><tbody>`;
    top10.forEach((p, i) => {
      const rank = i + 1;
      const initials = (p.first_name[0] || '') + (p.last_name[0] || '');
      const name = p.nickname ? `${p.first_name} '${p.nickname}' ${p.last_name}` : `${p.first_name} ${p.last_name}`;
      const value = metric === 'qualify-pct' ? `${p.qualify_pct}%` : formatCurrency(p.total_earnings);
      const isMe = p.employee_id === currentEmpId;
      const tierKey = (p.tier_title || 'rookie').toLowerCase().replace(/\s+/g, '-');
      const rankClass = rank === 1 ? 'rank-gold' : rank === 2 ? 'rank-silver' : rank === 3 ? 'rank-bronze' : '';
      const meClass = isMe ? 'highlight-row' : '';

      html += `
        <tr class="${rankClass} ${meClass}">
          <td class="rank">${rank}</td>
          <td>
            <span class="lb-avatar ${rank <= 3 ? ['gold','silver','bronze'][rank-1] : ''}">${escapeHtml(initials)}</span>
            ${escapeHtml(name)}
            <span class="lb-tier-pill tier-pill-${tierKey}">${escapeHtml(p.tier_title || 'Rookie')}</span>
          </td>
          <td class="lb-value"><strong>${value}</strong></td>
        </tr>
      `;
    });

    // If current user isn't in top 10, show them at bottom with separator
    if (!currentInTop10 && currentEntry && currentRank >= 0) {
      const initials = (currentEntry.first_name[0] || '') + (currentEntry.last_name[0] || '');
      const name = currentEntry.nickname
        ? `${currentEntry.first_name} '${currentEntry.nickname}' ${currentEntry.last_name}`
        : `${currentEntry.first_name} ${currentEntry.last_name}`;
      const value = metric === 'qualify-pct' ? `${currentEntry.qualify_pct}%` : formatCurrency(currentEntry.total_earnings);
      const tierKey = (currentEntry.tier_title || 'rookie').toLowerCase().replace(/\s+/g, '-');
      html += `
        <tr class="lb-separator"><td colspan="3"><hr></td></tr>
        <tr class="highlight-row">
          <td class="rank">${currentRank + 1}</td>
          <td>
            <span class="lb-avatar">${escapeHtml(initials)}</span>
            ${escapeHtml(name)}
            <span class="lb-tier-pill tier-pill-${tierKey}">${escapeHtml(currentEntry.tier_title || 'Rookie')}</span>
          </td>
          <td class="lb-value"><strong>${value}</strong></td>
        </tr>
      `;
    }
    html += `</tbody></table>`;
    tableEl.innerHTML = html;
  },

  // ---- Recent Sessions (ALL — qualifying + non-qualifying) ----
  renderRecentSessions(sessionHistory, session) {
    const container = document.getElementById('rw-recent-sessions');
    if (!container) return;

    // Sort by date desc
    const items = [...sessionHistory].sort((a, b) => (b.session_date || '').localeCompare(a.session_date || ''));

    if (items.length === 0) {
      container.innerHTML = '';
      return;
    }

    const showCount = 8;
    const visible = items.slice(0, showCount);
    const hasMore = items.length > showCount;

    container.innerHTML = `
      <article class="recent-sessions-card">
        <header class="recent-sessions-header">
          <span>Recent Sessions</span>
        </header>
        <div class="recent-sessions-list">
          ${visible.map(item => `
            <div class="session-row ${!item.is_qualifying ? 'session-row-nq' : ''}">
              <div class="session-row-left">
                <span class="session-dot ${item.is_qualifying ? 'dot-qual' : 'dot-nq'}"></span>
                <div class="session-row-info">
                  <span class="session-row-loc">${escapeHtml(item.location)} ${escapeHtml(item.shift)} &mdash; ${formatDateShort(item.session_date)}</span>
                  ${!item.is_qualifying ? `<span class="session-row-rpa">Target ${formatCurrency(item.target_rpa)} &bull; Actual ${item.actual_rpa != null ? formatCurrency(item.actual_rpa) : 'N/A'}</span>` : ''}
                </div>
              </div>
              <div class="session-row-right">
                ${item.is_qualifying
                  ? `<span class="session-row-amount">${formatCurrency(item.payout)}</span>`
                  : `<span class="session-row-nq-label">Did not qualify</span>`
                }
              </div>
            </div>
          `).join('')}
        </div>
        ${hasMore ? `<div class="recent-sessions-footer"><small>${items.length - showCount} more</small></div>` : ''}
      </article>
    `;
  },

  // ---- Vertical Tier Meter ----
  renderTierMeter(allTiers, tierInfo) {
    const container = document.getElementById('rw-tier-meter');
    if (!container) return;

    const sorted = [...allTiers].sort((a, b) => a.ordinal - b.ordinal);
    const cumulative = tierInfo ? Number(tierInfo.cumulative_commission) : 0;
    const qualSessions = tierInfo ? Number(tierInfo.qualifying_sessions || 0) : 0;
    const hasNickname = tierInfo?.has_nickname || false;

    // Find current tier index
    let currentIdx = 0;
    sorted.forEach((t, i) => {
      if (cumulative >= Number(t.min_cumulative_commission)) currentIdx = i;
    });

    // Build segments from top to bottom (reverse order for display)
    const reversed = [...sorted].reverse();
    const nicknameThreshold = 2; // qualifying sessions needed for nickname

    container.innerHTML = `
      <div class="tier-meter">
        <div class="tier-meter-label">Tier Progress</div>
        <div class="tier-meter-track">
          ${reversed.map((t, displayIdx) => {
            const realIdx = sorted.length - 1 - displayIdx;
            const tierKey = (t.title || 'rookie').toLowerCase().replace(/\s+/g, '-');
            const isAchieved = realIdx <= currentIdx;
            const isCurrent = realIdx === currentIdx;
            const isNext = realIdx === currentIdx + 1;
            const threshold = Number(t.min_cumulative_commission);

            // Fill % within current segment
            let segmentFill = 0;
            if (isAchieved && !isCurrent) segmentFill = 100;
            if (isCurrent) {
              const nextTier = sorted[realIdx + 1];
              if (nextTier) {
                const range = Number(nextTier.min_cumulative_commission) - threshold;
                segmentFill = range > 0 ? Math.min(100, Math.round(((cumulative - threshold) / range) * 100)) : 100;
              } else {
                segmentFill = 100;
              }
            }

            return `
              <div class="tier-segment ${isAchieved ? 'segment-achieved' : 'segment-locked'} ${isCurrent ? 'segment-current' : ''}" data-tier="${tierKey}">
                <div class="segment-fill tier-fill-${tierKey}" style="height: ${segmentFill}%"></div>
                <div class="segment-content">
                  <span class="segment-icon">${this.getTierIcon(tierKey)}</span>
                  <span class="segment-title">${escapeHtml(t.title)}</span>
                  ${isAchieved && !isCurrent ? '<span class="segment-check">&#10003;</span>' : ''}
                  ${isCurrent ? `<span class="segment-pct">${segmentFill}%</span>` : ''}
                </div>
                <div class="segment-threshold">
                  ${threshold > 0 ? formatCurrency(threshold) : 'Start'}
                  ${t.bonus_amount > 0 && !isAchieved ? ` <span class="segment-bonus">+${formatCurrency(t.bonus_amount)}</span>` : ''}
                </div>
              </div>
            `;
          }).join('')}
        </div>
        <div class="tier-meter-nickname-marker ${qualSessions >= nicknameThreshold ? 'nickname-earned' : ''}">
          ${hasNickname || qualSessions >= nicknameThreshold
            ? `<span class="nickname-marker-dot earned">&#10003;</span> <span>Nickname Earned</span>
               <button class="reroll-btn" onclick="RewardsView.rerollNickname()">Get New Nickname</button>`
            : `<span class="nickname-marker-dot"></span> <span>Earn a Nickname <small>(${qualSessions}/${nicknameThreshold} qualifying sessions)</small></span>`
          }
        </div>
        <div class="tier-meter-total">
          Cumulative: <strong>${formatCurrency(cumulative)}</strong>
        </div>
      </div>
    `;
  },

  getTierIcon(tierKey) {
    const icons = {
      'rookie': '\u26AA',
      'bronze': '\ud83e\udd49',
      'silver': '\ud83e\udd48',
      'gold': '\ud83e\udd47',
      'platinum': '\u2b50',
      'diamond': '\ud83d\udc8e',
      'hall-of-famer': '\ud83c\udfc6'
    };
    return icons[tierKey] || '\u26aa';
  },

  countUp(el, start, end, duration) {
    if (end === 0) { el.textContent = formatCurrency(0); return; }
    const startTime = performance.now();
    const animate = (now) => {
      const elapsed = now - startTime;
      const progress = Math.min(elapsed / duration, 1);
      const eased = 1 - Math.pow(1 - progress, 3);
      el.textContent = formatCurrency(start + (end - start) * eased);
      if (progress < 1) requestAnimationFrame(animate);
      else el.textContent = formatCurrency(end);
    };
    requestAnimationFrame(animate);
  },

  async rerollNickname() {
    const session = getSession();
    const eid = session?.employee_id;
    if (!eid) return;
    try {
      const newNick = await API.rerollNickname(eid);
      if (newNick) {
        Toast.success(`New nickname: "${newNick}"`);
        // Refresh the page to reflect changes
        await Router.navigate(window.location.hash);
      } else {
        Toast.error('No nicknames available!');
      }
    } catch (err) {
      Toast.error(err.message);
    }
  },

  async showAllSessions() {
    const sessions = await API.getSessions();
    // Sort by date desc, then shift
    sessions.sort((a, b) => (b.session_date || '').localeCompare(a.session_date || '') || (a.shift || '').localeCompare(b.shift || ''));

    let html = `
      <div class="all-sessions-view">
        <table class="all-sessions-table">
          <thead>
            <tr>
              <th>Date</th>
              <th>Shift</th>
              <th>Location</th>
              <th class="num">Target RPA</th>
              <th class="num">Actual RPA</th>
              <th class="num">Attend.</th>
              <th class="num">Commission Pool</th>
            </tr>
          </thead>
          <tbody>
    `;
    sessions.forEach(s => {
      const computed = API.computeSession(s);
      const loc = s.locations?.short_code || s.locations?.name || '';
      const qual = computed.isQualifying;
      html += `
        <tr class="${qual ? 'session-qual' : 'session-nq-row'}">
          <td>${formatDateShort(s.session_date)}</td>
          <td>${escapeHtml(s.shift || '')}</td>
          <td>${escapeHtml(loc)}</td>
          <td class="num">${formatCurrency(s.target_rpa)}</td>
          <td class="num">${s.actual_rpa != null ? formatCurrency(s.actual_rpa) : '—'}</td>
          <td class="num">${s.attendance || '—'}</td>
          <td class="num ${qual ? 'pool-qual' : 'pool-nq'}">${qual ? formatCurrency(computed.pool) : '$0.00'}</td>
        </tr>
      `;
    });
    html += `</tbody></table></div>`;

    Modal.show('All Sessions', html, 'modal-wide');
  },

  showReferralForm() {
    Modal.show('Refer a Friend', `
      <form id="referral-form" onsubmit="RewardsView.submitReferral(event)">
        <label>Their Name</label>
        <input type="text" id="ref-name" required placeholder="Jane Doe">
        <label>Their Email</label>
        <input type="email" id="ref-email" placeholder="jane@example.com">
        <label>Their Phone</label>
        <input type="tel" id="ref-phone" placeholder="408-555-1234">
        <p style="font-size:0.8rem;color:var(--pico-muted-color);">
          A manager will reach out to your referral. You earn bonuses as they level up through tiers!
        </p>
        <button type="submit">Submit Referral</button>
      </form>
    `);
  },

  async submitReferral(e) {
    e.preventDefault();
    const session = getSession();
    const name = document.getElementById('ref-name').value;
    const email = document.getElementById('ref-email').value;
    const phone = document.getElementById('ref-phone').value;
    try {
      await API.submitReferral(session.employee_id, name, email, phone);
      Modal.close();
      Toast.success('Referral submitted! A manager will follow up.');
    } catch (err) {
      Toast.error(err.message);
    }
  }
};

// Alias for backward compat with old route registrations
const DashboardView = RewardsView;
