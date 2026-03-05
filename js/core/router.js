// Hash-based SPA Router
const Router = {
  routes: {},
  currentView: null,

  register(hash, viewModule) {
    this.routes[hash] = viewModule;
  },

  async navigate(hash) {
    if (!hash || hash === '#' || hash === '#/') hash = isAdmin() ? '#/admin' : '#/rewards';

    // Redirect old employee routes to #/rewards
    const oldEmployeeRoutes = ['#/dashboard', '#/leaderboard', '#/heatmap', '#/history', '#/profile', '#/cards'];
    if (!isAdmin() && oldEmployeeRoutes.includes(hash)) hash = '#/rewards';

    // Find matching route (supports :id params)
    let matchedRoute = null;
    let params = {};

    for (const pattern of Object.keys(this.routes)) {
      const regex = new RegExp('^' + pattern.replace(/:([^/]+)/g, '([^/]+)') + '$');
      const match = hash.match(regex);
      if (match) {
        matchedRoute = pattern;
        const paramNames = [...pattern.matchAll(/:([^/]+)/g)].map(m => m[1]);
        paramNames.forEach((name, i) => { params[name] = match[i + 1]; });
        break;
      }
    }

    if (!matchedRoute) {
      document.getElementById('app-content').innerHTML = '<h2>Page not found</h2>';
      return;
    }

    // Admin route guard
    if (matchedRoute.startsWith('#/admin') && !isAdmin()) {
      document.getElementById('app-content').innerHTML = '<h2>Access Denied</h2><p>Admin access required.</p>';
      return;
    }

    const view = this.routes[matchedRoute];
    const container = document.getElementById('app-content');

    try {
      container.innerHTML = '<div aria-busy="true" style="text-align:center;padding:3rem;">Loading...</div>';
      if (typeof view.render === 'function') {
        container.innerHTML = await view.render(params);
      }
      if (typeof view.init === 'function') {
        await view.init(params);
      }
      this.currentView = matchedRoute;
    } catch (err) {
      console.error('Router error:', err);
      container.innerHTML = `<article><h3>Error loading page</h3><p>${escapeHtml(err.message)}</p></article>`;
    }

    // Update nav active state
    document.querySelectorAll('nav a').forEach(a => {
      a.classList.toggle('active', a.getAttribute('href') === hash);
    });
  },

  start() {
    window.addEventListener('hashchange', () => this.navigate(location.hash));
    this.navigate(location.hash || (isAdmin() ? '#/admin' : '#/rewards'));
  }
};
