// Session Manager - Create sessions, enter results
const SessionManagerView = {
  sessions: [],
  locations: [],

  async render() {
    return `
      <div class="admin-page">
        <div class="page-header">
          <h2>Sessions</h2>
          <div>
            <button class="secondary" onclick="SessionManagerView.quickCreateWeek()">Quick Create Week</button>
            <button onclick="SessionManagerView.showCreateForm()">+ New Session</button>
          </div>
        </div>
        <div class="session-filters">
          <select id="session-filter-location" onchange="SessionManagerView.load()">
            <option value="">All Locations</option>
          </select>
          <select id="session-filter-status" onchange="SessionManagerView.load()">
            <option value="">All Status</option>
            <option value="scheduled">Scheduled</option>
            <option value="completed">Completed</option>
            <option value="cancelled">Cancelled</option>
          </select>
        </div>
        <div id="sessions-table-container"></div>
      </div>
    `;
  },

  async init() {
    this.locations = await API.getLocations();
    const locSelect = document.getElementById('session-filter-location');
    this.locations.forEach(l => {
      locSelect.innerHTML += `<option value="${l.id}">${l.name}</option>`;
    });
    await this.load();
  },

  async load() {
    const locationId = document.getElementById('session-filter-location').value;
    const status = document.getElementById('session-filter-status').value;
    this.sessions = await API.getSessions({ locationId: locationId || undefined, status: status || undefined });
    this.renderTable();
  },

  renderTable() {
    const container = document.getElementById('sessions-table-container');
    container.innerHTML = `
      <table>
        <thead>
          <tr><th>Date</th><th>Day</th><th>Location</th><th>Shift</th><th>Threshold</th><th>Actual RPA</th><th>Attend.</th><th>Pool</th><th>Status</th><th></th></tr>
        </thead>
        <tbody>
          ${this.sessions.map(s => {
            const computed = API.computeSession(s);
            return `
              <tr>
                <td>${formatDateShort(s.session_date)}</td>
                <td>${dayName(s.day_of_week)}</td>
                <td>${s.locations?.short_code || ''}</td>
                <td>${s.shift}</td>
                <td>${formatCurrency(computed.threshold)}</td>
                <td>${s.actual_rpa != null ? formatCurrency(s.actual_rpa) : '-'}</td>
                <td>${s.attendance || '-'}</td>
                <td class="${computed.isQualifying ? 'text-success' : ''}">${formatCurrency(computed.pool)}</td>
                <td><span class="badge badge-${s.status === 'completed' ? 'success' : s.status === 'cancelled' ? 'error' : 'muted'}">${s.status}</span></td>
                <td>
                  <a href="#" onclick="SessionManagerView.showEditForm('${s.id}');return false">Edit</a>
                  ${s.status !== 'completed' ? ` | <a href="#/admin/sessions/${s.id}">Shares</a>` : ` | <a href="#/session/${s.id}">View</a>`}
                </td>
              </tr>
            `;
          }).join('')}
        </tbody>
      </table>
    `;
  },

  showCreateForm() {
    Modal.show('New Session', `
      <form id="session-form" onsubmit="SessionManagerView.create(event)">
        <div class="grid">
          <label>Date <input type="date" name="session_date" required></label>
          <label>Shift
            <select name="shift" required>
              <option value="PM">PM</option>
              <option value="AM">AM</option>
            </select>
          </label>
        </div>
        <label>Location
          <select name="location_id" required>
            ${this.locations.map(l => `<option value="${l.id}">${l.name}</option>`).join('')}
          </select>
        </label>
        <button type="submit">Create Session</button>
      </form>
    `);
  },

  async create(e) {
    e.preventDefault();
    const fd = new FormData(document.getElementById('session-form'));
    const date = fd.get('session_date');
    const dow = new Date(date + 'T00:00:00').getDay();

    // Get RPA defaults for this day/location/shift
    const defaults = await API.getRpaDefaults();
    const match = defaults.find(d =>
      d.location_id === fd.get('location_id') && d.day_of_week === dow && d.shift === fd.get('shift')
    );

    const session = {
      session_date: date,
      shift: fd.get('shift'),
      location_id: fd.get('location_id'),
      day_of_week: dow,
      target_rpa: match?.target_rpa || 0,
      comm_rate: 0.15
    };

    try {
      await API.createSession(session);
      Modal.close();
      Toast.success('Session created');
      await this.load();
    } catch (err) {
      Toast.error(err.message);
    }
  },

  showEditForm(id) {
    const s = this.sessions.find(s => s.id === id);
    if (!s) return;

    Modal.show('Edit Session - ' + formatDateShort(s.session_date), `
      <form id="session-edit-form" onsubmit="SessionManagerView.update(event, '${id}')">
        <p><strong>${s.locations?.name}</strong> | ${dayName(s.day_of_week)} ${s.shift}</p>
        <label>Target RPA <input type="number" step="0.01" name="target_rpa" value="${s.target_rpa || ''}"></label>
        <hr>
        <h4>Session Results</h4>
        <div class="grid">
          <label>Actual RPA <input type="number" step="0.01" name="actual_rpa" value="${s.actual_rpa || ''}"></label>
          <label>Attendance <input type="number" name="attendance" value="${s.attendance || ''}"></label>
        </div>
        <label>Status
          <select name="status">
            <option value="scheduled" ${s.status === 'scheduled' ? 'selected' : ''}>Scheduled</option>
            <option value="completed" ${s.status === 'completed' ? 'selected' : ''}>Completed</option>
            <option value="cancelled" ${s.status === 'cancelled' ? 'selected' : ''}>Cancelled</option>
          </select>
        </label>
        <button type="submit">Update Session</button>
      </form>
    `);
  },

  async update(e, id) {
    e.preventDefault();
    const fd = new FormData(document.getElementById('session-edit-form'));
    const updates = {
      target_rpa: fd.get('target_rpa') ? parseFloat(fd.get('target_rpa')) : null,
      actual_rpa: fd.get('actual_rpa') ? parseFloat(fd.get('actual_rpa')) : null,
      attendance: fd.get('attendance') ? parseInt(fd.get('attendance')) : null,
      status: fd.get('status')
    };

    try {
      await API.updateSession(id, updates);
      Modal.close();
      Toast.success('Session updated');
      await this.load();
    } catch (err) {
      Toast.error(err.message);
    }
  },

  async quickCreateWeek() {
    Modal.show('Quick Create Week', `
      <form id="quick-week-form" onsubmit="SessionManagerView.createWeek(event)">
        <label>Week starting (Monday)
          <input type="date" name="week_start" required>
        </label>
        <p style="font-size:0.85rem;color:var(--pico-muted-color);">
          This will create all 9 sessions for the week (SC: Fri PM, Sat AM/PM, Sun AM/PM, Mon PM; RWC: Tue/Wed/Thu PM)
          with RPA defaults auto-populated.
        </p>
        <button type="submit">Create All Sessions</button>
      </form>
    `);
  },

  async createWeek(e) {
    e.preventDefault();
    const fd = new FormData(document.getElementById('quick-week-form'));
    const monday = new Date(fd.get('week_start') + 'T00:00:00');

    // Ensure it's a Monday
    if (monday.getDay() !== 1) {
      Toast.error('Please select a Monday');
      return;
    }

    const defaults = await API.getRpaDefaults();
    const schedule = [
      // SC sessions
      { dayOffset: -1, dow: 0, shift: 'AM', loc: 'SC' },  // Sunday AM
      { dayOffset: -1, dow: 0, shift: 'PM', loc: 'SC' },  // Sunday PM
      { dayOffset: 0,  dow: 1, shift: 'PM', loc: 'SC' },  // Monday PM
      { dayOffset: 4,  dow: 5, shift: 'PM', loc: 'SC' },  // Friday PM
      { dayOffset: 5,  dow: 6, shift: 'AM', loc: 'SC' },  // Saturday AM
      { dayOffset: 5,  dow: 6, shift: 'PM', loc: 'SC' },  // Saturday PM
      // RWC sessions
      { dayOffset: 1, dow: 2, shift: 'PM', loc: 'RWC' },  // Tuesday PM
      { dayOffset: 2, dow: 3, shift: 'PM', loc: 'RWC' },  // Wednesday PM
      { dayOffset: 3, dow: 4, shift: 'PM', loc: 'RWC' },  // Thursday PM
    ];

    let created = 0;
    for (const s of schedule) {
      const date = new Date(monday);
      date.setDate(date.getDate() + s.dayOffset);
      const dateStr = date.toISOString().split('T')[0];
      const loc = this.locations.find(l => l.short_code === s.loc);
      if (!loc) continue;

      const match = defaults.find(d => d.location_id === loc.id && d.day_of_week === s.dow && d.shift === s.shift);

      try {
        await API.createSession({
          session_date: dateStr,
          shift: s.shift,
          location_id: loc.id,
          day_of_week: s.dow,
          target_rpa: match?.target_rpa || 0,
          comm_rate: 0.15
        });
        created++;
      } catch (err) {
        // Skip duplicates
        if (!err.message?.includes('duplicate')) console.error(err);
      }
    }

    Modal.close();
    Toast.success(`Created ${created} sessions`);
    await this.load();
  }
};
