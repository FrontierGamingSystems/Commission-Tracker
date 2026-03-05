// Share Assignment - Assign shares to employees for a session
const ShareAssignmentView = {
  session: null,
  employees: [],
  shares: [],
  _sortCheckedFirst: false,

  async render(params) {
    return `<div id="share-assignment-content"><div aria-busy="true">Loading...</div></div>`;
  },

  async init(params) {
    const sessionId = params.id;
    const container = document.getElementById('share-assignment-content');

    try {
      const [session, employees, existingShares] = await Promise.all([
        API.getSession(sessionId),
        API.getEmployees(true),
        API.getSessionShares(sessionId)
      ]);

      this.session = session;
      this.employees = employees;
      this.shares = existingShares;
      this._sortCheckedFirst = false;

      this.renderContent(container, sessionId);
    } catch (err) {
      container.innerHTML = `<article><h3>Error</h3><p>${escapeHtml(err.message)}</p></article>`;
    }
  },

  renderContent(container, sessionId) {
    const session = this.session;
    const employees = this.employees;
    const existingShares = this.shares;
    const computed = API.computeSession(session);
    const shareMap = {};
    existingShares.forEach(s => { shareMap[s.employee_id] = s; });

    // Sort employees: if sort-by-checked, checked first then alpha; otherwise just alpha
    let sortedEmps = [...employees];
    if (this._sortCheckedFirst) {
      sortedEmps.sort((a, b) => {
        const aChecked = !!shareMap[a.id];
        const bChecked = !!shareMap[b.id];
        if (aChecked !== bChecked) return aChecked ? -1 : 1;
        return (a.last_name + a.first_name).localeCompare(b.last_name + b.first_name);
      });
    }

    container.innerHTML = `
      <article style="padding:0.5rem 1rem;">
        <header style="padding:0.5rem 0;">
          <h3 style="margin:0;font-size:1rem;">${session.locations?.name} - ${formatDate(session.session_date)} ${session.shift}</h3>
        </header>

        <div class="session-info-bar" style="padding:0.4rem 0;margin-bottom:0.5rem;gap:1rem;font-size:0.8rem;">
          <span>Target RPA: <strong>${formatCurrency(session.target_rpa || 0)}</strong></span>
          <span>Actual RPA: <strong>${session.actual_rpa != null ? formatCurrency(session.actual_rpa) : 'Not set'}</strong></span>
          <span>Attendance: <strong>${session.attendance || 'Not set'}</strong></span>
          <span>Pool: <strong class="${computed.isQualifying ? 'text-success' : ''}">${formatCurrency(computed.pool)}</strong></span>
          <span>Status: <span class="badge badge-${session.status === 'completed' ? 'success' : 'muted'}">${session.status}</span></span>
        </div>

        ${!computed.isQualifying && session.actual_rpa != null ? '<p class="text-warning" style="margin:0.25rem 0;font-size:0.8rem;">This session did not qualify for commission.</p>' : ''}

        <div style="display:flex;align-items:center;gap:0.75rem;margin-bottom:0.4rem;flex-wrap:wrap;">
          <button class="secondary compact-btn" onclick="ShareAssignmentView.selectAll()">Select All</button>
          <button class="secondary compact-btn" onclick="ShareAssignmentView.deselectAll()">Deselect All</button>
          <span id="share-total-display" style="font-size:0.8rem;">Total shares: 0</span>
          ${computed.pool > 0 ? `<span id="share-per-display" style="font-size:0.8rem;">Per share: $0.00</span>` : ''}
        </div>

        <form id="shares-form" onsubmit="ShareAssignmentView.saveShares(event, '${sessionId}')">
          <table class="shares-compact-table">
            <thead>
              <tr>
                <th style="width:36px;"><input type="checkbox" onchange="ShareAssignmentView.toggleAll(this.checked)"></th>
                <th class="sort-header" onclick="ShareAssignmentView.toggleSort()" title="Sort checked to top">
                  Employee <span class="sort-icon">${this._sortCheckedFirst ? '&#9650;' : '&#9660;'}</span>
                </th>
                <th style="width:50px;">Shares</th>
              </tr>
            </thead>
            <tbody>
              ${sortedEmps.map(e => {
                const existing = shareMap[e.id];
                const checked = !!existing;
                const shareVal = existing?.shares || 1;
                return `
                  <tr class="${checked ? 'row-checked' : ''}">
                    <td><input type="checkbox" name="emp_${e.id}" ${checked ? 'checked' : ''} onchange="ShareAssignmentView.updateTotal();ShareAssignmentView.highlightRow(this)"></td>
                    <td class="emp-name">${escapeHtml(e.last_name)}, ${escapeHtml(e.first_name)}</td>
                    <td><input type="number" step="0.5" min="0" max="3" value="${shareVal}" name="shares_${e.id}" class="share-input-compact" onchange="ShareAssignmentView.updateTotal()"></td>
                  </tr>
                `;
              }).join('')}
            </tbody>
          </table>
          <div style="display:flex;gap:0.75rem;margin-top:0.5rem;">
            <button type="submit">Save Shares</button>
            ${computed.isQualifying ? `<button type="button" class="contrast" onclick="ShareAssignmentView.finalizeSession('${sessionId}')">Finalize & Calculate Payouts</button>` : ''}
          </div>
        </form>
      </article>
    `;

    this.updateTotal();
  },

  toggleSort() {
    this._sortCheckedFirst = !this._sortCheckedFirst;
    // Re-read current checkbox states into shareMap before re-render
    const tempMap = {};
    this.employees.forEach(e => {
      const cb = document.querySelector(`[name="emp_${e.id}"]`);
      const input = document.querySelector(`[name="shares_${e.id}"]`);
      if (cb?.checked) {
        tempMap[e.id] = { employee_id: e.id, shares: parseFloat(input?.value || 1) };
      }
    });
    this.shares = Object.values(tempMap);
    const container = document.getElementById('share-assignment-content');
    this.renderContent(container, this.session.id);
  },

  highlightRow(cb) {
    const row = cb.closest('tr');
    if (row) row.classList.toggle('row-checked', cb.checked);
  },

  updateTotal() {
    let total = 0;
    this.employees.forEach(e => {
      const cb = document.querySelector(`[name="emp_${e.id}"]`);
      const input = document.querySelector(`[name="shares_${e.id}"]`);
      if (cb?.checked) {
        total += parseFloat(input?.value || 1);
      }
    });
    const totalEl = document.getElementById('share-total-display');
    if (totalEl) totalEl.textContent = `Total shares: ${total}`;

    const perEl = document.getElementById('share-per-display');
    if (perEl && this.session) {
      const computed = API.computeSession(this.session);
      perEl.textContent = `Per share: ${formatCurrency(total > 0 ? computed.pool / total : 0)}`;
    }
  },

  selectAll() {
    this.employees.forEach(e => {
      const cb = document.querySelector(`[name="emp_${e.id}"]`);
      if (cb) { cb.checked = true; this.highlightRow(cb); }
    });
    this.updateTotal();
  },

  deselectAll() {
    this.employees.forEach(e => {
      const cb = document.querySelector(`[name="emp_${e.id}"]`);
      if (cb) { cb.checked = false; this.highlightRow(cb); }
    });
    this.updateTotal();
  },

  toggleAll(checked) {
    this.employees.forEach(e => {
      const cb = document.querySelector(`[name="emp_${e.id}"]`);
      if (cb) { cb.checked = checked; this.highlightRow(cb); }
    });
    this.updateTotal();
  },

  async saveShares(e, sessionId) {
    e.preventDefault();
    const shares = [];
    this.employees.forEach(emp => {
      const cb = document.querySelector(`[name="emp_${emp.id}"]`);
      const input = document.querySelector(`[name="shares_${emp.id}"]`);
      if (cb?.checked) {
        shares.push({
          session_id: sessionId,
          employee_id: emp.id,
          shares: parseFloat(input?.value || 1)
        });
      }
    });

    try {
      const existing = await API.getSessionShares(sessionId);
      for (const s of existing) {
        await API.deleteSessionShare(s.id);
      }
      if (shares.length > 0) {
        await API.upsertSessionShares(shares);
      }
      Toast.success(`Saved ${shares.length} share assignments`);
    } catch (err) {
      Toast.error(err.message);
    }
  },

  async finalizeSession(sessionId) {
    const confirmed = await Modal.confirm('Finalize Session',
      'This will calculate and save commission payouts for all assigned shares. Continue?');

    if (!confirmed) return;

    try {
      const results = await API.finalizeSession(sessionId);
      Toast.success('Commission calculated and saved!');
      Confetti.gold();
      Sounds.playCelebration();
      setTimeout(() => { location.hash = `#/session/${sessionId}`; }, 1500);
    } catch (err) {
      Toast.error(err.message);
    }
  }
};
