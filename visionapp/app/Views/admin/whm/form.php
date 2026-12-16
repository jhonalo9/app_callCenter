<?php if (! empty($error)): ?>
  <div class="alert alert-error"><?= esc((string) $error) ?></div>
<?php endif; ?>

<div class="card" style="max-width:760px;">
  <h2 style="margin:0 0 4px; font-size:17px;"><?= $mode === 'create' ? 'Nuevo servidor WHM' : 'Editar servidor WHM' ?></h2>
  <p class="muted" style="margin:0 0 12px;">El token se guarda cifrado y no se vuelve a mostrar. En WHM puedes crear el token en Desarrollo → Administrar tokens de API.</p>

  <form method="post" action="<?= $mode === 'create' ? '/admin/whm/create' : '/admin/whm/' . (int) $server['id'] . '/edit' ?>">
    <?= csrf_field() ?>

    <div class="form-grid">
      <div>
        <label class="field" for="label">Nombre del servidor</label>
        <input id="label" type="text" name="label" required value="<?= esc((string) $values['label']) ?>" placeholder="Servidor principal">

        <label class="field" for="host">Host de WHM</label>
        <input id="host" type="text" name="host" required value="<?= esc((string) $values['host']) ?>" placeholder="server123.proveedor.com">
        <p class="muted" style="margin:6px 0 0;">Sin <code>https://</code>.</p>

        <label class="field" for="port">Puerto</label>
        <input id="port" type="text" name="port" required value="<?= esc((string) $values['port']) ?>" placeholder="2087">
      </div>

      <div>
        <label class="field" for="username">Usuario WHM</label>
        <input id="username" type="text" name="username" required value="<?= esc((string) $values['username']) ?>" placeholder="root">

        <label class="field" for="token">API Token de WHM</label>
        <input id="token" type="password" name="token" autocomplete="new-password" <?= $mode === 'create' ? 'required' : '' ?> placeholder="<?= $mode === 'edit' ? 'Dejar en blanco para conservar el token actual' : 'Pega aquí el API Token de WHM' ?>">
        <p class="muted" style="margin:6px 0 0;">Debe ser un token con permisos de root/reseller.</p>

        <label class="field" style="margin-top:16px;">
          <input type="checkbox" name="verify_ssl" value="1" style="width:auto;" <?= ! empty($values['verify_ssl']) ? 'checked' : '' ?>>
          Verificar certificado SSL
        </label>
        <label class="field" style="margin-top:10px;">
          <input type="checkbox" name="is_active" value="1" style="width:auto;" <?= ! empty($values['is_active']) ? 'checked' : '' ?>>
          Servidor activo
        </label>
      </div>
    </div>

    <div style="margin-top:18px;">
      <button class="btn" type="submit"><?= $mode === 'create' ? 'Guardar servidor' : 'Guardar cambios' ?></button>
      <a class="btn btn-secondary" style="margin-left:8px;" href="/admin/whm">Volver</a>
    </div>
  </form>
</div>
