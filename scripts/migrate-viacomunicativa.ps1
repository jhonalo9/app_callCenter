$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
  $rootPassword = 'viacomunicativa_root_2026'

  docker compose exec -T mysql mysql -uroot "-p$rootPassword" -e "CREATE DATABASE IF NOT EXISTS ``viacomunicativa`` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci; CREATE USER IF NOT EXISTS 'viacomunicativa'@'%' IDENTIFIED BY 'viacomunicativa_2026'; GRANT ALL PRIVILEGES ON ``viacomunicativa``.* TO 'viacomunicativa'@'%'; FLUSH PRIVILEGES;"
  if ($LASTEXITCODE -ne 0) { throw 'No se pudo crear la base viacomunicativa.' }

  docker compose exec -T mysql sh -c "mysql -uroot -p$rootPassword --default-character-set=utf8mb4 < /sql-dumps/viacomunicativa_schema.sql"
  if ($LASTEXITCODE -ne 0) { throw 'No se pudo aplicar el esquema de viacomunicativa.' }

  docker compose exec -T mysql sh -c "mysql -uroot -p$rootPassword --default-character-set=utf8mb4 < /sql-dumps/viacomunicativa_legacy_import.sql"
  if ($LASTEXITCODE -ne 0) { throw 'No se pudo importar los datos legados.' }

  Write-Output 'Base viacomunicativa creada e importada correctamente.'
} finally {
  Pop-Location
}
