<div class="actions" style="justify-content:space-between; margin-bottom:16px;">
  <form class="searchbar" method="get" action="/admin/accounts" style="margin:0; flex:1; max-width:560px;">
    <input type="text" name="q" value="<?= esc($q) ?>" placeholder="Buscar cuenta, identificación o dominio">
    <button class="btn" type="submit">Buscar</button>
  </form>
  <a class="btn" href="/admin/accounts/create">Crear cuenta</a>
</div>

<div class="card">
  <div style="overflow:auto;">
    <table>
      <thead>
        <tr><th>Cuenta</th><th>Identificadores</th><th>Sitios asignados</th><th>Estado</th><th>Clave</th><th>Último acceso</th><th></th></tr>
      </thead>
      <tbody>
        <?php if (empty($accounts)): ?>
          <tr><td colspan="7" class="muted">No se encontraron cuentas.</td></tr>
        <?php endif; ?>
        <?php foreach ($accounts as $account): ?>
          <?php $accountId = (int) $account['id']; ?>
          <tr>
            <td><strong><?= esc((string) $account['display_name']) ?></strong></td>
            <td>
              <?php foreach ($identifiersByAccount[$accountId] ?? [] as $identifier): ?>
                <div class="muted">
                  <span class="badge badge-blue"><?= esc((string) $identifier['type']) ?></span>
                  <?= esc((string) $identifier['value']) ?>
                </div>
              <?php endforeach; ?>
            </td>
            <td>
              <?php foreach ($sitesByAccount[$accountId] ?? [] as $site): ?>
                <div class="muted"><?= esc((string) $site['domain_name']) ?></div>
              <?php endforeach; ?>
              <?php if (empty($sitesByAccount[$accountId])): ?><span class="muted">Sin sitios</span><?php endif; ?>
            </td>
            <td><?= ((bool) $account['is_active']) ? '<span class="badge badge-green">Activa</span>' : '<span class="badge badge-red">Inactiva</span>' ?></td>
            <td><?= ((bool) $account['must_change_password']) ? '<span class="badge badge-amber">Temporal</span>' : '<span class="badge badge-green">Personal</span>' ?></td>
            <td><?= esc((string) ($account['last_login_at'] ?? 'Nunca')) ?></td>
            <td>
              <div class="actions">
                <a class="btn btn-secondary btn-small" href="/admin/accounts/<?= $accountId ?>/edit">Editar</a>
                <form method="post" action="/admin/accounts/<?= $accountId ?>/delete" style="display:inline;" onsubmit="return confirm('¿Eliminar esta cuenta? Se eliminarán sus identificadores y conexiones cPanel/WHM de la app. Los sitios y la cuenta cPanel real no se eliminarán.');">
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
</div>
