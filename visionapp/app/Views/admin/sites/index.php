<form class="searchbar" method="get" action="/admin/sites">
  <input type="text" name="q" value="<?= esc($q) ?>" placeholder="Buscar por dominio, cliente, teléfono o correo">
  <button class="btn" type="submit">Buscar</button>
</form>

<div class="card">
  <div class="actions" style="justify-content:space-between; margin-bottom:12px;">
    <strong><?= count($sites) ?> sitio(s)</strong>
    <a class="btn btn-small" href="/admin/accounts/create">Crear cuenta</a>
  </div>
  <div style="overflow:auto;">
    <table>
      <thead>
        <tr><th>Dominio</th><th>Cliente</th><th>Contacto</th><th>Estado</th><th>Cuenta(s)</th><th></th></tr>
      </thead>
      <tbody>
        <?php foreach ($sites as $site): ?>
          <?php
            $siteId = (int) $site['id'];
            $linked = $accountsBySite[$siteId] ?? [];
            $contactParts = array_filter([
                $site['phone'] ?? null,
                $site['update_phone'] ?? null,
                $site['contact_email'] ?? null,
                $site['emails'] ?? null,
                $site['corporate_emails'] ?? null,
            ], static fn ($value): bool => trim((string) $value) !== '');
          ?>
          <tr>
            <td><strong><?= esc((string) $site['domain_name']) ?></strong></td>
            <td><?= esc((string) ($site['client_name'] ?? '')) ?></td>
            <td>
              <?php foreach (array_unique($contactParts) as $part): ?>
                <div class="muted"><?= esc((string) $part) ?></div>
              <?php endforeach; ?>
              <?php if ($contactParts === []): ?><span class="muted">Sin contacto</span><?php endif; ?>
            </td>
            <td>
              <?= ((bool) $site['online']) ? '<span class="badge badge-green">En línea</span>' : '<span class="badge badge-red">' . esc((string) ($site['status'] ?: 'Sin estado')) . '</span>' ?>
            </td>
            <td>
              <?php if ($linked === []): ?>
                <span class="badge badge-amber">Sin cuenta</span>
              <?php else: ?>
                <?php foreach ($linked as $link): ?>
                  <div><a href="/admin/accounts/<?= esc((string) $link['account_id']) ?>/edit"><?= esc((string) $link['display_name']) ?></a></div>
                <?php endforeach; ?>
              <?php endif; ?>
            </td>
            <td>
              <?php if ($linked === []): ?>
                <a class="btn btn-small" href="/admin/accounts/create?site_id=<?= $siteId ?>">Crear cuenta</a>
              <?php else: ?>
                <a class="btn btn-secondary btn-small" href="/admin/accounts/<?= esc((string) $linked[0]['account_id']) ?>/edit">Ver cuenta</a>
              <?php endif; ?>
            </td>
          </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>
