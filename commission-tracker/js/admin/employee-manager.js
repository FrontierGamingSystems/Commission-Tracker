// Employee Manager - CRUD
const EmployeeManagerView = {
  employees: [],

  async render() {
    return `
      <div class="admin-page">
        <div class="page-header">
          <h2>Employees</h2>
          <button onclick="EmployeeManagerView.showForm()">+ Add Employee</button>
        </div>
        <input type="search" id="emp-search" placeholder="Search employees..." oninput="EmployeeManagerView.filter()">
        <div id="emp-table-container"></div>
      </div>
    `;
  },

  async init() {
    this.employees = await API.getEmployees(false);
    this.renderTable();
  },

  filter() {
    const q = document.getElementById('emp-search').value.toLowerCase();
    const filtered = this.employees.filter(e =>
      (e.first_name + ' ' + e.last_name + ' ' + e.employee_code + ' ' + e.position).toLowerCase().includes(q)
    );
    this.renderTable(filtered);
  },

  renderTable(list) {
    const emps = list || this.employees;
    document.getElementById('emp-table-container').innerHTML = `
      <table>
        <thead>
          <tr>
            <th>ID</th><th>Name</th><th>Position</th><th>Position 2</th>
            <th>Email</th><th>Phone</th><th>Active</th><th></th>
          </tr>
        </thead>
        <tbody>
          ${emps.map(e => `
            <tr class="${e.is_active ? '' : 'inactive-row'}">
              <td>${escapeHtml(e.employee_code)}</td>
              <td>${escapeHtml(e.first_name)} ${escapeHtml(e.last_name)}</td>
              <td>${escapeHtml(e.position)}</td>
              <td>${escapeHtml(e.position2 || '')}</td>
              <td>${escapeHtml(e.email || '')}</td>
              <td>${escapeHtml(e.cell_phone || '')}</td>
              <td>${e.is_active ? 'Yes' : 'No'}</td>
              <td><a href="#" onclick="EmployeeManagerView.showForm('${e.id}');return false">Edit</a></td>
            </tr>
          `).join('')}
        </tbody>
      </table>
    `;
  },

  showForm(id) {
    const emp = id ? this.employees.find(e => e.id === id) : {};
    const positions = ['Flash Runner','Bingo Caller','Bingo Opener','Bingo Manager','Flash Manager','Paymaster'];

    Modal.show(id ? 'Edit Employee' : 'Add Employee', `
      <form id="emp-form" onsubmit="EmployeeManagerView.save(event, '${id || ''}')">
        <div class="grid">
          <label>First Name <input type="text" name="first_name" value="${escapeHtml(emp.first_name || '')}" required></label>
          <label>Last Name <input type="text" name="last_name" value="${escapeHtml(emp.last_name || '')}" required></label>
        </div>
        <div class="grid">
          <label>Employee ID <input type="text" name="employee_code" value="${escapeHtml(emp.employee_code || '')}" required></label>
          <label>Birth Month
            <select name="birth_month">
              <option value="">--</option>
              ${[...Array(12)].map((_, i) => `<option value="${i+1}" ${emp.birth_month === i+1 ? 'selected' : ''}>${new Date(2000, i).toLocaleDateString('en-US',{month:'long'})}</option>`).join('')}
            </select>
          </label>
        </div>
        <div class="grid">
          <label>Position
            <select name="position" required>
              ${positions.map(p => `<option ${emp.position === p ? 'selected' : ''}>${p}</option>`).join('')}
            </select>
          </label>
          <label>Position 2
            <select name="position2">
              <option value="">None</option>
              ${positions.map(p => `<option ${emp.position2 === p ? 'selected' : ''}>${p}</option>`).join('')}
            </select>
          </label>
        </div>
        <label>Email <input type="email" name="email" value="${escapeHtml(emp.email || '')}"></label>
        <label>Cell Phone <input type="tel" name="cell_phone" value="${escapeHtml(emp.cell_phone || '')}"></label>
        <label>
          <input type="checkbox" name="is_active" ${emp.is_active !== false ? 'checked' : ''}> Active
        </label>
        <button type="submit">${id ? 'Update' : 'Add'} Employee</button>
      </form>
    `);
  },

  async save(e, id) {
    e.preventDefault();
    const form = document.getElementById('emp-form');
    const fd = new FormData(form);

    const emp = {
      first_name: fd.get('first_name'),
      last_name: fd.get('last_name'),
      employee_code: fd.get('employee_code'),
      position: fd.get('position'),
      position2: fd.get('position2') || null,
      email: fd.get('email') || null,
      cell_phone: fd.get('cell_phone') || null,
      birth_month: fd.get('birth_month') ? parseInt(fd.get('birth_month')) : null,
      is_active: fd.has('is_active')
    };

    if (id) emp.id = id;

    try {
      await API.upsertEmployee(emp);
      Modal.close();
      Toast.success(id ? 'Employee updated' : 'Employee added');
      this.employees = await API.getEmployees(false);
      this.renderTable();
    } catch (err) {
      Toast.error(err.message);
    }
  }
};
