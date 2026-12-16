USE `viacomunicativa`;

SET NAMES utf8mb4;
SET SESSION sql_mode = '';

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `site_monitoring`;
TRUNCATE TABLE `site_services`;
TRUNCATE TABLE `sites`;
SET FOREIGN_KEY_CHECKS = 1;

DROP TEMPORARY TABLE IF EXISTS `tmp_site_keys`;
CREATE TEMPORARY TABLE `tmp_site_keys` (
  `domain_key` varchar(255) NOT NULL,
  PRIMARY KEY (`domain_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `tmp_site_keys` (`domain_key`)
SELECT DISTINCT LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(`domain_name`)))) COLLATE utf8mb4_unicode_ci
FROM `jgjvvtcu_sistema`.`domains`
WHERE TRIM(COALESCE(`domain_name`, '')) <> ''
UNION
SELECT DISTINCT LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(`domain`)))) COLLATE utf8mb4_unicode_ci
FROM `jgjvvtcu_soporte`.`updates`
WHERE `category` = 'client'
  AND TRIM(COALESCE(`domain`, '')) <> '';

CREATE TEMPORARY TABLE `tmp_domains` AS
SELECT
  `id`,
  `client_name`,
  `domain_name`,
  `registration_date`,
  `expiration_date`,
  `auto_renew`,
  `status`,
  `price`,
  `hosting_info`,
  `dns_servers`,
  `notes`,
  `plugins`,
  `licenses`,
  `maintenance_status`,
  `corporate_emails`,
  `emails`,
  `phone`,
  `created_at`,
  `updated_at`,
  `domain_key`
FROM (
  SELECT
    d.`id`,
    d.`client_name`,
    d.`domain_name`,
    d.`registration_date`,
    d.`expiration_date`,
    d.`auto_renew`,
    d.`status`,
    d.`price`,
    d.`hosting_info`,
    d.`dns_servers`,
    d.`notes`,
    d.`plugins`,
    d.`licenses`,
    d.`maintenance_status`,
    d.`corporate_emails`,
    d.`emails`,
    d.`phone`,
    d.`created_at`,
    d.`updated_at`,
    LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(d.`domain_name`)))) COLLATE utf8mb4_unicode_ci AS `domain_key`,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(d.`domain_name`)))) COLLATE utf8mb4_unicode_ci
      ORDER BY d.`id`
    ) AS `rn`
  FROM `jgjvvtcu_sistema`.`domains` d
  WHERE TRIM(COALESCE(d.`domain_name`, '')) <> ''
) ranked_domains
WHERE `rn` = 1;

CREATE TEMPORARY TABLE `tmp_updates` AS
SELECT
  `id`,
  `domain`,
  `phone`,
  `email`,
  `domain_provider`,
  `provider`,
  `execution_date`,
  `expiration_date`,
  `notes`,
  `created_at`,
  `domain_key`
FROM (
  SELECT
    u.`id`,
    u.`domain`,
    u.`phone`,
    u.`email`,
    u.`domain_provider`,
    u.`provider`,
    u.`execution_date`,
    u.`expiration_date`,
    u.`notes`,
    u.`created_at`,
    LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(u.`domain`)))) COLLATE utf8mb4_unicode_ci AS `domain_key`,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(u.`domain`)))) COLLATE utf8mb4_unicode_ci
      ORDER BY u.`id` DESC
    ) AS `rn`
  FROM `jgjvvtcu_soporte`.`updates` u
  WHERE u.`category` = 'client'
    AND TRIM(COALESCE(u.`domain`, '')) <> ''
) ranked_updates
WHERE `rn` = 1;

CREATE TEMPORARY TABLE `tmp_last_contact` AS
SELECT `domain_key`, `recipient`, `created_at`
FROM (
  SELECT
    LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(m.`domain`)))) COLLATE utf8mb4_unicode_ci AS `domain_key`,
    m.`recipient`,
    m.`created_at`,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(m.`domain`)))) COLLATE utf8mb4_unicode_ci
      ORDER BY m.`created_at` DESC, m.`id` DESC
    ) AS `rn`
  FROM `jgjvvtcu_soporte`.`message_logs` m
  WHERE m.`channel` = 'whatsapp'
    AND TRIM(COALESCE(m.`domain`, '')) <> ''
) ranked_contacts
WHERE `rn` = 1;

CREATE TEMPORARY TABLE `tmp_monitoring` AS
SELECT
  `domain_key`,
  `last_status`,
  `last_checked_at`,
  `last_http_code`,
  `last_error`,
  `consecutive_failures`,
  `last_notified_status`,
  `updated_at`
FROM (
  SELECT
    LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(w.`domain`)))) COLLATE utf8mb4_unicode_ci AS `domain_key`,
    w.`last_status`,
    w.`last_checked_at`,
    w.`last_http_code`,
    w.`last_error`,
    w.`consecutive_failures`,
    w.`last_notified_status`,
    w.`updated_at`,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(TRAILING '.' FROM TRIM(LEADING 'www.' FROM TRIM(w.`domain`)))) COLLATE utf8mb4_unicode_ci
      ORDER BY w.`updated_at` DESC, w.`last_checked_at` DESC
    ) AS `rn`
  FROM `jgjvvtcu_soporte`.`website_monitoring` w
  WHERE TRIM(COALESCE(w.`domain`, '')) <> ''
) ranked_monitoring
WHERE `rn` = 1;

INSERT INTO `sites` (
  `domain_key`,
  `domain_name`,
  `client_name`,
  `status`,
  `online`,
  `registration_date`,
  `expiration_date`,
  `auto_renew`,
  `price`,
  `maintenance_status`,
  `hosting_info`,
  `provider`,
  `registrar`,
  `dns_servers`,
  `plugins`,
  `licenses`,
  `corporate_emails`,
  `emails`,
  `phone`,
  `update_phone`,
  `contact_email`,
  `domain_notes`,
  `update_notes`,
  `execution_date`,
  `last_contact_at`,
  `last_whatsapp_recipient`,
  `created_at`,
  `updated_at`
)
SELECT
  k.`domain_key`,
  COALESCE(NULLIF(TRIM(d.`domain_name`), ''), NULLIF(TRIM(u.`domain`), ''), k.`domain_key`),
  COALESCE(NULLIF(TRIM(d.`client_name`), ''), NULLIF(TRIM(u.`domain`), ''), k.`domain_key`),
  d.`status`,
  CASE WHEN d.`status` = 'activo' THEN 1 ELSE 0 END,
  d.`registration_date`,
  COALESCE(u.`expiration_date`, d.`expiration_date`),
  d.`auto_renew`,
  d.`price`,
  d.`maintenance_status`,
  d.`hosting_info`,
  u.`provider`,
  u.`domain_provider`,
  d.`dns_servers`,
  d.`plugins`,
  d.`licenses`,
  d.`corporate_emails`,
  d.`emails`,
  d.`phone`,
  u.`phone`,
  NULLIF(TRIM(u.`email`), ''),
  d.`notes`,
  u.`notes`,
  u.`execution_date`,
  lc.`created_at`,
  lc.`recipient`,
  d.`created_at`,
  d.`updated_at`
FROM `tmp_site_keys` k
LEFT JOIN `tmp_domains` d ON d.`domain_key` = k.`domain_key`
LEFT JOIN `tmp_updates` u ON u.`domain_key` = k.`domain_key`
LEFT JOIN `tmp_last_contact` lc ON lc.`domain_key` = k.`domain_key`
WHERE d.`id` IS NOT NULL
   OR u.`id` IS NOT NULL;

INSERT INTO `site_services` (`site_id`, `name`, `detail`, `active`, `sort_order`, `created_at`, `updated_at`)
SELECT
  s.`id`,
  'Dominio',
  s.`domain_name`,
  s.`online`,
  1,
  COALESCE(s.`created_at`, NOW()),
  COALESCE(s.`updated_at`, NOW())
FROM `sites` s;

INSERT INTO `site_services` (`site_id`, `name`, `detail`, `active`, `sort_order`, `created_at`, `updated_at`)
SELECT
  s.`id`,
  'Hosting',
  COALESCE(NULLIF(TRIM(s.`hosting_info`), ''), NULLIF(TRIM(s.`provider`), '')),
  1,
  2,
  COALESCE(s.`created_at`, NOW()),
  COALESCE(s.`updated_at`, NOW())
FROM `sites` s
WHERE COALESCE(NULLIF(TRIM(s.`hosting_info`), ''), NULLIF(TRIM(s.`provider`), '')) IS NOT NULL;

INSERT INTO `site_services` (`site_id`, `name`, `detail`, `active`, `sort_order`, `created_at`, `updated_at`)
SELECT
  s.`id`,
  'Plugins',
  TRIM(s.`plugins`),
  1,
  3,
  COALESCE(s.`created_at`, NOW()),
  COALESCE(s.`updated_at`, NOW())
FROM `sites` s
WHERE TRIM(COALESCE(s.`plugins`, '')) <> '';

INSERT INTO `site_services` (`site_id`, `name`, `detail`, `active`, `sort_order`, `created_at`, `updated_at`)
SELECT
  s.`id`,
  'Correo corporativo',
  TRIM(s.`corporate_emails`),
  1,
  4,
  COALESCE(s.`created_at`, NOW()),
  COALESCE(s.`updated_at`, NOW())
FROM `sites` s
WHERE TRIM(COALESCE(s.`corporate_emails`, '')) <> '';

INSERT INTO `site_monitoring` (
  `site_id`,
  `status`,
  `last_checked_at`,
  `http_code`,
  `error`,
  `consecutive_failures`,
  `last_notified_status`,
  `updated_at`
)
SELECT
  s.`id`,
  COALESCE(m.`last_status`, 'unknown'),
  m.`last_checked_at`,
  m.`last_http_code`,
  m.`last_error`,
  COALESCE(m.`consecutive_failures`, 0),
  m.`last_notified_status`,
  m.`updated_at`
FROM `sites` s
INNER JOIN `tmp_monitoring` m ON m.`domain_key` = s.`domain_key`;

DROP TEMPORARY TABLE IF EXISTS `tmp_monitoring`;
DROP TEMPORARY TABLE IF EXISTS `tmp_last_contact`;
DROP TEMPORARY TABLE IF EXISTS `tmp_updates`;
DROP TEMPORARY TABLE IF EXISTS `tmp_domains`;
DROP TEMPORARY TABLE IF EXISTS `tmp_site_keys`;
