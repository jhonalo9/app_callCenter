<?php if (! empty($error)): ?>
  <div class="alert alert-error"><?= esc((string) $error) ?></div>
<?php endif; ?>
<?php if (! empty($success)): ?>
  <div class="alert alert-success"><?= esc((string) $success) ?></div>
<?php endif; ?>

<?php if (! empty($tempPass)): ?>
  <div class="card" style="margin-bottom:18px; border-color:rgba(139,92,246,.55);">
    <strong>Contraseña temporal</strong>
    <p class="muted" style="margin:6px 0 12px;">Se muestra una sola vez. Cópiala y envíala por WhatsApp junto con el APK.</p>
    <div class="temp-pass"><?= esc((string) $tempPass) ?></div>
    <?php if (! empty($whatsappText)): ?>
      <textarea class="copy-area" id="whatsapp-text" readonly><?= esc((string) $whatsappText) ?></textarea>
      <div style="margin-top:10px;">
        <button class="btn btn-secondary btn-small" type="button" onclick="navigator.clipboard && navigator.clipboard.writeText(document.getElementById('whatsapp-text').value)">Copiar mensaje para WhatsApp</button>
      </div>
    <?php endif; ?>
  </div>
<?php endif; ?>

<div class="form-grid">
  <div class="card">
    <h2 style="margin:0 0 4px; font-size:17px;"><?= $mode === 'create' ? 'Nueva cuenta de acceso' : 'Editar cuenta' ?></h2>
    <p class="muted" style="margin:0 0 12px;">Asigna los sitios existentes que verá el cliente en la app.</p>

    <form id="account-main-form" method="post" action="<?= $mode === 'create' ? '/admin/accounts/create' : '/admin/accounts/' . (int) $accountId . '/edit' ?>">
      <?= csrf_field() ?>

      <label class="field" for="display_name">Nombre de la cuenta</label>
      <input id="display_name" type="text" name="display_name" required value="<?= esc((string) $displayName) ?>" placeholder="Ej: Cliente / Empresa">

      <label class="field" for="identifiers">Identificadores de acceso</label>
      <p class="muted" style="margin:0 0 6px;">Uno por línea: correo, dominio o teléfono. El cliente podrá ingresar con cualquiera de ellos.</p>
      <textarea id="identifiers" name="identifiers" required placeholder="cliente@empresa.com&#10;cliente.com&#10;999888777"><?= esc(implode("\n", $identifiers)) ?></textarea>

      <?php if ($mode === 'edit'): ?>
        <label class="field" style="margin-top:16px;">
          <input type="checkbox" name="is_active" value="1" style="width:auto;" <?= $isActive ? 'checked' : '' ?>>
          Cuenta activa
        </label>
      <?php endif; ?>

      <button class="btn" type="submit" style="margin-top:18px;"><?= $mode === 'create' ? 'Crear cuenta y generar contraseña' : 'Guardar cambios' ?></button>
      <a class="btn btn-secondary" style="margin-top:18px; margin-left:8px;" href="/admin/accounts">Volver</a>
    </form>
  </div>

  <div>
    <div class="card" style="margin-bottom:18px;">
      <h2 style="margin:0 0 4px; font-size:17px;">Sitios asignados</h2>
      <p class="muted" style="margin:0 0 10px;">Marca los sitios que este cliente verá en la app.</p>
      <?php if (empty($sites)): ?>
        <p class="muted">No hay sitios registrados.</p>
      <?php else: ?>
        <div class="site-list">
          <?php foreach ($sites as $site): ?>
            <?php $siteId = (int) $site['id']; ?>
            <label class="site-item">
              <input type="checkbox" name="site_ids[]" value="<?= $siteId ?>" <?= in_array($siteId, array_map('intval', $siteIds), true) ? 'checked' : '' ?> form="account-main-form">
              <span>
                <strong><?= esc((string) $site['domain_name']) ?></strong>
                <span class="muted"><?= esc((string) ($site['client_name'] ?? '')) ?></span>
              </span>
            </label>
          <?php endforeach; ?>
        </div>
      <?php endif; ?>
    </div>

    <?php if ($mode === 'edit'): ?>
      <div class="card">
        <h2 style="margin:0 0 6px; font-size:17px;">Restablecer contraseña</h2>
        <p class="muted" style="margin:0 0 12px;">Genera una nueva contraseña temporal y obliga al cliente a cambiarla al ingresar.</p>
        <form method="post" action="/admin/accounts/<?= (int) $accountId ?>/reset-password" onsubmit="return confirm('¿Generar una nueva contraseña temporal?');">
          <?= csrf_field() ?>
          <button class="btn btn-danger" type="submit">Generar nueva contraseña temporal</button>
        </form>
        <p class="muted" style="margin:14px 0 0;">Último acceso: <?= esc((string) ($account['last_login_at'] ?? 'Nunca')) ?></p>
      </div>
    <?php endif; ?>
  </div>
</div>

<?php if ($mode === 'edit'): ?>
  <div class="card" style="margin-top:20px;">
    <div class="actions" style="justify-content:space-between; margin-bottom:12px;">
      <div>
        <h2 style="margin:0 0 4px; font-size:17px;">Conexiones cPanel</h2>
        <p class="muted" style="margin:0;">Cada cliente puede tener una o varias conexiones cPanel/hosting.</p>
      </div>
      <a class="btn btn-small" href="/admin/accounts/<?= (int) $accountId ?>/cpanel/create">Agregar conexión cPanel</a>
    </div>

    <?php if (empty($cpanelConnections)): ?>
      <p class="muted">Esta cuenta aún no tiene conexiones cPanel registradas.</p>
    <?php else: ?>
      <div style="overflow:auto;">
        <table>
          <thead>
            <tr><th>Nombre / Host</th><th>Usuario</th><th>Sitios asignados</th><th>Estado</th><th>Última sincronización</th><th>Acciones</th></tr>
          </thead>
          <tbody>
            <?php foreach ($cpanelConnections as $conn): ?>
              <?php
                $connId = (int) $conn['id'];
                $status = (string) ($conn['last_status'] ?? '');
                $badge = $status === 'ok'
                    ? '<span class="badge badge-green">Conectado</span>'
                    : ($status === 'partial'
                        ? '<span class="badge badge-amber">Parcial</span>'
                        : ($status === 'error'
                            ? '<span class="badge badge-red">Error</span>'
                            : '<span class="badge badge-blue">Sin probar</span>'));
              ?>
              <tr>
                <td>
                  <strong><?= esc((string) $conn['label']) ?></strong>
                  <div class="muted"><?= esc((string) $conn['host']) ?>:<?= (int) $conn['port'] ?></div>
                </td>
                <td><?= esc((string) $conn['username']) ?></td>
                <td>
                  <?php foreach ($conn['sites'] as $siteDomain): ?>
                    <div class="muted"><?= esc($siteDomain) ?></div>
                  <?php endforeach; ?>
                  <?php if (empty($conn['sites'])): ?><span class="muted">Sin sitios</span><?php endif; ?>
                </td>
                <td>
                  <?= $badge ?>
                  <?php if (! empty($conn['last_error'])): ?>
                    <div class="muted" style="color:var(--error-text); margin-top:4px;"><?= esc((string) $conn['last_error']) ?></div>
                  <?php endif; ?>
                </td>
                <td><?= esc((string) ($conn['last_synced_at'] ?? 'Nunca')) ?></td>
                <td>
                  <div class="actions">
                    <a class="btn btn-secondary btn-small" href="/admin/cpanel/<?= $connId ?>/edit">Editar</a>
                    <form method="post" action="/admin/cpanel/<?= $connId ?>/test" style="display:inline;">
                      <?= csrf_field() ?>
                      <button class="btn btn-secondary btn-small" type="submit">Probar</button>
                    </form>
                    <form method="post" action="/admin/cpanel/<?= $connId ?>/sync" style="display:inline;">
                      <?= csrf_field() ?>
                      <button class="btn btn-small" type="submit">Sincronizar</button>
                    </form>
                    <form method="post" action="/admin/cpanel/<?= $connId ?>/delete" style="display:inline;" onsubmit="return confirm('¿Eliminar esta conexión cPanel?');">
                      <?= csrf_field() ?>
                      <button class="btn btn-danger btn-small" type="submit">Eliminar</button>
                    </form>
                  </div>
                </td>
              </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    <?php endif; ?>
  </div>
<?php endif; ?>
