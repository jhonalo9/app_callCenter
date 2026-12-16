<?php
  $serverId = (int) $server['id'];
  $status = (string) ($server['last_status'] ?? '');
  $badge = $status === 'ok'
      ? '<span class="badge badge-green">Conectado</span>'
      : ($status === 'error'
          ? '<span class="badge badge-red">Error</span>'
          : '<span class="badge badge-blue">Sin probar</span>');
?>
<div class="actions" style="justify-content:space-between; margin-bottom:16px;">
  <div>
    <strong><?= esc((string) $server['label']) ?></strong>
    <span class="muted">· <?= esc((string) $server['host']) ?>:<?= (int) $server['port'] ?></span>
    <?= $badge ?>
  </div>
  <div class="actions">
    <form method="post" action="/admin/whm/<?= $serverId ?>/auto-link" style="display:inline;" onsubmit="return confirm('¿Vincular automáticamente todas las cuentas WHM que coincidan con sitios y cuentas de app existentes?');">
      <?= csrf_field() ?>
      <button class="btn btn-small" type="submit">Vincular automáticamente</button>
    </form>
    <a class="btn btn-secondary btn-small" href="/admin/whm">Volver a servidores</a>
    <a class="btn btn-secondary btn-small" href="/admin/accounts">Ir a cuentas app</a>
  </div>
</div>

<?php if (! empty($error)): ?>
  <div class="alert alert-error"><?= esc((string) $error) ?></div>
<?php endif; ?>

<?php if (! empty($createdPass)): ?>
  <div class="alert alert-info">
    Contraseña generada para la cuenta cPanel: <strong><?= esc((string) $createdPass) ?></strong>. Cópiala ahora; no se volverá a mostrar.
  </div>
<?php endif; ?>

<div class="card" style="margin-bottom:18px;">
  <h2 style="margin:0 0 4px; font-size:17px;">Crear cuenta cPanel en WHM</h2>
  <p class="muted" style="margin:0 0 12px;">Crea la cuenta de hosting. Después puedes crear/asignar el sitio y la cuenta de la app.</p>
  <form method="post" action="/admin/whm/<?= $serverId ?>/create-account">
    <?= csrf_field() ?>
    <div class="form-grid">
      <div>
        <label class="field" for="new-domain">Dominio</label>
        <input id="new-domain" type="text" name="domain" required placeholder="cliente.com">
        <label class="field" for="new-user">Usuario cPanel</label>
        <input id="new-user" type="text" name="username" required placeholder="cliente" maxlength="16">
      </div>
      <div>
        <label class="field" for="new-email">Correo de contacto</label>
        <input id="new-email" type="email" name="contactemail" placeholder="contacto@cliente.com">
        <label class="field" for="new-plan">Plan / paquete WHM</label>
        <input id="new-plan" type="text" name="plan" placeholder="Opcional: nombre del paquete">
        <label class="field" for="new-pass">Contraseña cPanel</label>
        <input id="new-pass" type="password" name="password" autocomplete="new-password" placeholder="Vacío para generar automática">
      </div>
    </div>
    <button class="btn" type="submit" style="margin-top:14px;">Crear cuenta cPanel</button>
  </form>
</div>

<div class="card">
  <h2 style="margin:0 0 4px; font-size:17px;">Cuentas cPanel en WHM</h2>
  <p class="muted" style="margin:0 0 12px;">Vincula cada cuenta WHM con el sitio y la cuenta de la app existentes.</p>

  <?php if (empty($accounts)): ?>
    <p class="muted">No se encontraron cuentas cPanel o no se pudo consultar WHM.</p>
  <?php else: ?>
    <div style="overflow:auto;">
      <table>
        <thead>
          <tr><th>Usuario cPanel</th><th>Dominio</th><th>Plan / Espacio</th><th>Estado WHM</th><th>Vínculo app</th><th>Acciones</th></tr>
        </thead>
        <tbody>
          <?php foreach ($accounts as $account): ?>
            <?php
              $user = (string) $account['user'];
              $site = $account['site'] ?? null;
              $appAccount = $account['app_account'] ?? null;
              $connection = $account['connection'] ?? null;
              $linkedSites = $account['linked_sites'] ?? [];
            ?>
            <tr>
              <td><strong><?= esc($user) ?></strong></td>
              <td>
                <?= esc((string) $account['domain']) ?>
                <?php if (! empty($account['email'])): ?><div class="muted"><?= esc((string) $account['email']) ?></div><?php endif; ?>
              </td>
              <td>
                <?= esc((string) $account['plan']) ?>
                <div class="muted">Disco: <?= esc((string) ($account['disk_used'] ?? '—')) ?> / <?= esc((string) ($account['disk_limit'] ?? '—')) ?></div>
              </td>
              <td>
                <?= ! empty($account['suspended'])
                    ? '<span class="badge badge-red">Suspendida</span>'
                    : '<span class="badge badge-green">Activa</span>' ?>
              </td>
              <td>
                <?php if ($connection !== null): ?>
                  <span class="badge badge-green">Vinculada</span>
                  <?php if ($appAccount !== null): ?>
                    <div><a href="/admin/accounts/<?= (int) $appAccount['id'] ?>/edit"><?= esc((string) $appAccount['display_name']) ?></a></div>
                  <?php endif; ?>
                  <?php foreach ($linkedSites as $ls): ?>
                    <div class="muted"><?= esc((string) $ls['domain_name']) ?></div>
                  <?php endforeach; ?>
                <?php elseif ($site === null): ?>
                  <span class="badge badge-amber">Sin sitio en la app</span>
                <?php elseif ($appAccount === null): ?>
                  <span class="badge badge-amber">Sitio sin cuenta app</span>
                  <div class="muted" style="margin-top:4px;"><?= esc((string) $site['domain_name']) ?></div>
                <?php else: ?>
                  <span class="badge badge-blue">Lista para vincular</span>
                  <div class="muted"><?= esc((string) $site['domain_name']) ?> · <?= esc((string) $appAccount['display_name']) ?></div>
                <?php endif; ?>
              </td>
              <td>
                <div class="actions">
                  <?php if ($connection === null && $site !== null && $appAccount !== null): ?>
                    <form method="post" action="/admin/whm/<?= $serverId ?>/accounts/<?= esc($user, 'url') ?>/link" style="display:inline;">
                      <?= csrf_field() ?>
                      <button class="btn btn-small" type="submit">Vincular</button>
                    </form>
                  <?php elseif ($site !== null && $appAccount === null): ?>
                    <a class="btn btn-small" href="/admin/accounts/create?site_id=<?= (int) $site['id'] ?>">Crear cuenta app</a>
                  <?php endif; ?>

                  <?php if (! empty($account['suspended'])): ?>
                    <form method="post" action="/admin/whm/<?= $serverId ?>/accounts/<?= esc($user, 'url') ?>/unsuspend" style="display:inline;">
                      <?= csrf_field() ?>
                      <button class="btn btn-secondary btn-small" type="submit">Reactivar</button>
                    </form>
                  <?php else: ?>
                    <form method="post" action="/admin/whm/<?= $serverId ?>/accounts/<?= esc($user, 'url') ?>/suspend" style="display:inline;" onsubmit="return confirm('¿Suspender la cuenta <?= esc($user, 'js') ?> en WHM?');">
                      <?= csrf_field() ?>
                      <button class="btn btn-danger btn-small" type="submit">Suspender</button>
                    </form>
                  <?php endif; ?>
                </div>

                <form method="post" action="/admin/whm/<?= $serverId ?>/accounts/<?= esc($user, 'url') ?>/password" style="display:flex; gap:6px; margin-top:8px; min-width:220px;">
                  <?= csrf_field() ?>
                  <input type="password" name="password" placeholder="Nueva clave cPanel" autocomplete="new-password" style="padding:6px 8px; font-size:12px;">
                  <button class="btn btn-secondary btn-small" type="submit">Cambiar</button>
                </form>
              </td>
            </tr>
          <?php endforeach; ?>
        </tbody>
      </table>
    </div>
  <?php endif; ?>
</div>
