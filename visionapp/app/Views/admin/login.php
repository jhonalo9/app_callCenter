<!doctype html>
<html lang="es" class="dark" data-theme="dark">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Ingresar · Panel ViaComunicativa</title>
  <script>
    (function () {
      var theme = 'dark';
      try { theme = localStorage.getItem('vc-theme') || 'dark'; } catch (e) {}
      document.documentElement.setAttribute('data-theme', theme);
      document.documentElement.classList.toggle('dark', theme === 'dark');
    })();
  </script>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&amp;family=JetBrains+Mono:wght@500;600&amp;display=swap" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=block" rel="stylesheet">
  <style>
    :root {
      --canvas: #0B0B12;
      --on-canvas: #F2EFFF;
      --surface: rgba(20, 20, 31, .85);
      --on-surface: #F2EFFF;
      --surface-container: #1B1B26;
      --on-surface-variant: #ACA9B9;
      --surface-input: #0F0F18;
      --outline: #302F3B;
      --outline-variant: #464552;
      --input-border: rgba(70, 69, 82, .65);
      --input-placeholder: rgba(172, 169, 185, .6);
      --card-bg: rgba(20, 20, 31, .85);
      --card-border: rgba(70, 69, 82, .5);
      --card-shadow: 0 0 50px rgba(139, 92, 246, .12), inset 0 1px 0 rgba(255, 255, 255, .08);
      --error-bg: rgba(64, 0, 13, .75);
      --error-border: rgba(244, 63, 94, .5);
      --error-text: #FF8792;
      --on-error-container: #FFDADB;
      --violet-glow: #8B5CF6;
      --hot-pink: #EC4899;
      --hot-pink-btn: #B4136D;
      --electric-blue: #3B82F6;
      --primary: #6D3BD7;
      --on-primary: #FFFFFF;
      --theme-toggle-bg: rgba(27, 27, 38, .78);
      --theme-toggle-border: rgba(70, 69, 82, .65);
      --theme-toggle-text: #F2EFFF;
    }
    html[data-theme="light"] {
      --canvas: #F3F5FA;
      --on-canvas: #0F172A;
      --surface: rgba(255, 255, 255, .9);
      --on-surface: #0F172A;
      --surface-container: #EEF2F9;
      --on-surface-variant: #64748B;
      --surface-input: #F8FAFC;
      --outline: #D8E0EC;
      --outline-variant: #C7D2E3;
      --input-border: #C7D2E3;
      --input-placeholder: rgba(100, 116, 139, .7);
      --card-bg: rgba(255, 255, 255, .92);
      --card-border: #D8E0EC;
      --card-shadow: 0 16px 50px rgba(15, 23, 42, .10);
      --error-bg: #FEE2E2;
      --error-border: #FCA5A5;
      --error-text: #DC2626;
      --on-error-container: #991B1B;
      --theme-toggle-bg: #FFFFFF;
      --theme-toggle-border: #D8E0EC;
      --theme-toggle-text: #0F172A;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
      font-family: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
      background: var(--canvas);
      color: var(--on-canvas);
      -webkit-font-smoothing: antialiased;
      overflow-x: hidden;
      transition: background-color 200ms ease-out, color 200ms ease-out;
    }
    .ambient { position: fixed; inset: 0; overflow: hidden; pointer-events: none; transition: opacity 200ms ease-out; }
    html[data-theme="light"] .ambient { opacity: .4; }
    .orb { position: absolute; width: 384px; height: 384px; border-radius: 50%; filter: blur(130px); opacity: .9; }
    .orb-a { top: -8rem; left: -6rem; background: rgba(139, 92, 246, .25); }
    .orb-b { top: 33%; right: -6rem; background: rgba(236, 72, 153, .20); filter: blur(140px); }
    .orb-c { bottom: -8rem; left: 33%; background: rgba(59, 130, 246, .20); filter: blur(140px); }
    .login-theme-toggle {
      position: fixed;
      top: 18px;
      right: 18px;
      z-index: 5;
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 8px 12px;
      border: 1px solid var(--theme-toggle-border);
      border-radius: 12px;
      background: var(--theme-toggle-bg);
      color: var(--theme-toggle-text);
      font-family: inherit;
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      backdrop-filter: blur(12px);
      transition: all 150ms ease-out;
    }
    .login-theme-toggle:hover { border-color: var(--violet-glow); box-shadow: 0 0 16px rgba(139, 92, 246, .2); }
    .login-theme-toggle .material-symbols-outlined { font-size: 18px; }
    .auth { position: relative; z-index: 1; width: 100%; max-width: 440px; display: flex; flex-direction: column; align-items: center; }
    .brand { display: flex; align-items: center; justify-content: center; gap: 10px; margin-bottom: 24px; }
    .brand img { width: 46px; height: 46px; object-fit: contain; filter: drop-shadow(0 0 16px rgba(139, 92, 246, .45)); }
    .brand span { font-size: 24px; line-height: 30px; font-weight: 600; letter-spacing: -.35px; color: var(--on-surface); }
    .card {
      width: 100%;
      background: var(--card-bg);
      border: 1px solid var(--card-border);
      border-radius: 24px;
      box-shadow: var(--card-shadow);
      backdrop-filter: blur(24px);
      padding: 32px;
      display: flex;
      flex-direction: column;
      gap: 22px;
      transition: background-color 200ms ease-out, border-color 200ms ease-out, box-shadow 200ms ease-out;
    }
    .card h1 { margin: 0 0 4px; font-size: 22px; line-height: 30px; font-weight: 600; letter-spacing: -.3px; color: var(--on-surface); }
    .card p.subtitle { margin: 0; color: var(--on-surface-variant); font-size: 13px; line-height: 20px; }
    .error {
      display: flex;
      align-items: flex-start;
      gap: 9px;
      padding: 12px 14px;
      border-radius: 14px;
      background: var(--error-bg);
      border: 1px solid var(--error-border);
      color: var(--on-error-container);
      font-size: 13px;
      line-height: 19px;
    }
    .error .material-symbols-outlined { color: var(--error-text); font-size: 19px; }
    form { display: flex; flex-direction: column; gap: 16px; }
    .field { display: flex; flex-direction: column; gap: 6px; }
    .field label { font-size: 13px; line-height: 18px; font-weight: 500; color: var(--on-surface); }
    .input-wrap { position: relative; display: flex; align-items: center; }
    .input-wrap > .material-symbols-outlined { position: absolute; left: 14px; color: var(--on-surface-variant); font-size: 19px; pointer-events: none; }
    .input-wrap input {
      width: 100%;
      padding: 13px 42px 13px 44px;
      border: 1px solid var(--input-border);
      border-radius: 14px;
      background: var(--surface-input);
      color: var(--on-surface);
      font-family: inherit;
      font-size: 15px;
      line-height: 22px;
      outline: none;
      transition: border-color 150ms ease-out, box-shadow 150ms ease-out;
    }
    .input-wrap input::placeholder { color: var(--input-placeholder); }
    .input-wrap input:focus { border-color: var(--violet-glow); box-shadow: 0 0 0 3px rgba(139, 92, 246, .25); }
    .toggle-password {
      position: absolute;
      right: 8px;
      width: 36px;
      height: 36px;
      border: 0;
      border-radius: 8px;
      background: transparent;
      color: var(--on-surface-variant);
      display: inline-flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      transition: all 150ms ease-out;
    }
    .toggle-password:hover { background: var(--surface-container); color: var(--on-surface); }
    .toggle-password .material-symbols-outlined { font-size: 21px; }
    .submit-btn {
      margin-top: 4px;
      width: 100%;
      min-height: 46px;
      padding: 12px 20px;
      border: 0;
      border-radius: 14px;
      background: linear-gradient(90deg, var(--primary), var(--hot-pink-btn));
      color: var(--on-primary);
      font-family: inherit;
      font-size: 15px;
      font-weight: 600;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 9px;
      box-shadow: 0 0 24px rgba(139, 92, 246, .35);
      transition: all 150ms ease-out;
    }
    .submit-btn:hover { box-shadow: 0 0 32px rgba(236, 72, 153, .5); filter: brightness(1.1); }
    .submit-btn:active { transform: scale(.99); }
    .submit-btn:disabled { opacity: .75; cursor: wait; filter: saturate(.7); }
    .spinner { width: 16px; height: 16px; border: 2px solid rgba(255, 255, 255, .35); border-top-color: #fff; border-radius: 50%; animation: spin .8s linear infinite; display: none; }
    .submit-btn.loading .spinner { display: inline-block; }
    @keyframes spin { to { transform: rotate(360deg); } }
    .footer-note { margin: 0; text-align: center; font-size: 12px; line-height: 18px; color: var(--on-surface-variant); }
    @media (max-width: 480px) {
      .card { padding: 26px 22px; border-radius: 22px; }
      .brand span { font-size: 22px; }
      .login-theme-toggle { top: 12px; right: 12px; }
    }
  </style>
</head>
<body>
  <button class="login-theme-toggle" id="login-theme-toggle" type="button" aria-label="Cambiar tema">
    <span class="material-symbols-outlined" id="login-theme-icon" aria-hidden="true">light_mode</span>
    <span id="login-theme-label">Modo claro</span>
  </button>

  <div class="ambient" aria-hidden="true">
    <div class="orb orb-a"></div>
    <div class="orb orb-b"></div>
    <div class="orb orb-c"></div>
  </div>

  <main class="auth">
    <div class="brand">
      <img src="/assets/logo.png" alt="ViaComunicativa">
      <span>ViaComunicativa</span>
    </div>

    <article class="card">
      <div>
        <h1>Panel de administración</h1>
        <p class="subtitle">Acceso exclusivo para administradores.</p>
      </div>

      <?php if (! empty($error)): ?>
        <div class="error" role="alert">
          <span class="material-symbols-outlined" aria-hidden="true">error</span>
          <span><?= esc((string) $error) ?></span>
        </div>
      <?php endif; ?>

      <form id="login-form" method="post" action="/admin/login">
        <?= csrf_field() ?>

        <div class="field">
          <label for="email">Correo</label>
          <div class="input-wrap">
            <span class="material-symbols-outlined" aria-hidden="true">mail</span>
            <input id="email" type="email" name="email" required autofocus autocomplete="email" inputmode="email" value="<?= esc((string) old('email')) ?>" placeholder="admin@viacomunicativa.com">
          </div>
        </div>

        <div class="field">
          <label for="password">Contraseña</label>
          <div class="input-wrap">
            <span class="material-symbols-outlined" aria-hidden="true">lock</span>
            <input id="password" type="password" name="password" required autocomplete="current-password" placeholder="Ingresa tu contraseña">
            <button class="toggle-password" id="toggle-password" type="button" aria-label="Mostrar contraseña">
              <span class="material-symbols-outlined" aria-hidden="true">visibility</span>
            </button>
          </div>
        </div>

        <button class="submit-btn" id="submit-btn" type="submit">
          <span class="spinner" aria-hidden="true"></span>
          <span id="submit-label">Ingresar</span>
        </button>
      </form>

      <p class="footer-note">Gestiona clientes, sitios, cuentas y servidores WHM.</p>
    </article>
  </main>

  <script>
    (function () {
      var root = document.documentElement;
      var form = document.getElementById('login-form');
      var passwordInput = document.getElementById('password');
      var toggleBtn = document.getElementById('toggle-password');
      var submitBtn = document.getElementById('submit-btn');
      var submitLabel = document.getElementById('submit-label');
      var themeBtn = document.getElementById('login-theme-toggle');
      var themeIcon = document.getElementById('login-theme-icon');
      var themeLabel = document.getElementById('login-theme-label');

      function syncThemeUI() {
        var isLight = root.getAttribute('data-theme') === 'light';
        themeIcon.textContent = isLight ? 'dark_mode' : 'light_mode';
        themeLabel.textContent = isLight ? 'Modo oscuro' : 'Modo claro';
      }

      if (themeBtn) {
        themeBtn.addEventListener('click', function () {
          var next = root.getAttribute('data-theme') === 'light' ? 'dark' : 'light';
          root.setAttribute('data-theme', next);
          root.classList.toggle('dark', next === 'dark');
          try { localStorage.setItem('vc-theme', next); } catch (e) {}
          syncThemeUI();
        });
        syncThemeUI();
      }

      toggleBtn.addEventListener('click', function () {
        var show = passwordInput.type === 'password';
        passwordInput.type = show ? 'text' : 'password';
        toggleBtn.setAttribute('aria-label', show ? 'Ocultar contraseña' : 'Mostrar contraseña');
        toggleBtn.querySelector('span').textContent = show ? 'visibility_off' : 'visibility';
      });

      form.addEventListener('submit', function () {
        if (!form.checkValidity()) return;
        submitBtn.disabled = true;
        submitBtn.classList.add('loading');
        submitLabel.textContent = 'Ingresando...';
      });
    })();
  </script>
</body>
</html>
