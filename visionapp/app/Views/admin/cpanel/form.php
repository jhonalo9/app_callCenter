<?php if (! empty($error)): ?>
  <div class="alert alert-error"><?= esc((string) $error) ?></div>
<?php endif; ?>

<div class="card" style="max-width:820px;">
  <h2 style="margin:0 0 4px; font-size:17px;"><?= $mode === 'create' ? 'Nueva conexión cPanel' : 'Editar conexión cPanel' ?></h2>
  <p class="muted" style="margin:0 0 12px;">
    Cuenta: <strong><?= esc((string) $account['display_name']) ?></strong>. El API Token se guarda cifrado y no se vuelve a mostrar.
  </p>

  <form id="cpanel-form" method="post" action="<?= $mode === 'create' ? '/admin/accounts/' . (int) $accountId . '/cpanel/create' : '/admin/cpanel/' . (int) $connection['id'] . '/edit' ?>">
    <?= csrf_field() ?>

    <div class="form-grid">
      <div>
        <label class="field" for="label">Nombre de la conexión</label>
        <input id="label" type="text" name="label" required value="<?= esc((string) $values['label']) ?>" placeholder="Ej: Hosting principal cliente">

        <label class="field" for="host">Host de cPanel</label>
        <input id="host" type="text" name="host" required value="<?= esc((string) $values['host']) ?>" placeholder="midominio.com o server123.proveedor.com">
        <p class="muted" style="margin:6px 0 0;">Sin <code>https://</code>. Ejemplo: <code>midominio.com</code></p>

        <label class="field" for="port">Puerto</label>
        <input id="port" type="text" name="port" required value="<?= esc((string) $values['port']) ?>" placeholder="2083">
      </div>

      <div>
        <label class="field" for="username">Usuario de cPanel</label>
        <input id="username" type="text" name="username" required value="<?= esc((string) $values['username']) ?>" placeholder="usuario_cpanel">

        <label class="field" for="token">API Token de cPanel</label>
        <input id="token" type="password" name="token" autocomplete="new-password" <?= $mode === 'create' ? 'required' : '' ?> placeholder="<?= $mode === 'edit' ? 'Dejar en blanco para conservar el token actual' : 'Pega aquí el API Token' ?>">
        <p class="muted" style="margin:6px 0 0;">Se crea en cPanel → Seguridad → Manage API Tokens.</p>

        <label class="field" style="margin-top:16px;">
          <input type="checkbox" name="verify_ssl" value="1" style="width:auto;" <?= ! empty($values['verify_ssl']) ? 'checked' : '' ?>>
          Verificar certificado SSL
        </label>
        <label class="field" style="margin-top:10px;">
          <input type="checkbox" name="is_active" value="1" style="width:auto;" <?= ! empty($values['is_active']) ? 'checked' : '' ?>>
          Conexión activa
        </label>
      </div>
    </div>

    <label class="field">Sitios que usan esta conexión</label>
    <p class="muted" style="margin:0 0 8px;">Marca los dominios de esta cuenta que pertenecen a este cPanel/hosting.</p>
    <?php if (empty($sites)): ?>
      <p class="muted">Esta cuenta no tiene sitios asignados.</p>
    <?php else: ?>
      <div class="site-list">
        <?php foreach ($sites as $site): ?>
          <?php $siteId = (int) $site['id']; ?>
          <label class="site-item">
            <input type="checkbox" name="site_ids[]" value="<?= $siteId ?>" <?= in_array($siteId, array_map('intval', $siteIds), true) ? 'checked' : '' ?>>
            <span>
              <strong><?= esc((string) $site['domain_name']) ?></strong>
              <span class="muted"><?= esc((string) ($site['client_name'] ?? '')) ?></span>
            </span>
          </label>
        <?php endforeach; ?>
      </div>
    <?php endif; ?>

    <div style="margin-top:18px;">
      <button class="btn" type="submit"><?= $mode === 'create' ? 'Guardar conexión' : 'Guardar cambios' ?></button>
      <a class="btn btn-secondary" style="margin-left:8px;" href="/admin/accounts/<?= (int) $accountId ?>/edit">Volver a la cuenta</a>
    </div>
  </form>
</div>
