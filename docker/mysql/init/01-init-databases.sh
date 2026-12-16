#!/bin/bash
set -e

APP_DB_USER="viacomunicativa"
APP_DB_PASS="viacomunicativa_2026"

mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" <<-EOSQL
CREATE DATABASE IF NOT EXISTS \`viacomunicativa\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS \`jgjvvtcu_sistema\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS \`jgjvvtcu_soporte\` CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
CREATE USER IF NOT EXISTS '${APP_DB_USER}'@'%' IDENTIFIED BY '${APP_DB_PASS}';
GRANT ALL PRIVILEGES ON \`viacomunicativa\`.* TO '${APP_DB_USER}'@'%';
FLUSH PRIVILEGES;
EOSQL

mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" jgjvvtcu_sistema < /sql-dumps/jgjvvtcu_sistema.sql
mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" jgjvvtcu_soporte < /sql-dumps/jgjvvtcu_soporte.sql

mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" < /sql-dumps/viacomunicativa_schema.sql
mysql -uroot -p"${MYSQL_ROOT_PASSWORD}" < /sql-dumps/viacomunicativa_legacy_import.sql

echo "[init] Base viacomunicativa creada e importada desde los datos legados."
