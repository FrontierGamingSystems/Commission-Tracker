// RPA Configuration - Target RPA per location, day, and shift
const RpaConfigView = {
  defaults: [],
  locations: [],

  async render() {
    return `
      <div class="admin-page">
        <h2>Target RPA Configuration</h2>
        <p>Set the target RPA for each event type. Sessions created for these day/shift combos will use these defaults.</p>
        <div id="rpa-config-content"></div>
      </div>
    `;
  },

  async init() {
    this.locations = await API.getLocations();
    this.defaults = await API.getRpaDefaults();
    this.renderConfig();
  },

  renderConfig() {
    const container = document.getElementById('rpa-config-content');

    const byLocation = {};
    this.locations.forEach(l => { byLocation[l.id] = { location: l, items: [] }; });
    this.defaults.forEach(d => {
      if (byLocation[d.location_id]) {
        byLocation[d.location_id].items.push(d);
      }
    });

    container.innerHTML = Object.values(byLocation).map(group => `
      <article>
        <header><h3>${group.location.name} (${group.location.short_code})</h3></header>
        <table>
          <thead>
            <tr><th>Day</th><th>Shift</th><th>Target RPA</th><th></th></tr>
          </thead>
          <tbody>
            ${group.items.map(d => `
              <tr>
                <td>${dayName(d.day_of_week)}</td>
                <td>${d.shift}</td>
                <td>
                  <input type="number" step="1" value="${d.target_rpa || 0}" id="target-${d.id}" class="compact-input">
                </td>
                <td><button class="secondary compact-btn" onclick="RpaConfigView.save('${d.id}')">Save</button></td>
              </tr>
            `).join('')}
          </tbody>
        </table>
        <button class="secondary" onclick="RpaConfigView.showAddForm('${group.location.id}')">+ Add Day/Shift</button>
      </article>
    `).join('');
  },

  async save(id) {
    const target = parseFloat(document.getElementById(`target-${id}`).value);
    const item = this.defaults.find(d => d.id === id);
    if (!item) return;

    try {
      await API.upsertRpaDefault({ id, location_id: item.location_id, day_of_week: item.day_of_week, shift: item.shift, target_rpa: target });
      Toast.success('Saved');
      this.defaults = await API.getRpaDefaults();
      this.renderConfig();
    } catch (err) {
      Toast.error(err.message);
    }
  },

  showAddForm(locationId) {
    Modal.show('Add RPA Default', `
      <form onsubmit="RpaConfigView.addDefault(event, '${locationId}')">
        <label>Day of Week
          <select name="day_of_week" required>
            ${[0,1,2,3,4,5,6].map(d => `<option value="${d}">${dayName(d)}</option>`).join('')}
          </select>
        </label>
        <label>Shift
          <select name="shift" required>
            <option value="PM">PM</option>
            <option value="AM">AM</option>
          </select>
        </label>
        <label>Target RPA <input type="number" step="1" name="target_rpa" required></label>
        <button type="submit">Add</button>
      </form>
    `);
  },

  async addDefault(e, locationId) {
    e.preventDefault();
    const fd = new FormData(e.target);
    try {
      await API.upsertRpaDefault({
        location_id: locationId,
        day_of_week: parseInt(fd.get('day_of_week')),
        shift: fd.get('shift'),
        target_rpa: parseFloat(fd.get('target_rpa'))
      });
      Modal.close();
      Toast.success('Added');
      this.defaults = await API.getRpaDefaults();
      this.renderConfig();
    } catch (err) {
      Toast.error(err.message);
    }
  }
};
