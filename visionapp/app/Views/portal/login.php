<div class="auth-wrap">
  <section class="auth-card">
    <div>
      <h1>Portal de clientes</h1>
      <p class="subtitle">Ingresa con las mismas credenciales de la aplicación móvil.</p>
    </div>

    <div class="error-box" id="login-error" role="alert" style="display:none;">
      <span class="material-symbols-outlined" aria-hidden="true">error</span>
      <span id="login-error-text"></span>
    </div>

    <form id="portal-login-form" novalidate>
      <div class="field">
        <label for="identifier">Usuario, correo, dominio o teléfono</label>
        <div class="input-wrap">
          <span class="material-symbols-outlined" aria-hidden="true">person</span>
          <input id="identifier" name="identifier" type="text" required autofocus autocomplete="username" placeholder="correo@ejemplo.com" inputmode="email">
        </div>
      </div>

      <div class="field">
        <label for="password">Contraseña</label>
        <div class="input-wrap">
          <span class="material-symbols-outlined" aria-hidden="true">lock</span>
          <input id="password" name="password" type="password" required autocomplete="current-password" placeholder="Tu contraseña">
          <button class="toggle-password" id="toggle-password" type="button" aria-label="Mostrar contraseña">
            <span class="material-symbols-outlined" aria-hidden="true">visibility</span>
          </button>
        </div>
      </div>

      <button class="submit-btn" id="login-submit" type="submit">
        <span class="spinner" aria-hidden="true"></span>
        <span>Ingresar</span>
      </button>
    </form>

    <p class="download-hint">
      ¿Aún no tienes la aplicación?
      <a href="/descargar-apk">Descarga el APK aquí</a>
    </p>
  </section>
</div>

<script>
  (function () {
    var tokenKey = 'vc_client_token';
    try {
      if (sessionStorage.getItem(tokenKey)) {
        window.location.replace('/clientes/panel');
        return;
      }
    } catch (e) {}

    var form = document.getElementById('portal-login-form');
    var identifierInput = document.getElementById('identifier');
    var passwordInput = document.getElementById('password');
    var submitBtn = document.getElementById('login-submit');
    var errorBox = document.getElementById('login-error');
    var errorText = document.getElementById('login-error-text');
    var togglePassword = document.getElementById('toggle-password');

    function showError(message) {
      errorText.textContent = message;
      errorBox.style.display = 'flex';
    }

    function hideError() {
      errorBox.style.display = 'none';
      errorText.textContent = '';
    }

    togglePassword.addEventListener('click', function () {
      var isPassword = passwordInput.type === 'password';
      passwordInput.type = isPassword ? 'text' : 'password';
      togglePassword.setAttribute('aria-label', isPassword ? 'Ocultar contraseña' : 'Mostrar contraseña');
    });

    form.addEventListener('submit', async function (event) {
      event.preventDefault();
      hideError();

      var identifier = identifierInput.value.trim();
      var password = passwordInput.value;

      if (identifier === '' || password === '') {
        showError('Debes indicar tu usuario y contraseña.');
        return;
      }

      submitBtn.disabled = true;
      submitBtn.classList.add('loading');

      try {
        var response = await fetch('/api/auth/login', {
          method: 'POST',
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({ identifier: identifier, password: password })
        });

        var data = {};
        try { data = await response.json(); } catch (e) {}

        if (!response.ok || !data.ok || !data.token) {
          showError(data.message || 'No se pudo iniciar sesión. Verifica tus credenciales.');
          return;
        }

        try { sessionStorage.setItem(tokenKey, data.token); } catch (e) {
          showError('Tu navegador no permite guardar la sesión. Activa el almacenamiento local e intenta de nuevo.');
          return;
        }

        window.location.href = '/clientes/panel';
      } catch (e) {
        showError('No se pudo conectar con el servidor. Intenta nuevamente.');
      } finally {
        submitBtn.disabled = false;
        submitBtn.classList.remove('loading');
      }
    });
  })();
</script>
