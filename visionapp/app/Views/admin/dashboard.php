<div class="grid">
  <div class="card"><div class="stat"><?= esc((string) $sitesCount) ?></div><div class="stat-label">Sitios registrados</div></div>
  <div class="card"><div class="stat"><?= esc((string) $accountsCount) ?></div><div class="stat-label">Cuentas de acceso</div></div>
  <div class="card"><div class="stat"><?= esc((string) $activeAccounts) ?></div><div class="stat-label">Cuentas activas</div></div>
  <div class="card"><div class="stat"><?= esc((string) $pendingChange) ?></div><div class="stat-label">Pendientes de cambiar clave</div></div>
  <div class="card"><div class="stat"><?= esc((string) $unassignedSites) ?></div><div class="stat-label">Sitios sin cuenta asignada</div></div>
</div>

<div class="card">
  <div class="actions" style="justify-content:space-between; margin-bottom:14px;">
    <strong>Cuentas recientes</strong>
    <a class="btn btn-small" href="/admin/accounts/create">Crear cuenta</a>
  </div>
  <?php if (empty($recentAccounts)): ?>
    <p class="muted">Aún no hay cuentas creadas.</p>
  <?php else: ?>
    <table>
      <thead><tr><th>Cuenta</th><th>Estado</th><th>Cambio de clave</th><th>Último acceso</th><th></th></tr></thead>
      <tbody>
        <?php foreach ($recentAccounts as $account): ?>
          <tr>
            <td><?= esc((string) $account['display_name']) ?></td>
            <td><?= ((bool) $account['is_active']) ? '<span class="badge badge-green">Activa</span>' : '<span class="badge badge-red">Inactiva</span>' ?></td>
            <td><?= ((bool) $account['must_change_password']) ? '<span class="badge badge-amber">Pendiente</span>' : '<span class="badge badge-green">OK</span>' ?></td>
            <td><?= esc((string) ($account['last_login_at'] ?? 'Nunca')) ?></td>
            <td><a class="btn btn-secondary btn-small" href="/admin/accounts/<?= esc((string) $account['id']) ?>/edit">Editar</a></td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  <?php endif; ?>
</div>
