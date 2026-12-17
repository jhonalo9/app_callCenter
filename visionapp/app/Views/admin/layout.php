<?php
$currentPath = '/' . ltrim((string) service('request')->getUri()->getPath(), '/');
if ($currentPath === '//') {
    $currentPath = '/';
}

$navItems = [
    ['href' => '/admin', 'label' => 'Inicio', 'prefixes' => ['/admin']],
    ['href' => '/admin/clients/create', 'label' => 'Nuevo cliente', 'prefixes' => ['/admin/clients']],
    ['href' => '/admin/accounts', 'label' => 'Cuentas', 'prefixes' => ['/admin/accounts', '/admin/cpanel']],
    ['href' => '/admin/sites', 'label' => 'Sitios', 'prefixes' => ['/admin/sites']],
    ['href' => '/admin/whm', 'label' => 'WHM', 'prefixes' => ['/admin/whm']],
   
  
];

$isNavActive = static function (array $item) use ($currentPath): bool {
    if ($item['href'] === '/admin') {
        return $currentPath === '/admin';
    }

    foreach ($item['prefixes'] as $prefix) {
        if (str_starts_with($currentPath, $prefix)) {
            return true;
        }
    }

    return false;
};
?>
<!doctype html>
<html lang="es" class="dark" data-theme="dark">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><?= esc($title ?? 'Panel') ?> · ViaComunicativa</title>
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
      --surface: rgba(20, 20, 31, .82);
      --surface-container: #1B1B26;
      --surface-input: #0F0F18;
      --on-surface: #F2EFFF;
      --on-surface-variant: #ACA9B9;
      --outline: #302F3B;
      --outline-variant: #464552;
      --border-soft: rgba(48, 47, 59, .75);
      --border-card: rgba(70, 69, 82, .55);
      --sidebar-bg: rgba(20, 20, 31, .86);
      --sidebar-border: rgba(70, 69, 82, .45);
      --brand-glow: rgba(139, 92, 246, .45);
      --card-shadow: 0 0 36px rgba(139, 92, 246, .07), inset 0 1px 0 rgba(255, 255, 255, .04);
      --input-border: rgba(70, 69, 82, .7);
      --input-placeholder: rgba(172, 169, 185, .55);
      --focus-ring: rgba(139, 92, 246, .2);
      --code-bg: rgba(109, 59, 215, .16);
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
      --alert-info-bg: rgba(35, 0, 92, .55);
      --alert-info-border: rgba(160, 120, 255, .38);
      --alert-info-text: #E9DDFF;
      --alert-warning-bg: rgba(59, 38, 0, .72);
      --alert-warning-border: rgba(245, 158, 11, .4);
      --alert-warning-text: #FFE4A8;
      --btn-secondary-bg: rgba(27, 27, 38, .8);
      --btn-secondary-text: #F2EFFF;
      --btn-secondary-border: #464552;
      --btn-danger-bg: rgba(64, 0, 13, .65);
      --btn-danger-text: #FF8792;
      --btn-danger-border: rgba(244, 63, 94, .4);
      --temp-pass-bg: rgba(35, 0, 92, .65);
      --temp-pass-border: rgba(160, 120, 255, .6);
      --temp-pass-text: #E9DDFF;
      --site-list-bg: #0F0F18;
      --table-row-hover: rgba(27, 27, 38, .5);
      --nav-hover-bg: #1B1B26;
      --nav-active-bg: linear-gradient(90deg, rgba(109, 59, 215, .34), rgba(180, 19, 109, .25));
      --nav-active-border: rgba(160, 120, 255, .58);
      --nav-active-text: #F2EFFF;
      --theme-toggle-bg: rgba(27, 27, 38, .75);
      --theme-toggle-border: rgba(70, 69, 82, .65);
      --theme-toggle-text: #F2EFFF;
      --violet-glow: #8B5CF6;
      --hot-pink: #EC4899;
      --hot-pink-btn: #B4136D;
      --electric-blue: #3B82F6;
      --primary: #6D3BD7;
      --on-primary: #FFFFFF;
      --primary-soft: #A078FF;
      --radius-input: 14px;
      --radius-card: 24px;
    }
    html[data-theme="light"] {
      --canvas: #F3F5FA;
      --on-canvas: #0F172A;
      --surface: rgba(255, 255, 255, .9);
      --surface-container: #EEF2F9;
      --surface-input: #F8FAFC;
      --on-surface: #0F172A;
      --on-surface-variant: #64748B;
      --outline: #D8E0EC;
      --outline-variant: #C7D2E3;
      --border-soft: #E5EAF2;
      --border-card: #D8E0EC;
      --sidebar-bg: rgba(255, 255, 255, .92);
      --sidebar-border: #D8E0EC;
      --brand-glow: rgba(109, 59, 215, .25);
      --card-shadow: 0 8px 30px rgba(15, 23, 42, .07);
      --input-border: #C7D2E3;
      --input-placeholder: rgba(100, 116, 139, .7);
      --focus-ring: rgba(109, 59, 215, .18);
      --code-bg: #EEF2FF;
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
      --alert-info-bg: #E0F2FE;
      --alert-info-border: #7DD3FC;
      --alert-info-text: #075985;
      --alert-warning-bg: #FEF3C7;
      --alert-warning-border: #FCD34D;
      --alert-warning-text: #92400E;
      --btn-secondary-bg: #FFFFFF;
      --btn-secondary-text: #0F172A;
      --btn-secondary-border: #D8E0EC;
      --btn-danger-bg: #FFF1F2;
      --btn-danger-text: #BE123C;
      --btn-danger-border: #FECDD3;
      --temp-pass-bg: #EEF2FF;
      --temp-pass-border: #A5B4FC;
      --temp-pass-text: #312E81;
      --site-list-bg: #F8FAFC;
      --table-row-hover: #F8FAFC;
      --nav-hover-bg: #EEF2F9;
      --nav-active-bg: linear-gradient(90deg, rgba(109, 59, 215, .14), rgba(180, 19, 109, .10));
      --nav-active-border: #A5B4FC;
      --nav-active-text: #312E81;
      --theme-toggle-bg: #FFFFFF;
      --theme-toggle-border: #D8E0EC;
      --theme-toggle-text: #0F172A;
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
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      pointer-events: none;
      background:
        radial-gradient(circle at 8% 12%, rgba(139, 92, 246, .18), transparent 30%),
        radial-gradient(circle at 92% 28%, rgba(236, 72, 153, .13), transparent 32%),
        radial-gradient(circle at 48% 105%, rgba(59, 130, 246, .13), transparent 34%);
      z-index: 0;
      transition: opacity 200ms ease-out;
    }
    html[data-theme="light"] body::before { opacity: .4; }
    a { color: var(--primary-soft); text-decoration: none; transition: color 150ms ease-out; }
    a:hover { color: var(--on-surface); }
    code { color: var(--primary-soft); background: var(--code-bg); padding: 1px 5px; border-radius: 5px; font-family: "JetBrains Mono", monospace; font-size: 12px; }
    .shell { position: relative; z-index: 1; min-height: 100vh; display: flex; }
    .sidebar {
      width: 245px;
      flex: 0 0 245px;
      background: var(--sidebar-bg);
      border-right: 1px solid var(--sidebar-border);
      backdrop-filter: blur(18px);
      padding: 22px 16px;
      display: flex;
      flex-direction: column;
      transition: background-color 200ms ease-out, border-color 200ms ease-out;
    }
    .brand {
      display: flex;
      align-items: center;
      gap: 10px;
      font-weight: 800;
      font-size: 17px;
      letter-spacing: -.3px;
      color: var(--on-surface);
      margin-bottom: 26px;
    }
    .brand img { width: 38px; height: 38px; object-fit: contain; filter: drop-shadow(0 0 12px var(--brand-glow)); }
    .brand small { display: block; color: var(--on-surface-variant); font-size: 10px; letter-spacing: .08em; text-transform: uppercase; margin-top: 2px; font-weight: 500; }
    .nav a {
      display: flex;
      align-items: center;
      gap: 9px;
      color: var(--on-surface-variant);
      padding: 10px 12px;
      border-radius: 10px;
      font-size: 13.5px;
      font-weight: 500;
      margin-bottom: 4px;
      border: 1px solid transparent;
      transition: all 150ms ease-out;
    }
    .nav a:hover { background: var(--nav-hover-bg); color: var(--on-surface); border-color: var(--border-card); }
    .nav a.active {
      background: var(--nav-active-bg);
      border-color: var(--nav-active-border);
      color: var(--nav-active-text);
      font-weight: 700;
      box-shadow: 0 0 18px rgba(139, 92, 246, .18);
    }
    .nav a.active:hover { color: var(--nav-active-text); }
    .logout { margin-top: auto; padding-top: 16px; }
    .logout button {
      width: 100%;
      padding: 10px;
      border: 1px solid var(--outline-variant);
      background: transparent;
      color: var(--on-surface-variant);
      border-radius: 10px;
      cursor: pointer;
      font: inherit;
      font-size: 13px;
      transition: all 150ms ease-out;
    }
    .logout button:hover { background: var(--alert-error-bg); border-color: var(--alert-error-border); color: var(--alert-error-text); }
    main { flex: 1; min-width: 0; padding: 26px 30px 44px; }
    .topbar { display: flex; align-items: flex-start; justify-content: space-between; gap: 16px; margin-bottom: 24px; }
    .topbar h1 { margin: 0; font-size: 26px; line-height: 34px; letter-spacing: -.4px; font-weight: 700; color: var(--on-surface); }
    .topbar-right { display: flex; align-items: center; gap: 14px; }
    .topbar .who { font-size: 12px; line-height: 18px; color: var(--on-surface-variant); text-align: right; }
    .theme-toggle {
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
      transition: all 150ms ease-out;
      white-space: nowrap;
    }
    .theme-toggle:hover { border-color: var(--violet-glow); box-shadow: 0 0 16px rgba(139, 92, 246, .2); }
    .theme-toggle .material-symbols-outlined { font-size: 18px; }
    .card {
      background: var(--surface);
      border: 1px solid var(--border-card);
      border-radius: var(--radius-card);
      padding: 20px;
      box-shadow: var(--card-shadow);
      backdrop-filter: blur(14px);
      transition: background-color 200ms ease-out, border-color 200ms ease-out;
    }
    .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(165px, 1fr)); gap: 14px; margin-bottom: 20px; }
    .grid .card { border-radius: 18px; }
    .stat { font-size: 30px; line-height: 36px; font-weight: 800; letter-spacing: -.6px; color: var(--on-surface); margin-bottom: 5px; }
    .stat-label { color: var(--on-surface-variant); font-size: 12px; }
    table { width: 100%; border-collapse: collapse; font-size: 13px; }
    th { text-align: left; padding: 11px 8px; border-bottom: 1px solid var(--outline-variant); color: var(--on-surface-variant); font-size: 11px; text-transform: uppercase; letter-spacing: .05em; font-weight: 600; }
    td { padding: 11px 8px; border-bottom: 1px solid var(--border-soft); vertical-align: top; color: var(--on-surface); }
    tr:last-child td { border-bottom: 0; }
    tbody tr:hover td { background: var(--table-row-hover); }
    .muted { color: var(--on-surface-variant); font-size: 12px; line-height: 18px; }
    .badge { display: inline-flex; align-items: center; padding: 3px 9px; border-radius: 999px; font-size: 11px; font-weight: 700; white-space: nowrap; border: 1px solid transparent; }
    .badge-green { background: var(--badge-green-bg); color: var(--badge-green-text); border-color: var(--badge-green-border); }
    .badge-red { background: var(--badge-red-bg); color: var(--badge-red-text); border-color: var(--badge-red-border); }
    .badge-amber { background: var(--badge-amber-bg); color: var(--badge-amber-text); border-color: var(--badge-amber-border); }
    .badge-blue { background: var(--badge-blue-bg); color: var(--badge-blue-text); border-color: var(--badge-blue-border); }
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 7px;
      padding: 10px 15px;
      border-radius: 12px;
      border: 1px solid transparent;
      font-family: inherit;
      font-weight: 700;
      font-size: 13px;
      line-height: 18px;
      cursor: pointer;
      background: linear-gradient(90deg, var(--primary), var(--hot-pink-btn));
      color: var(--on-primary);
      box-shadow: 0 0 20px rgba(139, 92, 246, .26);
      transition: all 150ms ease-out;
      white-space: nowrap;
    }
    .btn:hover { filter: brightness(1.1); box-shadow: 0 0 28px rgba(236, 72, 153, .38); color: #fff; transform: translateY(-1px); }
    .btn:active { transform: scale(.99); }
    .btn:disabled { opacity: .65; cursor: wait; }
    .btn-secondary { background: var(--btn-secondary-bg); color: var(--btn-secondary-text); border-color: var(--btn-secondary-border); box-shadow: none; }
    .btn-secondary:hover { background: var(--surface-container); border-color: var(--violet-glow); color: var(--on-surface); box-shadow: 0 0 16px rgba(139, 92, 246, .18); }
    .btn-danger { background: var(--btn-danger-bg); color: var(--btn-danger-text); border-color: var(--btn-danger-border); box-shadow: none; }
    .btn-danger:hover { filter: none; background: var(--btn-danger-bg); border-color: var(--btn-danger-text); color: var(--btn-danger-text); box-shadow: 0 0 18px rgba(244, 63, 94, .22); }
    .btn-small { padding: 7px 11px; font-size: 12px; border-radius: 10px; }
    .actions { display: flex; gap: 8px; flex-wrap: wrap; align-items: center; }
    .alert { padding: 12px 14px; border-radius: 14px; margin-bottom: 16px; font-size: 13px; line-height: 20px; border: 1px solid transparent; }
    .alert a { font-weight: 700; }
    .alert-success { background: var(--alert-success-bg); border-color: var(--alert-success-border); color: var(--alert-success-text); }
    .alert-error { background: var(--alert-error-bg); border-color: var(--alert-error-border); color: var(--alert-error-text); }
    .alert-info { background: var(--alert-info-bg); border-color: var(--alert-info-border); color: var(--alert-info-text); }
    .alert-warning { background: var(--alert-warning-bg); border-color: var(--alert-warning-border); color: var(--alert-warning-text); }
    .searchbar { display: flex; gap: 10px; margin-bottom: 16px; }
    .searchbar input { flex: 1; }
    input[type=text], input[type=email], input[type=password], input[type=date], input[type=number], textarea, select {
      width: 100%;
      padding: 11px 13px;
      border: 1px solid var(--input-border);
      border-radius: var(--radius-input);
      font-family: inherit;
      font-size: 13px;
      background: var(--surface-input);
      color: var(--on-surface);
      outline: none;
      transition: border-color 150ms ease-out, box-shadow 150ms ease-out, background-color 200ms ease-out;
    }
    input::placeholder, textarea::placeholder { color: var(--input-placeholder); }
    input:focus, textarea:focus, select:focus { border-color: var(--violet-glow); box-shadow: 0 0 0 3px var(--focus-ring); }
    input[type=checkbox], input[type=radio] { width: auto; accent-color: var(--violet-glow); }
    select option { background: var(--surface-container); color: var(--on-surface); }
    textarea { min-height: 120px; resize: vertical; }
    label.field { display: block; font-size: 12px; font-weight: 600; margin: 14px 0 6px; color: var(--on-surface); }
    .form-grid { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 22px; }
    .site-list { border: 1px solid var(--input-border); border-radius: 14px; max-height: 420px; overflow: auto; padding: 6px; background: var(--site-list-bg); }
    .site-item { display: flex; gap: 9px; align-items: flex-start; padding: 8px 7px; border-bottom: 1px solid var(--border-soft); font-size: 13px; }
    .site-item:last-child { border-bottom: 0; }
    .site-item input { width: auto; margin-top: 3px; }
    .temp-pass {
      font-size: 22px;
      font-weight: 800;
      letter-spacing: .08em;
      color: var(--temp-pass-text);
      background: var(--temp-pass-bg);
      border: 1px dashed var(--temp-pass-border);
      border-radius: 14px;
      padding: 12px 16px;
      display: inline-block;
      font-family: "JetBrains Mono", monospace;
    }
    .copy-area { width: 100%; min-height: 110px; margin-top: 10px; background: var(--surface-input); color: var(--on-surface); }
    .who strong { color: var(--on-surface); }
    @media (max-width: 880px) {
      .shell { flex-direction: column; }
      .sidebar { width: 100%; flex: none; padding: 14px 16px; border-right: 0; border-bottom: 1px solid var(--sidebar-border); }
      .brand { margin-bottom: 14px; }
      .nav { display: flex; gap: 6px; flex-wrap: wrap; }
      .nav a { margin: 0; padding: 8px 11px; }
      .logout { margin-top: 12px; padding-top: 0; }
      .logout button { width: auto; padding: 8px 14px; }
      .form-grid { grid-template-columns: 1fr; }
      main { padding: 20px 14px 34px; }
      .topbar { flex-direction: column; }
      .topbar-right { width: 100%; justify-content: space-between; }
      .topbar .who { text-align: left; }
    }
  </style>
</head>
<body>
<div class="shell">
  <aside class="sidebar">
    <div class="brand">
      <img src="/assets/logo.png" alt="ViaComunicativa">
      <div>ViaComunicativa <small>Panel de administración</small></div>
    </div>
    <nav class="nav">
      <?php foreach ($navItems as $item): ?>
        <?php $active = $isNavActive($item); ?>
        <a href="<?= esc($item['href']) ?>" class="<?= $active ? 'active' : '' ?>"<?= $active ? ' aria-current="page"' : '' ?>><?= esc($item['label']) ?></a>
      <?php endforeach; ?>
    </nav>
    <form class="logout" method="post" action="/admin/logout">
      <?= csrf_field() ?>
      <button type="submit">Cerrar sesión</button>
    </form>
  </aside>
  <main>
    <div class="topbar">
      <h1><?= esc($title ?? 'Panel') ?></h1>
      <div class="topbar-right">
        <button class="theme-toggle" id="theme-toggle" type="button" aria-label="Cambiar tema">
          <span class="material-symbols-outlined" id="theme-icon" aria-hidden="true">light_mode</span>
          <span id="theme-label">Modo claro</span>
        </button>
        <div class="who"><strong><?= esc($adminName ?? 'Administrador') ?></strong><br><?= esc($adminEmail ?? '') ?></div>
      </div>
    </div>
    <?php if (session()->getFlashdata('success')): ?>
      <div class="alert alert-success"><?= esc((string) session()->getFlashdata('success')) ?></div>
    <?php endif; ?>
    <?php if (session()->getFlashdata('error')): ?>
      <div class="alert alert-error"><?= esc((string) session()->getFlashdata('error')) ?></div>
    <?php endif; ?>
    <?= $content ?>
  </main>
</div>
<script>
  (function () {
    var root = document.documentElement;
    var button = document.getElementById('theme-toggle');
    var icon = document.getElementById('theme-icon');
    var label = document.getElementById('theme-label');
    if (!button || !icon || !label) return;

    function syncThemeUI() {
      var isLight = root.getAttribute('data-theme') === 'light';
      icon.textContent = isLight ? 'dark_mode' : 'light_mode';
      label.textContent = isLight ? '' : '';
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
