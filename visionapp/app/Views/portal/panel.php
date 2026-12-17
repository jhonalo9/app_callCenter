<div class="portal-top">
  <div>
    <h1>Mis sitios</h1>
    <p>Consulta tus dominios, servicios y gestiona las claves de hosting.</p>
  </div>
  <div class="portal-top-actions">
    <div class="who">
      <strong id="who-name">Cargando...</strong>
      <span id="who-email"></span>
    </div>
    <button class="btn btn-secondary btn-small" id="change-app-password" type="button">
      <span class="material-symbols-outlined" style="font-size:17px;" aria-hidden="true">key</span>
      Cambiar mi contraseña
    </button>
    <button class="btn btn-danger btn-small" id="logout-button" type="button">
      <span class="material-symbols-outlined" style="font-size:17px;" aria-hidden="true">logout</span>
      Salir
    </button>
  </div>
</div>

<div class="stats">
  <div class="card stat-card">
    <div class="stat-value" id="stat-domains">—</div>
    <div class="stat-label">Sitios asignados</div>
  </div>
  <div class="card stat-card">
    <div class="stat-value" id="stat-online">—</div>
    <div class="stat-label">Sitios en línea</div>
  </div>
  <div class="card stat-card">
    <div class="stat-value" id="stat-services">—</div>
    <div class="stat-label">Servicios activos</div>
  </div>
  <div class="card stat-card">
    <div class="stat-value" id="stat-cpanel">—</div>
    <div class="stat-label">Con cPanel / WHM</div>
  </div>
</div>

<div id="domains-container">
  <div class="card empty">Cargando tus sitios...</div>
</div>

<div class="modal-backdrop" id="modal-backdrop" aria-hidden="true">
  <div class="modal" role="dialog" aria-modal="true" aria-labelledby="modal-title">
    <div style="display:flex; align-items:flex-start; justify-content:space-between; gap:10px;">
      <div>
        <h2 id="modal-title"></h2>
        <p class="modal-sub" id="modal-sub"></p>
      </div>
      <button type="button" class="toggle-password" id="modal-close" aria-label="Cerrar" style="flex:0 0 auto;">
        <span class="material-symbols-outlined" aria-hidden="true">close</span>
      </button>
    </div>
    <div class="error-box" id="modal-error" role="alert" style="display:none; margin-bottom:14px;">
      <span class="material-symbols-outlined" aria-hidden="true">error</span>
      <span id="modal-error-text"></span>
    </div>
    <div id="modal-body"></div>
  </div>
</div>

<div class="toast" id="toast" role="status" aria-live="polite"></div>

<script>
  (function () {
    var tokenKey = 'vc_client_token';
    var state = {
      token: null,
      me: null,
      domains: [],
      forceModal: false
    };

    var domainsContainer = document.getElementById('domains-container');
    var whoName = document.getElementById('who-name');
    var whoEmail = document.getElementById('who-email');
    var modalBackdrop = document.getElementById('modal-backdrop');
    var modalTitle = document.getElementById('modal-title');
    var modalSub = document.getElementById('modal-sub');
    var modalBody = document.getElementById('modal-body');
    var modalError = document.getElementById('modal-error');
    var modalErrorText = document.getElementById('modal-error-text');
    var modalClose = document.getElementById('modal-close');
    var toastEl = document.getElementById('toast');
    var toastTimer = null;

    function getToken() {
      try { return sessionStorage.getItem(tokenKey); } catch (e) { return null; }
    }

    function setToken(token) {
      state.token = token;
      try {
        if (token) {
          sessionStorage.setItem(tokenKey, token);
        } else {
          sessionStorage.removeItem(tokenKey);
        }
      } catch (e) {}
    }

    function logout() {
      setToken(null);
      window.location.replace('/clientes');
    }

    function escapeHtml(value) {
      return String(value === null || value === undefined ? '' : value)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#039;');
    }

    function fmt(value) {
      if (value === null || value === undefined || value === '') return '—';
      if (typeof value === 'boolean') return value ? 'Sí' : 'No';
      return String(value);
    }

    function kv(label, value) {
      return '<div class="kv"><span class="kv-label">' + escapeHtml(label) + '</span><span class="kv-value">' + escapeHtml(fmt(value)) + '</span></div>';
    }

    function badge(text, color) {
      return '<span class="badge badge-' + color + '">' + escapeHtml(text) + '</span>';
    }

    function showToast(message, type) {
      if (!toastEl) return;
      toastEl.textContent = message;
      toastEl.className = 'toast show ' + (type || 'success');
      if (toastTimer) clearTimeout(toastTimer);
      toastTimer = setTimeout(function () {
        toastEl.className = 'toast ' + (type || 'success');
      }, 3600);
    }

    async function apiFetch(path, options) {
      options = options || {};
      var headers = options.headers || {};
      headers['Accept'] = 'application/json';
      if (options.body && !headers['Content-Type']) {
        headers['Content-Type'] = 'application/json';
      }
      if (state.token) {
        headers['Authorization'] = 'Bearer ' + state.token;
      }
      options.headers = headers;

      var response;
      try {
        response = await fetch(path, options);
      } catch (e) {
        throw new Error('No se pudo conectar con el servidor. Revisa tu conexión e intenta nuevamente.');
      }

      var data = {};
      try { data = await response.json(); } catch (e) {}

      if (response.status === 401) {
        setToken(null);
        window.location.replace('/clientes');
        throw new Error(data.message || 'Tu sesión expiró.');
      }

      if (!response.ok || data.ok === false) {
        throw new Error(data.message || 'No se pudo completar la operación.');
      }

      return data;
    }

    function renderMe() {
      var me = state.me || {};
      whoName.textContent = me.name || me.email || 'Cliente';
      whoEmail.textContent = me.email || '';
    }

    function renderStats() {
      var domains = state.domains || [];
      var online = domains.filter(function (d) { return !!d.online; }).length;
      var services = 0;
      var withCpanel = 0;

      domains.forEach(function (site) {
        if (Array.isArray(site.services)) {
          site.services.forEach(function (service) {
            if (service && service.active) services++;
          });
        }
        if (site.cpanel) withCpanel++;
      });

      document.getElementById('stat-domains').textContent = String(domains.length);
      document.getElementById('stat-online').textContent = String(online);
      document.getElementById('stat-services').textContent = String(services);
      document.getElementById('stat-cpanel').textContent = String(withCpanel);
    }

    function renderGeneral(site) {
      var html = '<div class="sub-section"><h3>Datos generales</h3><div class="kv-grid">';
      html += kv('Dominio', site.domain);
      html += kv('Cliente', site.client_name);
      html += kv('Estado del dominio', site.status);
      html += kv('Sitio en línea', site.online);
      html += kv('Mantenimiento', site.maintenance_status);
      html += kv('Renovación automática', site.auto_renew);
      html += kv('Registro', site.registration_date);
      html += kv('Vencimiento', site.expiration_date);
      html += kv('Proveedor', site.provider);
      html += kv('Hosting', site.hosting_info);
      html += kv('Registrador', site.registrar);
      html += kv('Servidores DNS', site.dns_servers);
      html += kv('Plugins', site.plugins);
      html += kv('Licencias', site.licenses);
      html += kv('Teléfono', site.phone);
      html += kv('Teléfono de actualización', site.update_phone);
      html += kv('Correo de contacto', site.email);
      html += kv('Correos corporativos', site.corporate_emails);
      html += kv('Correos adicionales', site.emails);
      html += kv('Notas del dominio', site.domain_notes);
      html += kv('Notas de actualización', site.update_notes);
      html += kv('Último contacto', site.last_contact);
      html += '</div></div>';
      return html;
    }

    function renderServices(site) {
      var services = Array.isArray(site.services) ? site.services : [];
      var html = '<div class="sub-section"><h3>Servicios</h3><div class="table-wrap"><table><thead><tr><th>Servicio</th><th>Detalle</th><th>Estado</th></tr></thead><tbody>';
      if (!services.length) {
        html += '<tr><td colspan="3" class="muted">Sin servicios registrados.</td></tr>';
      } else {
        services.forEach(function (service) {
          var active = service && service.active;
          html += '<tr><td>' + escapeHtml(fmt(service.name)) + '</td><td>' + escapeHtml(fmt(service.detail)) + '</td><td>' + (active ? badge('Activo', 'green') : badge('Inactivo', 'red')) + '</td></tr>';
        });
      }
      html += '</tbody></table></div></div>';
      return html;
    }

    function renderMonitoring(site) {
      var m = site.monitoring;
      if (!m) return '';
      var html = '<div class="sub-section"><h3>Monitoreo</h3><div class="kv-grid">';
      html += kv('Estado de la web', m.status);
      html += kv('Última verificación', m.last_checked_at);
      html += kv('Código HTTP', m.http_code);
      html += kv('Fallos consecutivos', m.consecutive_failures);
      html += kv('Última notificación', m.last_notified_status);
      html += kv('Error', m.error);
      html += kv('Actualizado', m.updated_at);
      html += '</div></div>';
      return html;
    }

    function renderCpanel(site) {
      var cp = site.cpanel;
      var html = '<div class="sub-section"><h3>cPanel / Hosting real</h3>';
      if (!cp) {
        html += '<p class="muted">Sin conexión cPanel/WHM activa para este sitio.</p></div>';
        return html;
      }

      html += '<div class="kv-grid">';
      html += kv('Etiqueta', cp.label);
      html += kv('Servidor', cp.host);
      html += kv('Puerto', cp.port);
      html += kv('Usuario', cp.username);
      html += kv('Dominio principal', cp.primary_domain);
      html += kv('Estado', cp.status);
      html += kv('Última verificación', cp.last_checked_at);
      html += kv('Última sincronización', cp.last_synced_at);
      if (cp.quota) {
        html += kv('Cuota', fmt(cp.quota.used_mb) + ' / ' + fmt(cp.quota.limit_mb) + ' MB (' + fmt(cp.quota.percent) + '%)');
      }
      html += '</div>';

      var cpDomains = Array.isArray(cp.domains) ? cp.domains : [];
      if (cpDomains.length) {
        html += '<h3 style="margin-top:14px;">Dominios en cPanel</h3><div class="table-wrap"><table><thead><tr><th>Dominio</th><th>Tipo</th><th>Directorio</th></tr></thead><tbody>';
        cpDomains.forEach(function (item) {
          html += '<tr><td>' + escapeHtml(fmt(item.domain)) + '</td><td>' + escapeHtml(fmt(item.type)) + '</td><td>' + escapeHtml(fmt(item.docroot)) + '</td></tr>';
        });
        html += '</tbody></table></div>';
      }

      var cpEmails = Array.isArray(cp.emails) ? cp.emails : [];
      if (cpEmails.length) {
        html += '<h3 style="margin-top:14px;">Correos en cPanel</h3><div class="table-wrap"><table><thead><tr><th>Correo</th><th>Uso</th><th></th></tr></thead><tbody>';
        cpEmails.forEach(function (item) {
          var usage = fmt(item.disk_used_mb) + ' / ' + fmt(item.disk_limit_mb) + ' MB';
          html += '<tr><td>' + escapeHtml(fmt(item.email)) + '</td><td>' + escapeHtml(usage) + '</td><td><button class="btn btn-secondary btn-small" type="button" data-action="email-password" data-domain="' + escapeHtml(site.domain) + '" data-email="' + escapeHtml(fmt(item.email)) + '">Cambiar clave</button></td></tr>';
        });
        html += '</tbody></table></div>';
      }

      var certs = Array.isArray(cp.ssl) ? cp.ssl : [];
      if (certs.length) {
        html += '<h3 style="margin-top:14px;">Certificados SSL</h3><div class="table-wrap"><table><thead><tr><th>Dominio</th><th>Emisor</th><th>Vence</th></tr></thead><tbody>';
        certs.forEach(function (cert) {
          html += '<tr><td>' + escapeHtml(fmt(cert.domain)) + '</td><td>' + escapeHtml(fmt(cert.issuer)) + '</td><td>' + escapeHtml(fmt(cert.valid_until)) + '</td></tr>';
        });
        html += '</tbody></table></div>';
      }

      if (cp.credential_type === 'whm') {
        html += '<div class="actions" style="margin-top:14px;">';
        html += '<button class="btn btn-secondary btn-small" type="button" data-action="whm-password" data-domain="' + escapeHtml(site.domain) + '">Cambiar clave cPanel</button>';
        html += '<button class="btn btn-secondary btn-small" type="button" data-action="whm-suspend" data-domain="' + escapeHtml(site.domain) + '">Suspender hosting</button>';
        html += '<button class="btn btn-secondary btn-small" type="button" data-action="whm-unsuspend" data-domain="' + escapeHtml(site.domain) + '">Reactivar hosting</button>';
        html += '</div>';
      }

      if (cp.error) {
        html += '<p class="error-box" style="margin-top:12px;"><span class="material-symbols-outlined" aria-hidden="true">error</span><span>' + escapeHtml(cp.error) + '</span></p>';
      }

      html += '</div>';
      return html;
    }

    function renderSite(site) {
      var badges = '';
      if (site.online) {
        badges += badge('En línea', 'green');
      } else {
        badges += badge('Sin conexión', 'red');
      }
      if (site.status) {
        badges += badge(fmt(site.status), 'blue');
      }
      if (site.maintenance_status && site.maintenance_status !== 'Ninguno' && site.maintenance_status !== 'No') {
        badges += badge('Mantenimiento: ' + fmt(site.maintenance_status), 'amber');
      }
      if (site.cpanel) {
        badges += badge('cPanel / WHM', 'green');
      }

      var html = '<details class="card site-card">';
      html += '<summary class="site-head"><div><div class="site-title"><h2 class="site-domain">' + escapeHtml(fmt(site.domain)) + '</h2><div class="badges">' + badges + '</div></div><div class="muted" style="margin-top:6px;">' + escapeHtml(fmt(site.client_name)) + '</div></div><span class="material-symbols-outlined chevron" aria-hidden="true">expand_more</span></summary>';
      html += '<div class="site-body">';
      html += renderGeneral(site);
      html += renderServices(site);
      html += renderMonitoring(site);
      html += renderCpanel(site);
      html += '</div></details>';
      return html;
    }

    function renderDomains() {
      var domains = state.domains || [];
      renderStats();

      if (!domains.length) {
        domainsContainer.innerHTML = '<div class="card empty">No tienes sitios asignados a esta cuenta.</div>';
        return;
      }

      var html = '<div class="toolbar"><h2>Detalle de sitios</h2><span class="muted">' + domains.length + ' sitio' + (domains.length === 1 ? '' : 's') + '</span></div>';
      domains.forEach(function (site) {
        html += renderSite(site);
      });
      domainsContainer.innerHTML = html;
    }

    async function loadMe() {
      var me = await apiFetch('/api/me');
      state.me = me;
      renderMe();
      return me;
    }

    async function loadDomains() {
      var data = await apiFetch('/api/domains');
      state.domains = Array.isArray(data.domains) ? data.domains : [];
      renderDomains();
    }

    function clearModalError() {
      modalError.style.display = 'none';
      modalErrorText.textContent = '';
    }

    function setModalError(message) {
      modalErrorText.textContent = message;
      modalError.style.display = 'flex';
    }

    function closeModal() {
      if (state.forceModal) return;
      modalBackdrop.classList.remove('open');
      modalBackdrop.setAttribute('aria-hidden', 'true');
      document.body.style.overflow = '';
    }

    function showModal(options) {
      clearModalError();
      modalTitle.textContent = options.title || '';
      modalSub.textContent = options.subtitle || '';
      modalBody.innerHTML = options.body || '';
      state.forceModal = !!options.force;
      modalClose.style.display = state.forceModal ? 'none' : 'inline-flex';
      modalBackdrop.classList.add('open');
      modalBackdrop.setAttribute('aria-hidden', 'false');
      document.body.style.overflow = 'hidden';

      var form = modalBody.querySelector('form');
      if (form) {
        form.addEventListener('submit', function (event) {
          event.preventDefault();
          submitModalForm(form);
        });
      }

      var cancel = modalBody.querySelector('[data-modal-cancel]');
      if (cancel) {
        cancel.addEventListener('click', closeModal);
      }
    }

    function passwordFields() {
      return '' +
        '<div class="field"><label for="modal-current-password">Contraseña actual de la app</label><input id="modal-current-password" name="current_password" type="password" required autocomplete="current-password"></div>' +
        '<div class="field"><label for="modal-new-password">Nueva contraseña</label><input id="modal-new-password" name="new_password" type="password" required minlength="8" autocomplete="new-password" placeholder="Mínimo 8 caracteres"></div>' +
        '<div class="field"><label for="modal-confirm-password">Confirmar nueva contraseña</label><input id="modal-confirm-password" name="confirm_password" type="password" required minlength="8" autocomplete="new-password"></div>';
    }

    function openEmailPasswordModal(domain, email) {
      var body = '<form>' +
        '<input type="hidden" name="mode" value="email">' +
        '<input type="hidden" name="domain" value="' + escapeHtml(domain) + '">' +
        '<input type="hidden" name="email" value="' + escapeHtml(email) + '">' +
        '<div class="field"><label>Correo</label><input type="text" value="' + escapeHtml(email) + '" readonly></div>' +
        '<div class="field"><label for="modal-new-password">Nueva contraseña</label><input id="modal-new-password" name="new_password" type="password" required minlength="8" autocomplete="new-password" placeholder="Mínimo 8 caracteres"></div>' +
        '<div class="field"><label for="modal-confirm-password">Confirmar nueva contraseña</label><input id="modal-confirm-password" name="confirm_password" type="password" required minlength="8" autocomplete="new-password"></div>' +
        '<div class="modal-actions"><button type="button" class="btn btn-secondary" data-modal-cancel>Cancelar</button><button type="submit" class="btn">Guardar</button></div>' +
        '</form>';
      showModal({ title: 'Cambiar clave de correo', subtitle: 'Dominio: ' + domain, body: body });
    }

    function openWhmPasswordModal(domain) {
      var body = '<form>' +
        '<input type="hidden" name="mode" value="whm-password">' +
        '<input type="hidden" name="domain" value="' + escapeHtml(domain) + '">' +
        '<div class="field"><label>Dominio</label><input type="text" value="' + escapeHtml(domain) + '" readonly></div>' +
        passwordFields() +
        '<div class="modal-actions"><button type="button" class="btn btn-secondary" data-modal-cancel>Cancelar</button><button type="submit" class="btn">Guardar</button></div>' +
        '</form>';
      showModal({ title: 'Cambiar clave de cuenta cPanel', subtitle: 'Dominio: ' + domain, body: body });
    }

    function openWhmStatusModal(domain, action) {
      var isSuspend = action === 'whm-suspend';
      var body = '<form>' +
        '<input type="hidden" name="mode" value="' + escapeHtml(action) + '">' +
        '<input type="hidden" name="domain" value="' + escapeHtml(domain) + '">' +
        '<div class="field"><label>Dominio</label><input type="text" value="' + escapeHtml(domain) + '" readonly></div>' +
        '<div class="field"><label for="modal-current-password">Contraseña actual de la app</label><input id="modal-current-password" name="current_password" type="password" required autocomplete="current-password"></div>' +
        '<p class="muted" style="margin:0;">' + (isSuspend ? 'El sitio quedará suspendido hasta que lo reactives.' : 'El sitio será reactivado en el servidor.') + '</p>' +
        '<div class="modal-actions"><button type="button" class="btn btn-secondary" data-modal-cancel>Cancelar</button><button type="submit" class="btn ' + (isSuspend ? 'btn-danger' : '') + '">' + (isSuspend ? 'Suspender hosting' : 'Reactivar hosting') + '</button></div>' +
        '</form>';
      showModal({ title: isSuspend ? 'Suspender hosting' : 'Reactivar hosting', subtitle: 'Dominio: ' + domain, body: body });
    }

    function openAppPasswordModal(force) {
      var body = '<form>' +
        '<input type="hidden" name="mode" value="app-password">' +
        passwordFields() +
        (force ? '' : '<div class="modal-actions"><button type="button" class="btn btn-secondary" data-modal-cancel>Cancelar</button><button type="submit" class="btn">Guardar</button></div>') +
        (force ? '<div class="modal-actions"><button type="submit" class="btn">Cambiar contraseña</button></div>' : '') +
        '</form>';
      showModal({
        title: force ? 'Cambia tu contraseña' : 'Cambiar mi contraseña',
        subtitle: force ? 'Tu cuenta usa una contraseña temporal. Debes cambiarla para continuar.' : 'Actualiza la contraseña de acceso a la app y al portal.',
        body: body,
        force: !!force
      });
    }

    async function submitModalForm(form) {
      clearModalError();

      var formData = new FormData(form);
      var mode = String(formData.get('mode') || '');
      var currentPassword = String(formData.get('current_password') || '');
      var newPassword = String(formData.get('new_password') || '');
      var confirmPassword = String(formData.get('confirm_password') || '');
      var domain = String(formData.get('domain') || '');
      var email = String(formData.get('email') || '');
      var submitButton = form.querySelector('button[type="submit"]');
      var originalText = submitButton ? submitButton.textContent : '';

      if (mode === 'app-password' || mode === 'whm-password' || mode === 'email') {
        if (newPassword.length < 8) {
          setModalError('La nueva contraseña debe tener al menos 8 caracteres.');
          return;
        }
        if (newPassword !== confirmPassword) {
          setModalError('La confirmación de la contraseña no coincide.');
          return;
        }
      }

      if (submitButton) {
        submitButton.disabled = true;
        submitButton.textContent = 'Guardando...';
      }

      try {
        var result;
        if (mode === 'app-password') {
          result = await apiFetch('/api/auth/change-password', {
            method: 'POST',
            body: JSON.stringify({ current_password: currentPassword, new_password: newPassword })
          });
          if (result.token) {
            setToken(result.token);
          }
          state.forceModal = false;
          closeModal();
          showToast(result.message || 'Contraseña actualizada correctamente.', 'success');
          await loadMe();
          await loadDomains();
        } else if (mode === 'email') {
          result = await apiFetch('/api/cpanel/email-password', {
            method: 'POST',
            body: JSON.stringify({ domain: domain, email: email, new_password: newPassword })
          });
          closeModal();
          showToast(result.message || 'Contraseña del correo actualizada.', 'success');
          await loadDomains();
        } else if (mode === 'whm-password') {
          result = await apiFetch('/api/cpanel/account-password', {
            method: 'POST',
            body: JSON.stringify({ domain: domain, current_password: currentPassword, new_password: newPassword })
          });
          closeModal();
          showToast(result.message || 'Contraseña de cPanel actualizada.', 'success');
          await loadDomains();
        } else if (mode === 'whm-suspend' || mode === 'whm-unsuspend') {
          var endpoint = mode === 'whm-suspend' ? '/api/cpanel/suspend' : '/api/cpanel/unsuspend';
          result = await apiFetch(endpoint, {
            method: 'POST',
            body: JSON.stringify({ domain: domain, current_password: currentPassword })
          });
          closeModal();
          showToast(result.message || 'Acción completada.', 'success');
          await loadDomains();
        }
      } catch (error) {
        setModalError(error.message || 'No se pudo completar la operación.');
      } finally {
        if (submitButton && document.body.contains(submitButton)) {
          submitButton.disabled = false;
          submitButton.textContent = originalText;
        }
      }
    }

    document.addEventListener('click', function (event) {
      var target = event.target.closest ? event.target.closest('[data-action]') : null;
      if (!target) return;
      var action = target.getAttribute('data-action');
      var domain = target.getAttribute('data-domain') || '';
      if (action === 'email-password') {
        openEmailPasswordModal(domain, target.getAttribute('data-email') || '');
      } else if (action === 'whm-password') {
        openWhmPasswordModal(domain);
      } else if (action === 'whm-suspend') {
        openWhmStatusModal(domain, 'whm-suspend');
      } else if (action === 'whm-unsuspend') {
        openWhmStatusModal(domain, 'whm-unsuspend');
      }
    });

    modalClose.addEventListener('click', closeModal);
    modalBackdrop.addEventListener('click', function (event) {
      if (event.target === modalBackdrop) closeModal();
    });
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape') closeModal();
    });

    document.getElementById('change-app-password').addEventListener('click', function () {
      openAppPasswordModal(false);
    });
    document.getElementById('logout-button').addEventListener('click', logout);

    async function init() {
      setToken(getToken());
      if (!state.token) {
        window.location.replace('/clientes');
        return;
      }

      try {
        var me = await loadMe();
        if (me.must_change_password) {
          openAppPasswordModal(true);
          return;
        }
        await loadDomains();
      } catch (error) {
        if (state.token) {
          showToast(error.message || 'No se pudo cargar el portal.', 'error');
        }
      }
    }

    init();
  })();
</script>
