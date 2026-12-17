<?php
$pageTitle = $title ?? 'Portal de clientes';
?>
<!doctype html>
<html lang="es" class="dark" data-theme="dark">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= esc($pageTitle) ?> · ViaComunicativa</title>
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
      --surface: rgba(20, 20, 31, .86);
      --surface-container: #1B1B26;
      --surface-input: #0F0F18;
      --on-surface: #F2EFFF;
      --on-surface-variant: #ACA9B9;
      --outline: #302F3B;
      --outline-variant: #464552;
      --border-soft: rgba(48, 47, 59, .75);
      --border-card: rgba(70, 69, 82, .55);
      --input-border: rgba(70, 69, 82, .7);
      --input-placeholder: rgba(172, 169, 185, .55);
      --focus-ring: rgba(139, 92, 246, .2);
      --card-shadow: 0 0 36px rgba(139, 92, 246, .07), inset 0 1px 0 rgba(255, 255, 255, .04);
      --badge-green-bg: rgba(0, 57, 21, .75);
      --badge-green-text: #4AE176;
      --badge-green-border: rgba(34, 197, 94, .32);
      --badge-red-bg: rgba(64, 0, 13, .8);
      --badge-red-text: #FF8792;
      --badge-red-border: rgba(244, 63, 94, .35);
      --badge-amber-bg: rgba(59, 38, 0, .78);
      --badge-amber-text: #FBBF24;
      --badge-amber-border: rgba(245, 158, 11, .35);
      --badge-blue-bg: rgba(35, 0, 92, .75);
      --badge-blue-text: #E9DDFF;
      --badge-blue-border: rgba(160, 120, 255, .35);
      --alert-success-bg: rgba(0, 57, 21, .7);
      --alert-success-border: rgba(34, 197, 94, .4);
      --alert-success-text: #C5FFC9;
      --alert-error-bg: rgba(64, 0, 13, .78);
      --alert-error-border: rgba(244, 63, 94, .45);
      --alert-error-text: #FFDADB;
      --btn-secondary-bg: rgba(27, 27, 38, .8);
      --btn-secondary-text: #F2EFFF;
      --btn-secondary-border: #464552;
      --btn-danger-bg: rgba(64, 0, 13, .65);
      --btn-danger-text: #FF8792;
      --btn-danger-border: rgba(244, 63, 94, .4);
      --theme-toggle-bg: rgba(27, 27, 38, .75);
      --theme-toggle-border: rgba(70, 69, 82, .65);
      --theme-toggle-text: #F2EFFF;
      --primary: #6D3BD7;
      --on-primary: #FFFFFF;
      --primary-soft: #A078FF;
      --violet-glow: #8B5CF6;
      --hot-pink-btn: #B4136D;
      --modal-backdrop: rgba(5, 5, 10, .72);
    }
    html[data-theme="light"] {
      --canvas: #F3F5FA;
      --on-canvas: #0F172A;
      --surface: rgba(255, 255, 255, .92);
      --surface-container: #EEF2F9;
      --surface-input: #F8FAFC;
      --on-surface: #0F172A;
      --on-surface-variant: #64748B;
      --outline: #D8E0EC;
      --outline-variant: #C7D2E3;
      --border-soft: #E5EAF2;
      --border-card: #D8E0EC;
      --input-border: #C7D2E3;
      --input-placeholder: rgba(100, 116, 139, .7);
      --focus-ring: rgba(109, 59, 215, .18);
      --card-shadow: 0 8px 30px rgba(15, 23, 42, .07);
      --badge-green-bg: #DCFCE7;
      --badge-green-text: #166534;
      --badge-green-border: #86EFAC;
      --badge-red-bg: #FEE2E2;
      --badge-red-text: #991B1B;
      --badge-red-border: #FCA5A5;
      --badge-amber-bg: #FEF3C7;
      --badge-amber-text: #92400E;
      --badge-amber-border: #FCD34D;
      --badge-blue-bg: #E0E7FF;
      --badge-blue-text: #3730A3;
      --badge-blue-border: #A5B4FC;
      --alert-success-bg: #DCFCE7;
      --alert-success-border: #86EFAC;
      --alert-success-text: #166534;
      --alert-error-bg: #FEE2E2;
      --alert-error-border: #FCA5A5;
      --alert-error-text: #991B1B;
      --btn-secondary-bg: #FFFFFF;
      --btn-secondary-text: #0F172A;
      --btn-secondary-border: #D8E0EC;
      --btn-danger-bg: #FFF1F2;
      --btn-danger-text: #BE123C;
      --btn-danger-border: #FECDD3;
      --theme-toggle-bg: #FFFFFF;
      --theme-toggle-border: #D8E0EC;
      --theme-toggle-text: #0F172A;
      --modal-backdrop: rgba(15, 23, 42, .38);
    }
    * { box-sizing: border-box; }
    html, body { min-height: 100%; }
    body {
      margin: 0;
      font-family: "Inter", -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Arial, sans-serif;
      background: var(--canvas);
      color: var(--on-canvas);
      -webkit-font-smoothing: antialiased;
      transition: background-color 200ms ease-out, color 200ms ease-out;
    }
    .ambient { position: fixed; inset: 0; overflow: hidden; pointer-events: none; z-index: 0; transition: opacity 200ms ease-out; }
    html[data-theme="light"] .ambient { opacity: .4; }
    .orb { position: absolute; width: 384px; height: 384px; border-radius: 50%; filter: blur(130px); opacity: .9; }
    .orb-a { top: -8rem; left: -6rem; background: rgba(139, 92, 246, .25); }
    .orb-b { top: 33%; right: -6rem; background: rgba(236, 72, 153, .20); filter: blur(140px); }
    .orb-c { bottom: -8rem; left: 33%; background: rgba(59, 130, 246, .20); filter: blur(140px); }
    .portal-header {
      position: relative;
      z-index: 2;
      max-width: 1180px;
      margin: 0 auto;
      padding: 20px 24px 0;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 16px;
    }
    .brand { display: inline-flex; align-items: center; gap: 10px; color: var(--on-surface); text-decoration: none; }
    .brand img { width: 42px; height: 42px; object-fit: contain; filter: drop-shadow(0 0 12px rgba(139, 92, 246, .45)); }
    .brand strong { display: block; font-size: 19px; line-height: 22px; letter-spacing: -.3px; }
    .brand small { display: block; color: var(--on-surface-variant); font-size: 10px; letter-spacing: .08em; text-transform: uppercase; font-weight: 600; margin-top: 2px; }
    .header-actions { display: flex; align-items: center; gap: 8px; flex-wrap: wrap; justify-content: flex-end; }
    .theme-toggle, .download-link {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 9px 12px;
      border: 1px solid var(--theme-toggle-border);
      border-radius: 12px;
      background: var(--theme-toggle-bg);
      color: var(--theme-toggle-text);
      font-family: inherit;
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      text-decoration: none;
      transition: all 150ms ease-out;
      white-space: nowrap;
    }
    .theme-toggle:hover, .download-link:hover { border-color: var(--violet-glow); box-shadow: 0 0 16px rgba(139, 92, 246, .2); color: var(--on-surface); }
    .theme-toggle .material-symbols-outlined, .download-link .material-symbols-outlined { font-size: 18px; }
    .download-link { color: var(--on-primary); border-color: transparent; background: linear-gradient(90deg, var(--primary), var(--hot-pink-btn)); box-shadow: 0 0 18px rgba(139, 92, 246, .25); }
    .download-link:hover { color: #fff; filter: brightness(1.08); box-shadow: 0 0 26px rgba(236, 72, 153, .35); }
    .portal-main { position: relative; z-index: 1; max-width: 1180px; margin: 0 auto; padding: 24px 24px 50px; }
    .auth-wrap { min-height: calc(100vh - 170px); display: flex; align-items: center; justify-content: center; }
    .auth-card {
      width: 100%;
      max-width: 430px;
      background: var(--surface);
      border: 1px solid var(--border-card);
      border-radius: 24px;
      box-shadow: var(--card-shadow);
      backdrop-filter: blur(24px);
      padding: 32px;
      display: flex;
      flex-direction: column;
      gap: 20px;
    }
    .auth-card h1 { margin: 0 0 4px; font-size: 23px; line-height: 30px; font-weight: 700; letter-spacing: -.35px; color: var(--on-surface); }
    .auth-card .subtitle { margin: 0; color: var(--on-surface-variant); font-size: 13px; line-height: 20px; }
    .error-box, .success-box {
      display: flex;
      align-items: flex-start;
      gap: 9px;
      padding: 12px 14px;
      border-radius: 14px;
      font-size: 13px;
      line-height: 19px;
      border: 1px solid transparent;
    }
    .error-box { background: var(--alert-error-bg); border-color: var(--alert-error-border); color: var(--alert-error-text); }
    .success-box { background: var(--alert-success-bg); border-color: var(--alert-success-border); color: var(--alert-success-text); }
    .error-box .material-symbols-outlined { font-size: 19px; }
    form { display: flex; flex-direction: column; gap: 15px; }
    .field { display: flex; flex-direction: column; gap: 6px; }
    .field label { font-size: 13px; line-height: 18px; font-weight: 600; color: var(--on-surface); }
    .input-wrap { position: relative; display: flex; align-items: center; }
    .input-wrap > .material-symbols-outlined { position: absolute; left: 13px; color: var(--on-surface-variant); font-size: 19px; pointer-events: none; }
    input[type=text], input[type=email], input[type=password], select {
      width: 100%;
      padding: 12px 13px;
      border: 1px solid var(--input-border);
      border-radius: 13px;
      background: var(--surface-input);
      color: var(--on-surface);
      font-family: inherit;
      font-size: 14px;
      line-height: 20px;
      outline: none;
      transition: border-color 150ms ease-out, box-shadow 150ms ease-out;
    }
    .input-wrap input { padding-left: 42px; }
    input::placeholder { color: var(--input-placeholder); }
    input:focus, select:focus { border-color: var(--violet-glow); box-shadow: 0 0 0 3px var(--focus-ring); }
    .toggle-password {
      position: absolute; right: 7px; width: 34px; height: 34px; border: 0; border-radius: 9px;
      background: transparent; color: var(--on-surface-variant); display: inline-flex; align-items: center; justify-content: center; cursor: pointer;
    }
    .toggle-password:hover { background: var(--surface-container); color: var(--on-surface); }
    .submit-btn, .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      min-height: 42px;
      padding: 10px 15px;
      border: 1px solid transparent;
      border-radius: 12px;
      background: linear-gradient(90deg, var(--primary), var(--hot-pink-btn));
      color: var(--on-primary);
      font-family: inherit;
      font-size: 13px;
      font-weight: 700;
      line-height: 18px;
      cursor: pointer;
      text-decoration: none;
      box-shadow: 0 0 20px rgba(139, 92, 246, .26);
      transition: all 150ms ease-out;
    }
    .submit-btn { width: 100%; min-height: 46px; font-size: 15px; }
    .submit-btn:hover, .btn:hover { filter: brightness(1.1); box-shadow: 0 0 28px rgba(236, 72, 153, .38); transform: translateY(-1px); }
    .submit-btn:active, .btn:active { transform: scale(.99); }
    .submit-btn:disabled, .btn:disabled { opacity: .65; cursor: wait; filter: saturate(.7); }
    .btn-secondary { background: var(--btn-secondary-bg); color: var(--btn-secondary-text); border-color: var(--btn-secondary-border); box-shadow: none; }
    .btn-secondary:hover { background: var(--surface-container); border-color: var(--violet-glow); color: var(--on-surface); box-shadow: 0 0 16px rgba(139, 92, 246, .18); }
    .btn-danger { background: var(--btn-danger-bg); color: var(--btn-danger-text); border-color: var(--btn-danger-border); box-shadow: none; }
    .btn-danger:hover { filter: none; background: var(--btn-danger-bg); border-color: var(--btn-danger-text); color: var(--btn-danger-text); box-shadow: 0 0 18px rgba(244, 63, 94, .22); }
    .btn-small { min-height: 34px; padding: 7px 11px; font-size: 12px; border-radius: 10px; }
    .spinner { width: 16px; height: 16px; border: 2px solid rgba(255,255,255,.35); border-top-color: #fff; border-radius: 50%; animation: spin .8s linear infinite; display: none; }
    .submit-btn.loading .spinner { display: inline-block; }
    @keyframes spin { to { transform: rotate(360deg); } }
    .auth-card .download-hint { margin: 0; text-align: center; color: var(--on-surface-variant); font-size: 12px; line-height: 18px; }
    .auth-card .download-hint a { color: var(--primary-soft); font-weight: 600; text-decoration: none; }
    .auth-card .download-hint a:hover { text-decoration: underline; }
    .portal-top { display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; margin-bottom: 20px; }
    .portal-top h1 { margin: 0; font-size: 26px; line-height: 34px; letter-spacing: -.45px; font-weight: 800; color: var(--on-surface); }
    .portal-top p { margin: 4px 0 0; color: var(--on-surface-variant); font-size: 13px; }
    .portal-top-actions { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; justify-content: flex-end; }
    .who { text-align: right; font-size: 12px; line-height: 18px; color: var(--on-surface-variant); }
    .who strong { display: block; color: var(--on-surface); font-size: 13px; }
    .card {
      background: var(--surface);
      border: 1px solid var(--border-card);
      border-radius: 22px;
      padding: 20px;
      box-shadow: var(--card-shadow);
      backdrop-filter: blur(14px);
    }
    .stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(160px, 1fr)); gap: 14px; margin-bottom: 18px; }
    .stat-card { border-radius: 18px; }
    .stat-value { font-size: 30px; line-height: 36px; font-weight: 800; letter-spacing: -.6px; color: var(--on-surface); margin-bottom: 5px; }
    .stat-label { color: var(--on-surface-variant); font-size: 12px; }
    .toolbar { display: flex; align-items: center; justify-content: space-between; gap: 12px; flex-wrap: wrap; margin-bottom: 14px; }
    .toolbar h2 { margin: 0; font-size: 16px; letter-spacing: -.2px; color: var(--on-surface); }
    .muted { color: var(--on-surface-variant); font-size: 12px; line-height: 18px; }
    .empty { padding: 26px; text-align: center; color: var(--on-surface-variant); font-size: 13px; }
    .site-card { margin-bottom: 16px; }
    .site-head { display: flex; align-items: flex-start; justify-content: space-between; gap: 14px; flex-wrap: wrap; cursor: pointer; list-style: none; }
    .site-head::-webkit-details-marker { display: none; }
    .site-title { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
    .site-domain { margin: 0; font-size: 19px; line-height: 24px; font-weight: 800; letter-spacing: -.3px; color: var(--on-surface); word-break: break-word; }
    .badges { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 7px; }
    .badge { display: inline-flex; align-items: center; padding: 3px 9px; border-radius: 999px; font-size: 11px; font-weight: 700; white-space: nowrap; border: 1px solid transparent; }
    .badge-green { background: var(--badge-green-bg); color: var(--badge-green-text); border-color: var(--badge-green-border); }
    .badge-red { background: var(--badge-red-bg); color: var(--badge-red-text); border-color: var(--badge-red-border); }
    .badge-amber { background: var(--badge-amber-bg); color: var(--badge-amber-text); border-color: var(--badge-amber-border); }
    .badge-blue { background: var(--badge-blue-bg); color: var(--badge-blue-text); border-color: var(--badge-blue-border); }
    .chevron { color: var(--on-surface-variant); font-size: 24px; transition: transform 150ms ease-out; }
    details[open] .chevron { transform: rotate(180deg); }
    .site-body { margin-top: 16px; display: flex; flex-direction: column; gap: 14px; }
    .sub-section { border-top: 1px solid var(--border-soft); padding-top: 14px; }
    .sub-section h3 { margin: 0 0 10px; font-size: 13px; text-transform: uppercase; letter-spacing: .05em; color: var(--on-surface-variant); }
    .kv-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap: 10px 16px; }
    .kv { min-width: 0; }
    .kv-label { display: block; font-size: 11px; text-transform: uppercase; letter-spacing: .04em; color: var(--on-surface-variant); margin-bottom: 3px; }
    .kv-value { font-size: 13px; line-height: 19px; color: var(--on-surface); word-break: break-word; white-space: pre-wrap; }
    .table-wrap { overflow-x: auto; border: 1px solid var(--border-soft); border-radius: 12px; }
    table { width: 100%; border-collapse: collapse; font-size: 13px; }
    th { text-align: left; padding: 9px 11px; border-bottom: 1px solid var(--outline-variant); color: var(--on-surface-variant); font-size: 11px; text-transform: uppercase; letter-spacing: .05em; font-weight: 600; white-space: nowrap; }
    td { padding: 9px 11px; border-bottom: 1px solid var(--border-soft); vertical-align: middle; color: var(--on-surface); }
    tr:last-child td { border-bottom: 0; }
    .actions { display: flex; gap: 8px; flex-wrap: wrap; align-items: center; }
    .form-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(190px, 1fr)); gap: 12px; }
    .modal-backdrop {
      position: fixed; inset: 0; z-index: 50; display: none; align-items: center; justify-content: center;
      padding: 18px; background: var(--modal-backdrop); backdrop-filter: blur(4px);
    }
    .modal-backdrop.open { display: flex; }
    .modal {
      width: 100%; max-width: 460px; max-height: calc(100vh - 36px); overflow: auto;
      background: var(--surface-container); border: 1px solid var(--border-card); border-radius: 20px;
      box-shadow: 0 24px 70px rgba(0, 0, 0, .38); padding: 22px;
    }
    .modal h2 { margin: 0 0 4px; font-size: 18px; color: var(--on-surface); }
    .modal .modal-sub { margin: 0 0 16px; color: var(--on-surface-variant); font-size: 12px; line-height: 18px; }
    .modal-actions { display: flex; justify-content: flex-end; gap: 8px; margin-top: 4px; }
    .toast {
      position: fixed; left: 50%; bottom: 22px; z-index: 80; transform: translateX(-50%) translateY(16px);
      max-width: min(480px, calc(100vw - 32px)); padding: 12px 16px; border-radius: 13px;
      background: var(--surface-container); border: 1px solid var(--border-card); color: var(--on-surface);
      box-shadow: 0 12px 36px rgba(0,0,0,.3); font-size: 13px; line-height: 19px; opacity: 0; pointer-events: none;
      transition: opacity 180ms ease-out, transform 180ms ease-out;
    }
    .toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }
    .toast.success { border-color: var(--alert-success-border); background: var(--alert-success-bg); color: var(--alert-success-text); }
    .toast.error { border-color: var(--alert-error-border); background: var(--alert-error-bg); color: var(--alert-error-text); }
    @media (max-width: 680px) {
      .portal-header { padding: 14px 14px 0; align-items: flex-start; }
      .brand strong { font-size: 16px; }
      .brand small { font-size: 9px; }
      .download-link span.label { display: none; }
      .download-link { padding: 9px; }
      .portal-main { padding: 18px 14px 38px; }
      .auth-card { padding: 25px 20px; border-radius: 20px; }
      .portal-top { flex-direction: column; }
      .portal-top-actions { width: 100%; justify-content: space-between; }
      .who { text-align: left; }
      .card { padding: 16px; border-radius: 18px; }
    }
  </style>
</head>
<body>
  <div class="ambient" aria-hidden="true">
    <div class="orb orb-a"></div>
    <div class="orb orb-b"></div>
    <div class="orb orb-c"></div>
  </div>

  <header class="portal-header">
    <a class="brand" href="/clientes">
      <img src="/assets/logo.png" alt="ViaComunicativa">
      <div>
        <strong>ViaComunicativa</strong>
        <small>Portal de clientes</small>
      </div>
    </a>
    <div class="header-actions">
      <a class="download-link" href="/descargar-apk" title="Descargar aplicación Android">
        <span class="material-symbols-outlined" aria-hidden="true">download</span>
        <span class="label">Descargar APK</span>
      </a>
      <button class="theme-toggle" id="portal-theme-toggle" type="button" aria-label="Cambiar tema">
        <span class="material-symbols-outlined" id="portal-theme-icon" aria-hidden="true">light_mode</span>
      </button>
    </div>
  </header>

  <main class="portal-main">
    <?= $content ?>
  </main>

  <script>
    (function () {
      var root = document.documentElement;
      var button = document.getElementById('portal-theme-toggle');
      var icon = document.getElementById('portal-theme-icon');
      if (!button || !icon) return;

      function syncThemeUI() {
        icon.textContent = root.getAttribute('data-theme') === 'light' ? 'dark_mode' : 'light_mode';
      }

      button.addEventListener('click', function () {
        var next = root.getAttribute('data-theme') === 'light' ? 'dark' : 'light';
        root.setAttribute('data-theme', next);
        root.classList.toggle('dark', next === 'dark');
        try { localStorage.setItem('vc-theme', next); } catch (e) {}
        syncThemeUI();
      });

      syncThemeUI();
    })();
  </script>
</body>
</html>
