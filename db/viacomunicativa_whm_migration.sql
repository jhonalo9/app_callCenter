USE `viacomunicativa`;

CREATE TABLE IF NOT EXISTS `whm_servers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `label` varchar(255) NOT NULL DEFAULT '',
  `host` varchar(255) NOT NULL,
  `port` smallint UNSIGNED NOT NULL DEFAULT 2087,
  `username` varchar(190) NOT NULL DEFAULT 'root',
  `token_encrypted` text NOT NULL,
  `verify_ssl` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_status` varchar(30) DEFAULT NULL,
  `last_error` varchar(500) DEFAULT NULL,
  `last_checked_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `cpanel_connections`
  ADD COLUMN `credential_type` varchar(20) NOT NULL DEFAULT 'cpanel_token' AFTER `token_encrypted`,
  ADD COLUMN `whm_server_id` bigint UNSIGNED DEFAULT NULL AFTER `credential_type`,
  MODIFY COLUMN `token_encrypted` text NULL,
  ADD KEY `idx_cpanel_connections_whm` (`whm_server_id`),
  ADD CONSTRAINT `fk_cpanel_connections_whm`
    FOREIGN KEY (`whm_server_id`) REFERENCES `whm_servers` (`id`) ON DELETE SET NULL;
