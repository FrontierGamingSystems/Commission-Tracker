// Reusable modal dialog
const Modal = {
  show(title, bodyHtml, opts = '') {
    const existing = document.getElementById('app-modal');
    if (existing) existing.remove();

    // opts can be a string (footer HTML for backward compat) or object {footer, className}
    let footerHtml = '', className = '';
    if (typeof opts === 'string') {
      // If it looks like a CSS class name (no < or spaces at start), treat as class
      if (opts && !opts.trim().startsWith('<')) className = opts;
      else footerHtml = opts;
    } else if (opts) {
      footerHtml = opts.footer || '';
      className = opts.className || '';
    }

    const modal = document.createElement('dialog');
    modal.id = 'app-modal';
    if (className) modal.classList.add(className);
    modal.innerHTML = `
      <article>
        <header>
          <button aria-label="Close" rel="prev" onclick="Modal.close()"></button>
          <h3>${title}</h3>
        </header>
        <div class="modal-body">${bodyHtml}</div>
        ${footerHtml ? `<footer>${footerHtml}</footer>` : ''}
      </article>
    `;
    document.body.appendChild(modal);
    modal.showModal();
    return modal;
  },

  close() {
    const modal = document.getElementById('app-modal');
    if (modal) {
      modal.close();
      modal.remove();
    }
  },

  confirm(title, message) {
    return new Promise(resolve => {
      const body = `<p>${message}</p>`;
      const footer = `
        <button class="secondary" onclick="Modal.close();Modal._resolve(false)">Cancel</button>
        <button onclick="Modal.close();Modal._resolve(true)">Confirm</button>
      `;
      Modal._resolve = resolve;
      Modal.show(title, body, { footer });
    });
  }
};
