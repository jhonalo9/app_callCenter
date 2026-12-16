<?php if (! empty($error)): ?>
  <div class="alert alert-error"><?= esc((string) $error) ?></div>
<?php endif; ?>

<div class="card" style="max-width:900px;">
  <h2 style="margin:0 0 4px; font-size:17px;">Nuevo cliente</h2>
  <p class="muted" style="margin:0 0 12px;">Crea el sitio, la cuenta de la app y, si lo marcas, la cuenta cPanel en WHM en un solo paso.</p>

  <form method="post" action="/admin/clients/create">
    <?= csrf_field() ?>

    <div class="form-grid">
      <div>
        <label class="field" for="client_name">Nombre del cliente / empresa</label>
        <input id="client_name" type="text" name="client_name" required value="<?= esc((string) $values['client_name']) ?>" placeholder="Empresa XYZ">

        <label class="field" for="domain">Dominio</label>
        <input id="domain" type="text" name="domain" required value="<?= esc((string) $values['domain']) ?>" placeholder="cliente.com">

        <label class="field" for="email">Correo del cliente</label>
        <input id="email" type="email" name="email" value="<?= esc((string) $values['email']) ?>" placeholder="contacto@cliente.com">

        <label class="field" for="phone">Teléfono / WhatsApp</label>
        <input id="phone" type="text" name="phone" value="<?= esc((string) $values['phone']) ?>" placeholder="999888777">

        <label class="field" for="expiration_date">Fecha de vencimiento (opcional)</label>
        <input id="expiration_date" type="date" name="expiration_date" value="<?= esc((string) $values['expiration_date']) ?>">

        <label class="field" for="extra_identifiers">Identificadores adicionales (opcional)</label>
        <p class="muted" style="margin:0 0 6px;">Uno por línea. El dominio, correo y teléfono ya se agregan automáticamente.</p>
        <textarea id="extra_identifiers" name="extra_identifiers" style="min-height:70px;" placeholder="otrocorreo@cliente.com"></textarea>
      </div>

      <div>
        <label class="field">
          <input type="checkbox" name="provision_whm" value="1" id="provision_whm" style="width:auto;" <?= ! empty($values['provision_whm']) ? 'checked' : '' ?>>
          Crear cuenta cPanel en WHM
        </label>
        <p class="muted" style="margin:6px 0 12px;">Si no lo marcas, solo se crea el sitio y la cuenta de la app.</p>

        <div id="whm-fields">
          <label class="field" for="whm_server_id">Servidor WHM</label>
          <?php if (empty($servers)): ?>
            <div class="alert alert-info">No hay servidores WHM activos. <a href="/admin/whm/create">Agrega uno aquí</a> o desmarca la creación en WHM.</div>
          <?php else: ?>
            <select id="whm_server_id" name="whm_server_id">
              <?php foreach ($servers as $server): ?>
                <option value="<?= (int) $server['id'] ?>" <?= (int) $values['whm_server_id'] === (int) $server['id'] ? 'selected' : '' ?>>
                  <?= esc((string) $server['label']) ?> · <?= esc((string) $server['host']) ?>
                </option>
              <?php endforeach; ?>
            </select>
          <?php endif; ?>

          <label class="field" for="cpanel_username">Usuario cPanel</label>
          <input id="cpanel_username" type="text" name="cpanel_username" value="<?= esc((string) $values['cpanel_username']) ?>" placeholder="Se sugiere desde el dominio">
          <p class="muted" style="margin:6px 0 0;">Máximo 16 caracteres alfanuméricos, inicia con letra.</p>

          <label class="field" for="cpanel_plan">Plan / paquete WHM</label>
          <input id="cpanel_plan" type="text" name="cpanel_plan" value="<?= esc((string) $values['cpanel_plan']) ?>" placeholder="Opcional: nombre del paquete">

          <label class="field" for="cpanel_password">Contraseña cPanel</label>
          <input id="cpanel_password" type="password" name="cpanel_password" autocomplete="new-password" placeholder="Vacío para generar automática">
        </div>

        <div class="alert alert-info" style="margin-top:16px;">
          La contraseña temporal de la app se generará automáticamente y se mostrará al finalizar.
        </div>
      </div>
    </div>

    <div style="margin-top:18px;">
      <button class="btn" type="submit">Crear cliente y generar accesos</button>
      <a class="btn btn-secondary" style="margin-left:8px;" href="/admin">Cancelar</a>
    </div>
  </form>
</div>

<script>
  (function () {
    var checkbox = document.getElementById('provision_whm');
    var fields = document.getElementById('whm-fields');
    if (!checkbox || !fields) return;
    function sync() { fields.style.display = checkbox.checked ? '' : 'none'; }
    checkbox.addEventListener('change', sync);
    sync();
  })();
</script>
