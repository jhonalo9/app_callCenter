<div class="alert alert-success">
  Cliente <strong><?= esc((string) $clientName) ?></strong> creado correctamente para <strong><?= esc((string) $domain) ?></strong>.
</div>

<div class="form-grid">
  <div class="card">
    <h2 style="margin:0 0 10px; font-size:17px;">Acceso a la app</h2>
    <p class="muted" style="margin:0 0 10px;">Usuario(s): <strong><?= esc(implode(' o ', $identifiers)) ?></strong></p>
    <p class="muted" style="margin:0 0 8px;">Contraseña temporal:</p>
    <div class="temp-pass"><?= esc((string) $appPassword) ?></div>
    <p class="muted" style="margin:12px 0 0;">Se muestra una sola vez. El cliente deberá cambiarla al ingresar.</p>

    <label class="field" for="whatsapp-text">Mensaje para WhatsApp</label>
    <textarea id="whatsapp-text" class="copy-area" readonly><?= esc((string) $whatsappText) ?></textarea>
    <button class="btn btn-secondary btn-small" type="button" style="margin-top:8px;" onclick="navigator.clipboard && navigator.clipboard.writeText(document.getElementById('whatsapp-text').value)">Copiar mensaje</button>
  </div>

  <div>
    <?php if (! empty($provision)): ?>
      <div class="card" style="margin-bottom:18px;">
        <h2 style="margin:0 0 10px; font-size:17px;">Cuenta cPanel / WHM</h2>
        <p class="muted" style="margin:0 0 6px;">Servidor: <strong><?= esc((string) $server['label']) ?></strong> (<?= esc((string) $server['host']) ?>)</p>
        <p class="muted" style="margin:0 0 6px;">Usuario cPanel: <strong><?= esc((string) $cpanelUser) ?></strong></p>
        <p class="muted" style="margin:0 0 8px;">Contraseña cPanel:</p>
        <div class="temp-pass" style="font-size:17px;"><?= esc((string) $cpanelPassword) ?></div>
        <p class="muted" style="margin:10px 0 0;">Compártela solo si el cliente necesita acceder a su cPanel.</p>
        <p class="muted" style="margin:8px 0 0;">Sincronización inicial: <strong><?= esc((string) $syncStatus) ?></strong></p>
        <?php if (! empty($syncError)): ?>
          <p class="muted" style="color:var(--error-text); margin-top:4px;"><?= esc((string) $syncError) ?></p>
        <?php endif; ?>
      </div>
    <?php endif; ?>

    <div class="card">
      <h2 style="margin:0 0 10px; font-size:17px;">Siguientes pasos</h2>
      <div class="actions">
        <a class="btn" href="/admin/accounts/<?= (int) $accountId ?>/edit">Ver cuenta del cliente</a>
        <a class="btn btn-secondary" href="/admin/clients/create">Crear otro cliente</a>
      </div>
      <p class="muted" style="margin:12px 0 0;">También puedes probar y volver a sincronizar la conexión desde la cuenta del cliente.</p>
    </div>
  </div>
</div>
