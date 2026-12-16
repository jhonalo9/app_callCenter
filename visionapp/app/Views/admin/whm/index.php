<div class="actions" style="justify-content:space-between; margin-bottom:16px;">
  <p class="muted" style="margin:0;">Servidores WHM administrados por ViaComunicativa. El token se guarda cifrado.</p>
  <a class="btn" href="/admin/whm/create">Agregar servidor WHM</a>
</div>

<div class="card">
  <?php if (empty($servers)): ?>
    <p class="muted">Aún no hay servidores WHM registrados. Agrega el host y API Token de tu WHM root para empezar.</p>
  <?php else: ?>
    <div style="overflow:auto;">
      <table>
        <thead>
          <tr><th>Servidor</th><th>Host</th><th>Usuario</th><th>Estado</th><th>Última verificación</th><th>Acciones</th></tr>
        </thead>
        <tbody>
          <?php foreach ($servers as $server): ?>
            <?php
              $id = (int) $server['id'];
              $status = (string) ($server['last_status'] ?? '');
              $badge = $status === 'ok'
                  ? '<span class="badge badge-green">Conectado</span>'
                  : ($status === 'error'
                      ? '<span class="badge badge-red">Error</span>'
                      : '<span class="badge badge-blue">Sin probar</span>');
            ?>
            <tr>
              <td><strong><?= esc((string) $server['label']) ?></strong></td>
              <td><?= esc((string) $server['host']) ?>:<?= (int) $server['port'] ?></td>
              <td><?= esc((string) $server['username']) ?></td>
              <td>
                <?= $badge ?>
                <?php if (! empty($server['last_error'])): ?>
                  <div class="muted" style="color:var(--error-text); margin-top:4px;"><?= esc((string) $server['last_error']) ?></div>
                <?php endif; ?>
              </td>
              <td><?= esc((string) ($server['last_checked_at'] ?? 'Nunca')) ?></td>
              <td>
                <div class="actions">
                  <a class="btn btn-small" href="/admin/whm/<?= $id ?>/accounts">Cuentas</a>
                  <a class="btn btn-secondary btn-small" href="/admin/whm/<?= $id ?>/edit">Editar</a>
                  <form method="post" action="/admin/whm/<?= $id ?>/test" style="display:inline;">
                    <?= csrf_field() ?>
                    <button class="btn btn-secondary btn-small" type="submit">Probar</button>
                  </form>
                  <form method="post" action="/admin/whm/<?= $id ?>/delete" style="display:inline;" onsubmit="return confirm('¿Eliminar este servidor WHM? Las conexiones WHM vinculadas quedarán sin servidor.');">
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
