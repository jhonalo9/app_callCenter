CREATE DATABASE IF NOT EXISTS `viacomunicativa`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `viacomunicativa`;

CREATE TABLE IF NOT EXISTS `sites` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `domain_key` varchar(255) NOT NULL,
  `domain_name` varchar(255) NOT NULL,
  `client_name` varchar(255) NOT NULL DEFAULT '',
  `status` varchar(30) DEFAULT NULL,
  `online` tinyint(1) NOT NULL DEFAULT 0,
  `registration_date` date DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `auto_renew` tinyint(1) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `maintenance_status` varchar(255) DEFAULT NULL,
  `hosting_info` text,
  `provider` varchar(190) DEFAULT NULL,
  `registrar` varchar(190) DEFAULT NULL,
  `dns_servers` text,
  `plugins` text,
  `licenses` text,
  `corporate_emails` text,
  `emails` text,
  `phone` varchar(255) DEFAULT NULL,
  `update_phone` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `domain_notes` text,
  `update_notes` text,
  `execution_date` date DEFAULT NULL,
  `last_contact_at` datetime DEFAULT NULL,
  `last_whatsapp_recipient` varchar(190) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_sites_domain_key` (`domain_key`),
  KEY `idx_sites_expiration_date` (`expiration_date`),
  KEY `idx_sites_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `site_services` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `site_id` bigint UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `detail` text,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_site_services_site_id` (`site_id`, `sort_order`),
  CONSTRAINT `fk_site_services_site`
    FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `site_monitoring` (
  `site_id` bigint UNSIGNED NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'unknown',
  `last_checked_at` datetime DEFAULT NULL,
  `http_code` smallint UNSIGNED DEFAULT NULL,
  `error` varchar(500) DEFAULT NULL,
  `consecutive_failures` int UNSIGNED NOT NULL DEFAULT 0,
  `last_notified_status` varchar(20) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`),
  CONSTRAINT `fk_site_monitoring_site`
    FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `login_otps` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `identifier` varchar(190) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `channel` varchar(20) NOT NULL DEFAULT 'email',
  `destination` varchar(190) NOT NULL,
  `domain_ids` text,
  `attempts` int UNSIGNED NOT NULL DEFAULT 0,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_login_otps_identifier` (`identifier`),
  KEY `idx_login_otps_expires_at` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT '',
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_admin_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `accounts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `display_name` varchar(255) NOT NULL DEFAULT '',
  `password_hash` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 1,
  `failed_attempts` int UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_accounts_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `account_identifiers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `account_id` bigint UNSIGNED NOT NULL,
  `type` enum('email','phone','domain') NOT NULL,
  `value` varchar(255) NOT NULL,
  `normalized_value` varchar(255) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_account_identifiers_type_value` (`type`, `normalized_value`),
  KEY `idx_account_identifiers_account` (`account_id`),
  CONSTRAINT `fk_account_identifiers_account`
    FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `account_sites` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `account_id` bigint UNSIGNED NOT NULL,
  `site_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_account_sites_account_site` (`account_id`, `site_id`),
  KEY `idx_account_sites_site` (`site_id`),
  CONSTRAINT `fk_account_sites_account`
    FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_account_sites_site`
    FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

CREATE TABLE IF NOT EXISTS `cpanel_connections` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `account_id` bigint UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL DEFAULT '',
  `host` varchar(255) NOT NULL,
  `port` smallint UNSIGNED NOT NULL DEFAULT 2083,
  `username` varchar(190) NOT NULL,
  `token_encrypted` text,
  `credential_type` varchar(20) NOT NULL DEFAULT 'cpanel_token',
  `whm_server_id` bigint UNSIGNED DEFAULT NULL,
  `verify_ssl` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_status` varchar(30) DEFAULT NULL,
  `last_error` varchar(500) DEFAULT NULL,
  `last_checked_at` datetime DEFAULT NULL,
  `last_synced_at` datetime DEFAULT NULL,
  `snapshot_json` longtext,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_cpanel_connections_account` (`account_id`),
  KEY `idx_cpanel_connections_whm` (`whm_server_id`),
  CONSTRAINT `fk_cpanel_connections_account`
    FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cpanel_connections_whm`
    FOREIGN KEY (`whm_server_id`) REFERENCES `whm_servers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `cpanel_connection_sites` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `connection_id` bigint UNSIGNED NOT NULL,
  `site_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cpanel_connection_sites_conn_site` (`connection_id`, `site_id`),
  KEY `idx_cpanel_connection_sites_site` (`site_id`),
  CONSTRAINT `fk_cpanel_connection_sites_connection`
    FOREIGN KEY (`connection_id`) REFERENCES `cpanel_connections` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cpanel_connection_sites_site`
    FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
