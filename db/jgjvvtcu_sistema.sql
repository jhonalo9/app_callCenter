-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 15-12-2026 a las 14:21:14
-- Versión del servidor: 8.0.46-cll-lve
-- Versión de PHP: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `jgjvvtcu_sistema`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('cotizaciones-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1792619939),
('cotizaciones-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1792619939;', 1792619939),
('cotizaciones-cache-erqyftrh@immenseignite.info|216.9.225.163', 'i:1;', 1780220540),
('cotizaciones-cache-erqyftrh@immenseignite.info|216.9.225.163:timer', 'i:1780220540;', 1780220540),
('cotizaciones-cache-ventas@viacomunicativa.com|38.250.131.44', 'i:2;', 1784215170),
('cotizaciones-cache-ventas@viacomunicativa.com|38.250.131.44:timer', 'i:1784215170;', 1784215170),
('cotizaciones-cache-ventas@viacomunicativa.com|38.250.151.11', 'i:1;', 1777504566),
('cotizaciones-cache-ventas@viacomunicativa.com|38.250.151.11:timer', 'i:1777504566;', 1777504566),
('cotizaciones-cache-ventas2@viacomunicativa.com|38.250.131.36', 'i:3;', 1777382528),
('cotizaciones-cache-ventas2@viacomunicativa.com|38.250.131.36:timer', 'i:1777382528;', 1777382528),
('cotizaciones-cache-ventas2@viacomunicativa.com|38.250.131.44', 'i:1;', 1784215184),
('cotizaciones-cache-ventas2@viacomunicativa.com|38.250.131.44:timer', 'i:1784215184;', 1784215184),
('cotizaciones-cache-vmdhdmpl@immenseignite.info|216.9.224.107', 'i:1;', 1780220563),
('cotizaciones-cache-vmdhdmpl@immenseignite.info|216.9.224.107:timer', 'i:1780220563;', 1780220563);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `custom_messages`
--

CREATE TABLE `custom_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('email','whatsapp','both') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `custom_messages`
--

INSERT INTO `custom_messages` (`id`, `user_id`, `name`, `content`, `type`, `domain_name`, `created_at`, `updated_at`) VALUES
(6, 1, 'YOAST SEO OF', 'Buenas Tardes.\n[Dominio]\nDesde ya tienes la herramienta más importante de la actualidad para posicionarte, en este mes estamos instalando un plugin importante para tu web YOAST SEO que optimizara las visitas y te otorgará cliente.\nTenemos Ofertas Especiales.\nwww.viacomunicativa.com\n ¿Te interesaría saber mas?', 'whatsapp', NULL, '2025-12-15 20:37:46', '2025-12-15 20:37:46'),
(7, 1, 'FELIZ NAVIDAD', '¡Felices Fiestas! nosotros.\nEstimado Cliente:\nAl cerrar este año, queremos hacer una pausa para agradecerles la confianza depositada en nuestro equipo. Trabajar a su lado ha sido uno de nuestros mayores logros este 2025.\nQue esta Navidad sea una oportunidad para compartir en familia y que el próximo año esté lleno de nuevos proyectos y éxitos compartidos.\n\nCon gratitud VIA  COMUNICATIVA \"Publicidad que marca tu éxito\"', 'whatsapp', NULL, '2025-12-25 22:04:06', '2025-12-25 22:04:06'),
(10, 1, 'AÑO NUEVO', '¡Bienvenido 2026! Iniciemos este año juntos.\n¡Feliz Año Nuevo! Iniciamos este 2026 con la energía renovada y el firme compromiso de seguir brindándole la excelencia que nos caracteriza.\n\nEsperamos que este primer día del año sea el comienzo de una etapa llena de metas cumplidas y grandes éxitos. Gracias por permitirnos ser parte de su camino.\n\nAtentamente,\n\nEl equipo de VIA COMUNICATIVA \"Publicidad que marca tu éxito\"', 'whatsapp', NULL, '2026-01-01 22:57:54', '2026-01-01 22:57:54'),
(11, 1, 'SOPORTE - VENTA', 'Buenos días,\nSomos Via Comunicativa, agencia de marketing y publicidad especializada en presencia digital y optimización web.\nQueríamos saber si actualmente su web [Dominio] cuentan con alguna actualización, mejora o cambio pendiente para su sitio web, o si han considerado optimizar diseño, velocidad o contenido para potenciar su marca este año.\nNos encantaría evaluar su web y, si lo consideran oportuno, proponerles mejoras concretas alineadas a sus objetivos.\nQuedamos atentos a su respuesta.\nMuchas gracias por su tiempo.\nSaludos cordiales,\nVia Comunicativa\nAgencia de Marketing y Publicidad', 'whatsapp', NULL, '2026-01-27 18:49:57', '2026-01-27 18:49:57');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `domains`
--

CREATE TABLE `domains` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `registration_date` date NOT NULL,
  `expiration_date` date NOT NULL,
  `auto_renew` tinyint(1) NOT NULL DEFAULT '0',
  `status` enum('activo','expirado','pendiente','suspendido') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `price` decimal(10,2) NOT NULL DEFAULT '0.00',
  `hosting_info` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `dns_servers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `plugins` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `licenses` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `maintenance_status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'activo',
  `corporate_emails` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `emails` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `domains`
--

INSERT INTO `domains` (`id`, `user_id`, `client_name`, `domain_name`, `registration_date`, `expiration_date`, `auto_renew`, `status`, `price`, `hosting_info`, `dns_servers`, `notes`, `plugins`, `licenses`, `maintenance_status`, `corporate_emails`, `emails`, `phone`, `created_at`, `updated_at`) VALUES
(226, 1, 'Cliente aforgettools', 'aforgettools.com', '2025-05-03', '2026-05-03', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@aforgettools.com', 'aforgettoolssac@gmail.com', '902947642', '2026-03-25 22:23:33', '2026-03-31 22:47:48'),
(227, 1, 'Cliente agrosurmaquinariaagricola', 'agrosurmaquinariaagricola.com', '2025-11-19', '2026-11-19', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@agrosurmaquinariaagricola.com', NULL, '951378515', '2026-03-25 22:23:33', '2026-04-01 15:10:10'),
(228, 1, 'Cliente ampconfecciones', 'ampconfecciones.com', '2025-07-23', '2026-07-23', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'amp.illakan@gmail.com', NULL, '963374900', '2026-03-25 22:23:33', '2026-04-01 14:02:39'),
(229, 1, 'Cliente armanicomidaybebidas', 'armanicomidaybebidas.com', '2025-04-29', '2026-04-29', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'pedidos@armanicomidaybebidas.com', NULL, '988396276', '2026-03-25 22:23:33', '2026-03-31 22:31:52'),
(230, 1, 'Cliente asecontperu', 'asecontperu.com', '2026-03-25', '2027-02-25', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@asecontperu.com', NULL, '927990328', '2026-03-25 22:23:33', '2026-04-01 15:43:51'),
(231, 1, 'Cliente belentravelagencyperu', 'belentravelagencyperu.com', '2025-07-07', '2026-07-07', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, 'belentravelagency@gmail.com', '974460119', '2026-03-25 22:23:33', '2026-03-31 23:16:38'),
(232, 1, 'Cliente bimperumanagement', 'bimperumanagement.com', '2026-03-04', '2027-03-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'gerencia@bimperumanagement.com', NULL, '920527671', '2026-03-25 22:23:33', '2026-04-01 15:46:50'),
(233, 1, 'Cliente brimunperu', 'brimunperu.com', '2026-01-19', '2027-01-19', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@brimunperu.com', NULL, '949338061', '2026-03-25 22:23:33', '2026-04-01 15:21:29'),
(234, 1, 'Cliente businessgoperu', 'businessgoperu.com', '2026-02-02', '2027-02-02', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@businessgoperu.com', NULL, '989321492', '2026-03-25 22:23:33', '2026-04-01 15:38:47'),
(235, 1, 'Cliente centrodealtosestudiosdepsicologiaperu', 'centrodealtosestudiosdepsicologiaperu.com', '2025-08-30', '2026-08-30', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, '994987177', '2026-03-25 22:23:33', '2026-04-01 14:17:14'),
(236, 1, 'Cliente centroodontologicoespecializadofatama', 'centroodontologicoespecializadofatama.com', '2025-03-28', '2026-03-28', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'citas@centroodontologicoespecializadofatama.com', NULL, '998431556', '2026-03-25 22:23:33', '2026-03-31 22:41:05'),
(237, 1, 'Cliente cesitahospedajeluya', 'cesitahospedajeluya.com', '2025-11-03', '2026-11-03', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'reservas@cesitahospedajeluya.com', NULL, '931722477', '2026-03-25 22:23:33', '2026-04-01 15:03:12'),
(238, 1, 'Cliente chiclayoconcilia', 'chiclayoconcilia.com', '2025-12-16', '2026-12-16', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, 'chiclayoconcilia@gmail.com', '936321458', '2026-03-25 22:23:33', '2026-04-01 15:17:21'),
(239, 1, 'Cliente chongoyapeperu', 'chongoyapeperu.com', '2025-07-15', '2026-07-15', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(240, 1, 'Cliente cipayala', 'cipayala.com', '2025-06-04', '2026-06-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@cipayala.com', NULL, '964464259', '2026-03-25 22:23:33', '2026-03-31 23:08:05'),
(241, 1, 'Cliente clubdetirocusco', 'clubdetirocusco.com', '2025-07-04', '2026-07-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, 'jhoncristianmamanimescco@gmail.com', '942794812', '2026-03-25 22:23:33', '2026-03-31 23:15:18'),
(242, 1, 'Cliente conkret', 'conkret.pe', '2025-04-08', '2026-04-08', 0, 'activo', 0.00, NULL, NULL, 'Reestructuración', NULL, NULL, 'inactivo', 'ventas@conkret.pe', NULL, '972047903', '2026-03-25 22:23:33', '2026-04-01 16:19:55'),
(243, 1, 'Cliente consorciosipan', 'consorciosipan.com', '2025-10-02', '2026-10-02', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'consipperu@gmail.com', NULL, '926477621', '2026-03-25 22:23:33', '2026-04-01 14:52:56'),
(244, 1, 'Cliente consultoriapsicologicalondres', 'consultoriapsicologicalondres.com', '2025-07-17', '2026-07-17', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'psicologialondres2026@hotmail.com', NULL, '955635848', '2026-03-25 22:23:33', '2026-03-31 23:19:51'),
(245, 1, 'Cliente copaingenieros', 'copaingenieros.com', '2025-10-22', '2026-10-22', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@copaingenieros.com', NULL, '958970044', '2026-03-25 22:23:33', '2026-04-01 15:02:28'),
(246, 1, 'Cliente corporacionariesglass', 'corporacionariesglass.com', '2025-08-20', '2026-08-20', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@corporacionariesglass.com', NULL, '998651352', '2026-03-25 22:23:33', '2026-04-01 14:14:54'),
(247, 1, 'Cliente delsolarperutravel', 'delsolarperutravel.com', '2026-02-07', '2027-02-07', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@delsolarperutravel.com', NULL, '943539286', '2026-03-25 22:23:33', '2026-04-01 15:41:32'),
(248, 1, 'Cliente dentalmirandaperu', 'dentalmirandaperu.com', '2025-10-14', '2026-10-14', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@dentalmirandaperu.com', NULL, '994111792', '2026-03-25 22:23:33', '2026-04-01 15:01:31'),
(249, 1, 'Cliente eliasbello', 'eliasbello.com', '2025-04-08', '2026-04-08', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(250, 1, 'Cliente elsorteodelasestrellas', 'elsorteodelasestrellas.com', '2025-09-05', '2026-09-05', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ganaconlasestrellas@gmail.com', NULL, '992777850', '2026-03-25 22:23:33', '2026-04-01 14:24:20'),
(251, 1, 'Cliente estructurascorrea', 'estructurascorrea.com', '2025-08-02', '2026-08-02', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@estructurascorrea.com', NULL, '955449874', '2026-03-25 22:23:33', '2026-04-01 14:06:38'),
(252, 1, 'Cliente fedimacperu', 'fedimacperu.com', '2026-02-26', '2027-02-26', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@fedimacperu.com', NULL, '980741425', '2026-03-25 22:23:33', '2026-04-01 15:48:13'),
(253, 1, 'Cliente ferreteriacarabayllo', 'ferreteriacarabayllo.com', '2026-02-24', '2027-02-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@ferreteriacarabayllo.com', NULL, '966154953', '2026-03-25 22:23:33', '2026-04-01 15:45:13'),
(254, 1, 'Cliente ganaconlasestrellas', 'ganaconlasestrellas.com', '2025-09-19', '2026-09-19', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ganaconlasestrellas@gmail.com', NULL, '992777850', '2026-03-25 22:23:33', '2026-04-01 14:38:06'),
(255, 1, 'Cliente geinsa', 'geinsa.com.pe', '2025-02-26', '2026-02-26', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ingenieriasanitaria@geinsa.com.pe', NULL, '923263326', '2026-03-25 22:23:33', '2026-03-31 22:35:47'),
(256, 1, 'Cliente geojavar', 'geojavar.com', '2025-05-24', '2026-05-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@geojavar.com', NULL, '913828396', '2026-03-25 22:23:33', '2026-03-31 23:06:12'),
(257, 1, 'Cliente girasolescharacato', 'girasolescharacato.com', '2025-06-18', '2026-06-18', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(258, 1, 'Cliente graficorperu', 'graficorperu.com', '2025-11-18', '2026-11-18', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@graficorperu.com', NULL, '904244546', '2026-03-25 22:23:33', '2026-04-01 15:07:27'),
(259, 1, 'Cliente greengoldencusco', 'greengoldencusco.com', '2026-03-13', '2027-03-13', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@greengoldencusco.com', NULL, '984366699', '2026-03-25 22:23:33', '2026-04-01 15:49:44'),
(260, 1, 'Cliente grouparesingenieros', 'grouparesingenieros.com', '2025-09-11', '2026-09-11', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, '998168767', '2026-03-25 22:23:33', '2026-04-01 14:38:16'),
(261, 1, 'Cliente grupoaleha', 'grupoaleha.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@grupoaleha.com', NULL, '985773262', '2026-03-25 22:23:33', '2026-03-31 23:03:34'),
(262, 1, 'Cliente gruposervedcam', 'gruposervedcam.com', '2025-09-09', '2026-09-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@gruposervedcam.com', NULL, '955743075', '2026-03-25 22:23:33', '2026-04-01 14:30:35'),
(263, 1, 'Cliente grupoterraperusac', 'grupoterraperusac.com', '2026-01-19', '2027-01-19', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@grupoterrasac.com', NULL, '993673234', '2026-03-25 22:23:33', '2026-04-01 15:19:41'),
(264, 1, 'Cliente grupovienesyserviciosjj', 'grupovienesyserviciosjj.com', '2025-08-08', '2026-08-08', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'grupovienesyserviciosjj.com', NULL, '947363157', '2026-03-25 22:23:33', '2026-04-01 14:10:32'),
(265, 1, 'Cliente h2ozani', 'h2ozani.com', '2025-08-22', '2026-08-22', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@h2ozani.com', NULL, '955994413', '2026-03-25 22:23:33', '2026-04-01 14:15:37'),
(266, 1, 'Cliente homeinnovats', 'homeinnovats.com', '2025-11-07', '2026-11-07', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@homeinnovats.com', NULL, '960683542', '2026-03-25 22:23:33', '2026-04-01 15:05:31'),
(268, 1, 'Cliente hospedajesecretos', 'hospedajesecretos.com', '2025-03-31', '2026-03-31', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'reservas@hospedajesecretos.com', 'hospedajedecretos519@gmail.com', '956465181', '2026-03-25 22:23:33', '2026-03-31 22:42:13'),
(269, 1, 'Cliente hostalimh', 'hostalimh.com', '2025-04-22', '2026-04-22', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'reservas@hostalimh.com', NULL, '924370669', '2026-03-25 22:23:33', '2026-04-02 20:41:15'),
(270, 1, 'Cliente hotelrhousecuscoperu', 'hotelrhousecuscoperu.com', '2025-06-16', '2026-06-16', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@hotelrhousecusco.com', 'recoletahouse@gmail.com', '984000176', '2026-03-25 22:23:33', '2026-03-31 23:10:07'),
(271, 1, 'Cliente imepersac', 'imepersac.com', '2026-01-29', '2027-01-29', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@imepersac.com', NULL, '903442110', '2026-03-25 22:23:33', '2026-04-01 15:54:52'),
(272, 1, 'Cliente immsacperu', 'immsacperu.com', '2025-08-07', '2026-08-07', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'gerencia@immsacperu.com', NULL, '996861504', '2026-03-25 22:23:33', '2026-04-01 14:09:07'),
(273, 1, 'Cliente infarlab', 'infarlab.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'gerencia@infarlab.com', 'ventasinfarlab@gmail.com', '924395732', '2026-03-25 22:23:33', '2026-03-31 22:55:43'),
(274, 1, 'Cliente insideceramicos', 'insideceramicos.com', '2025-09-23', '2026-09-23', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@insideceramicos', NULL, '945401515', '2026-03-25 22:23:33', '2026-04-01 14:47:44'),
(275, 1, 'Cliente inversionesdissart', 'inversionesdissart.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@inversionesdissart.com', NULL, '966 154 953', '2026-03-25 22:23:33', '2026-03-31 22:49:54'),
(276, 1, 'Cliente inversionesgeneralesgp', 'inversionesgeneralesgp.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@inversionesgeneralesgp.com', NULL, '972671891', '2026-03-25 22:23:33', '2026-03-31 23:01:33'),
(277, 1, 'Cliente inversionestycheas', 'inversionestycheas.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@inversionestycheas.com', NULL, '984891422', '2026-03-25 22:23:33', '2026-03-31 22:57:35'),
(278, 1, 'Cliente inversionesynegocioslunabj', 'inversionesynegocioslunabj.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@inversionesynegocioslunabj.com', NULL, '931067776', '2026-03-25 22:23:33', '2026-04-04 22:27:52'),
(279, 1, 'Cliente japacheingenieros', 'japacheingenieros.com', '2025-08-15', '2026-08-15', 0, 'activo', 0.00, NULL, NULL, 'No tiene web', NULL, NULL, 'inactivo', 'contacto@japacheingenieros.com', 'japache_ing@yahoo.com', '994127733', '2026-03-25 22:23:33', '2026-04-01 14:13:42'),
(280, 1, 'Cliente jyssolucionestotales', 'jyssolucionestotales.com', '2025-09-08', '2026-09-08', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@jyssolucionestotales.com', NULL, '966360584', '2026-03-25 22:23:33', '2026-04-01 14:26:39'),
(281, 1, 'Cliente kamachekvoyages', 'kamachekvoyages.com', '2025-04-24', '2026-04-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(282, 1, 'Cliente kydcorporacion', 'kydcorporacion.com', '2025-09-05', '2026-09-05', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@kydcorporacion.com', NULL, '935995965', '2026-03-25 22:23:33', '2026-04-01 14:18:15'),
(283, 1, 'Cliente lostcitytravels', 'lostcitytravels.com', '2025-11-18', '2026-11-18', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@lostcitytravels.com\r\ncontactos@lostcitytravels.com', NULL, '924772202', '2026-03-25 22:23:33', '2026-04-01 15:08:23'),
(284, 1, 'Cliente lsimportperu', 'lsimportperu.com', '2025-08-13', '2026-08-13', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@lsimportperu.com', 'grouplsimport@gmail.com', '982358447', '2026-03-25 22:23:33', '2026-04-01 14:11:44'),
(285, 1, 'Cliente mastertoolsvm', 'mastertoolsvm.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@mastertoolsvm.com', NULL, '985901972', '2026-03-25 22:23:33', '2026-03-31 22:51:44'),
(286, 1, 'Cliente mitegui', 'mitegui.com', '2025-06-18', '2026-06-18', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@mitegui.com', NULL, '992846267', '2026-03-25 22:23:33', '2026-03-31 23:13:57'),
(287, 1, 'Cliente montelcon', 'montelcon.com', '2025-11-26', '2026-11-26', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@montelcon.com', NULL, '959271818', '2026-03-25 22:23:33', '2026-04-01 15:15:12'),
(288, 1, 'Cliente multipropositolosandes', 'multipropositolosandes.com', '2025-10-14', '2026-10-14', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@multipropositolosandes.com', NULL, '9941555527', '2026-03-25 22:23:33', '2026-04-01 14:58:50'),
(289, 1, 'Cliente nicmaperu', 'nicmaperu.com', '2025-08-02', '2026-08-02', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@nicmaperu.com', NULL, '985519071', '2026-03-25 22:23:33', '2026-04-01 14:08:02'),
(290, 1, 'Cliente odontocentrotacna', 'odontocentrotacna.com', '2025-03-22', '2026-03-22', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@odontocentrotacna.com', 'odontocentromarleny@gmail.com', '952922008', '2026-03-25 22:23:33', '2026-03-31 22:37:59'),
(291, 1, 'Cliente ollantaytamboexplorer', 'ollantaytamboexplorer.com', '2025-10-10', '2026-10-10', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'Ollantaytamboexplorer@gmail.com', NULL, '929702973', '2026-03-25 22:23:33', '2026-04-01 14:57:12'),
(292, 1, 'Cliente pcevolutech', 'pcevolutech.com', '2025-05-03', '2026-05-03', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'pc@pcevolutech.com', NULL, '902947642', '2026-03-25 22:23:33', '2026-03-31 22:34:32'),
(293, 1, 'Cliente perumegaideas', 'perumegaideas.com', '2025-03-27', '2027-03-27', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@megaideasperu.com', 'megaideas.p@gmail.com', '935005354', '2026-03-25 22:23:33', '2026-04-02 20:52:03'),
(294, 1, 'Cliente peruviancaminos', 'peruviancaminos.com', '2025-07-21', '2026-07-21', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@peruviancaminos.com', 'peruviancaminos@gmail.com', '943307422', '2026-03-25 22:23:33', '2026-03-31 23:29:57'),
(295, 1, 'Cliente proindustriamym', 'proindustriamym.com', '2025-05-20', '2026-05-20', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventasproindustria@gmail.com', 'proindustria.mym@gmail.com', '959354215', '2026-03-25 22:23:33', '2026-03-31 23:05:23'),
(296, 1, 'Cliente prondisperu', 'prondisperu.com', '2025-06-16', '2026-06-16', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, 'prondis.contratistas@gmail.com', '913879561', '2026-03-25 22:23:33', '2026-03-31 23:11:28'),
(297, 1, 'Cliente rapigrafsac', 'rapigrafsac.com', '2025-03-24', '2027-03-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'rapigrafsac@gmail.com', 'rapigrafsac@gmail.com', '964 770 720', '2026-03-25 22:23:33', '2026-04-02 20:52:26'),
(298, 1, 'Cliente roveltinmobiliaria', 'roveltinmobiliaria.com', '2025-03-17', '2026-03-17', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@roveltinmobiliaria.com', NULL, NULL, '2026-03-25 22:23:33', '2026-03-31 22:36:51'),
(299, 1, 'Cliente seincont', 'seincont.com', '2025-11-18', '2026-11-18', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'asesoresempresariales@seincont.com', NULL, '933606301', '2026-03-25 22:23:33', '2026-04-01 15:06:00'),
(300, 1, 'Cliente seinconteduca', 'seinconteduca.com', '2025-09-09', '2026-09-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'asesoresempresariales@seincont.com', NULL, '933606301', '2026-03-25 22:23:33', '2026-04-01 14:33:27'),
(301, 1, 'Cliente serviciosgeneralesconcifast', 'serviciosgeneralesconcifast.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@serviciosgeneralesconcifast.com', NULL, '988894277', '2026-03-25 22:23:33', '2026-04-04 22:32:50'),
(302, 1, 'Cliente serviciosgeneraleshhyze', 'serviciosgeneraleshhyze.com', '2025-03-31', '2026-03-31', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@serviciosgeneraleshhyze.com', NULL, '920883869', '2026-03-25 22:23:33', '2026-03-31 22:43:23'),
(303, 1, 'Cliente solucioneseinversionesblal', 'solucioneseinversionesblal.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@solucioneseinversionesblal.com', NULL, '906736366', '2026-03-25 22:23:33', '2026-04-04 21:23:46'),
(304, 1, 'Cliente solucioneseinversionesmaximun', 'solucioneseinversionesmaximun.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@solucioneseinversionesmaximun.com', NULL, '985901548', '2026-03-25 22:23:33', '2026-04-04 22:37:01'),
(306, 1, 'Cliente surorienteingenieriaperu', 'surorienteingenieriaperu.com', '2026-02-20', '2027-02-20', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(307, 1, 'Cliente taboadac', 'taboadac.com', '2026-01-23', '2027-01-23', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'PROYECTOS@TABOADAC.COM', NULL, '962218551', '2026-03-25 22:23:33', '2026-04-01 15:53:11'),
(308, 1, 'Cliente tecnoagromheridaperu', 'tecnoagromheridaperu.com', '2025-10-02', '2026-10-02', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@tecnoagromheridaperu.com', NULL, '948357064', '2026-03-25 22:23:33', '2026-04-01 14:54:09'),
(309, 1, 'Cliente textilesjhonandre', 'textilesjhonandre.com', '2025-10-06', '2026-10-06', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'ventas@textilesjhonandre.com', NULL, '958222774', '2026-03-25 22:23:33', '2026-04-01 14:55:53'),
(310, 1, 'Cliente tindelmartin', 'tindelmartin.com', '2025-04-06', '2026-04-06', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(311, 1, 'Cliente toursenperu', 'toursenperu.com', '2025-07-15', '2026-07-15', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, 'ecoyaneshatours@gmail.com', '900651696', '2026-03-25 22:23:33', '2026-03-31 23:18:31'),
(312, 1, 'Cliente uroskaypachalodge', 'uroskaypachalodge.com', '2025-04-04', '2027-04-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'reservas@uroskaypachalodge.com', 'kaypachalodgetravel@gmail.com', '957 370 427', '2026-03-25 22:23:33', '2026-04-02 20:33:55'),
(313, 1, 'Cliente varietylandinversiones', 'varietylandinversiones.com', '2025-05-09', '2026-05-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'informes@varietylandinversiones.com', NULL, '985228158', '2026-03-25 22:23:33', '2026-03-31 22:54:50'),
(314, 1, 'Cliente vasired', 'vasired.com', '2025-09-21', '2026-09-21', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'vasiredperu@gmail.com', NULL, '936621199', '2026-03-25 22:23:33', '2026-04-01 14:46:18'),
(315, 1, 'Cliente viacomunicativa', 'viacomunicativa.com', '2026-02-23', '2027-02-23', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(316, 1, 'Cliente vitorinocasas', 'vitorinocasas.com', '2025-04-04', '2026-04-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', NULL, NULL, NULL, '2026-03-25 22:23:33', '2026-03-25 22:23:33'),
(317, 1, 'Cliente waykichaexplorecuscoperu', 'waykichaexplorecuscoperu.com', '2025-07-24', '2026-07-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'info@waykichaexplorecuscoperu.com', NULL, '940939429', '2026-03-25 22:23:33', '2026-04-01 14:04:46'),
(318, 1, 'Cliente zapatosygarabatos', 'zapatosygarabatos.com', '2025-09-25', '2026-09-25', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'inactivo', 'contacto@zapatosygarabatos.com', NULL, '+123 45678900', '2026-03-25 22:23:33', '2026-04-01 14:51:42'),
(319, 1, 'Lucía Campoverde', '321agenciadepublicidad.com', '2025-02-17', '2027-02-17', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@321agenciadepublicidad.com', NULL, '949099241', '2026-04-01 21:12:01', '2026-04-01 21:12:01'),
(320, 1, '3rtours', '3rtours.com', '2026-03-24', '2027-03-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'info@3rtours.com', NULL, '994396353', '2026-04-01 21:17:03', '2026-04-01 21:17:03'),
(322, 1, 'alubiashospedaje', 'alubiashospedaje.com', '2025-02-28', '2027-02-28', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@alubiashospedaje.com', NULL, '956687878', '2026-04-01 21:24:22', '2026-04-01 21:27:24'),
(323, 1, 'clinicadentalamazonas', 'clinicadentalamazonas.com', '2023-05-13', '2026-05-13', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', NULL, 'cdamazonas08@gmail.com', '943634030', '2026-04-01 21:31:47', '2026-04-01 21:31:47'),
(324, 1, 'Carlos Augusto Merma Fuentes', 'cmsanmartindeporres.com', '2025-01-21', '2027-01-21', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@mundodesonrisaspiura.com', NULL, '931141056', '2026-04-01 21:34:40', '2026-04-01 21:34:40'),
(325, 1, 'dashlimcorp', 'dashlimcorp.com', '2025-02-07', '2027-02-07', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@dashlimcorp.com', 'dashlim.corp@gmail.com', '936282922', '2026-04-01 22:02:21', '2026-04-01 22:02:21'),
(326, 1, 'consultoriosdentistperu', 'consultoriosdentistperu.com', '2025-03-11', '2027-03-11', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'citas@consultoriosdentistperu.com', NULL, '956302681', '2026-04-01 22:04:36', '2026-04-01 22:04:36'),
(327, 1, 'corporacionalmuga', 'corporacionalmuga.com', '2025-04-12', '2026-04-12', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'informes@corporacionalmuga.com', NULL, '994400871', '2026-04-01 22:09:11', '2026-04-01 22:09:11'),
(328, 1, 'Hernan Echevarria', 'electrobriza.com', '2025-02-12', '2027-02-12', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@electrobriza.com', 'electrobriza1234 @gmail.com', '937510984', '2026-04-01 22:18:32', '2026-04-01 22:18:32'),
(329, 1, 'estudiojuridicoolazabal', 'estudiojuridicoolazabal.com', '2025-01-09', '2027-01-09', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'consultas@estudiojuridicoolazabal.com', NULL, '904642708', '2026-04-01 22:26:14', '2026-04-02 17:47:03'),
(330, 1, 'Fernando de la Cruz', 'geomacperu.com', '2025-02-19', '2027-02-19', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'administracion@geomacperu.com', 'ingenieriageomac@gmail.com', '989946057', '2026-04-01 22:31:43', '2026-04-01 22:31:43'),
(331, 1, 'Noemi', 'grupoastrasac.com', '2025-04-11', '2026-04-11', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'ventas@astrasac.com', NULL, '942875256', '2026-04-01 22:34:25', '2026-04-02 21:11:20'),
(332, 1, 'Hilda Noemi Marín Carlos', 'www.hospedajeeloriente.com', '2025-02-26', '2026-02-25', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@hospedajeeloriente.com', NULL, '990842265', '2026-04-01 22:37:29', '2026-04-03 00:34:45'),
(333, 1, 'hotelcrisolmarpradera', 'hotelcrisolmarpradera.com', '2025-02-26', '2027-02-26', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@hotelcrisolmarpradera.com', NULL, '937616657', '2026-04-01 22:40:59', '2026-04-01 22:40:59'),
(334, 1, 'Gilberto Ruben Reyes Moros', 'hoteldgloria.com', '2025-03-15', '2027-03-15', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@hoteldgloria.com', 'hoteldgloria@gmail.com', '932625254', '2026-04-01 22:43:03', '2026-04-01 22:43:03'),
(336, 1, 'ingeomaticaperu', 'ingeomaticaperu.com', '2026-01-20', '2027-01-20', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'ingeomatica.lidar@gmail.com', 'ingeomatica1@gmail.com', '976388685', '2026-04-01 22:49:43', '2026-04-01 22:49:43'),
(337, 1, 'Carlos Espinoza', 'ingesureirl.com', '2025-02-11', '2027-02-11', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'cespinozam@ingesur.pe', NULL, '943578904', '2026-04-01 22:51:58', '2026-04-01 22:51:58'),
(338, 1, 'Cornelio Laban', 'labanperu.com', '2025-03-06', '2027-03-06', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'cornelio16@hotmail.com', NULL, '942919408', '2026-04-01 22:53:57', '2026-04-01 22:53:57'),
(339, 1, 'Paiton Gomez', 'lastorreshotelboutique.com', '2025-02-24', '2027-02-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@lastorreshotelboutique.com', 'hotellastorres.moq@gmail.com', '953927722', '2026-04-01 22:55:17', '2026-04-01 22:57:21'),
(340, 1, 'Julio Cesar Adrianzen Velasquez', 'leohotelsanignaciocajamarca.com', '2025-03-04', '2027-03-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@leohotelsanignaciocajamarca.com', 'jcav-2011@hotmail.com', '976000120', '2026-04-01 23:00:01', '2026-04-01 23:00:01'),
(341, 1, 'mundodesonrisaspiura', 'mundodesonrisaspiura.com', '2025-01-20', '2027-01-20', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@mundodesonrisaspiura.com', NULL, '942664481', '2026-04-01 23:02:11', '2026-04-01 23:02:11'),
(342, 1, 'muroarquitecto', 'muroarquitecto.com', '2023-12-28', '2026-12-28', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@muroarquitecto.com', 'muroarquitecto.h@gmail.com', '947380503', '2026-04-01 23:04:33', '2026-04-01 23:04:33'),
(344, 1, 'ormaingenieria', 'ormaingenieria.com', '2025-02-04', '2027-02-04', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'administracion@ormaingenieria.com', NULL, '961724746', '2026-04-01 23:11:17', '2026-04-01 23:11:17'),
(345, 1, 'ortizgroupconstructora', 'ortizgroupconstructora.com', '2025-03-11', '2027-03-11', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'ortizgroupconstructora@gmail.com', NULL, '999506454', '2026-04-01 23:12:59', '2026-04-01 23:12:59'),
(346, 1, 'posadasrealdesaguadero', 'posadasrealdesaguadero.com', '2026-01-24', '2027-01-24', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'contacto@posadasrealdesaguadero.com', 'peruintitrail@gmail.com', '929422995', '2026-04-01 23:17:29', '2026-04-01 23:17:29'),
(348, 1, 'Reynaldo Lau', 'viajeslagowinaimarka.com', '2025-01-08', '2027-01-08', 0, 'activo', 0.00, NULL, NULL, NULL, NULL, NULL, 'activo', 'reservas@hotelsummita.com', 'viajeslagowinaymarka@gmail.com', '951341935', '2026-04-01 23:28:51', '2026-04-01 23:28:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `flyer_templates`
--

CREATE TABLE `flyer_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `caption` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `flyer_templates`
--

INSERT INTO `flyer_templates` (`id`, `user_id`, `title`, `caption`, `filename`, `path`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(15, 1, 'LIBRO DE RECLAMACIONES', 'El Libro de Reclamaciones virtual es obligatorio en Perú por Indecopi para todo comercio electrónico. Transmite transparencia, genera confianza en tus clientes y te protege legalmente. Integrarlo en tu web demuestra profesionalismo y compromiso real. INSTÁLALO AHORA - ViaComunicativa - CONTACTO: 936613758', '1771890229_LIBRO DE RECLAMACIONES.jpg', 'flyers/1771890229_LIBRO DE RECLAMACIONES.jpg', 1, 1, '2026-02-24 04:43:49', '2026-02-24 04:43:49'),
(16, 1, 'PRECIOS', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. CONTACTO: 998316079 www.viacomunicativa.com', '1771890331_WhatsApp Image 2026-02-23 at 6.45.07 PM.jpeg', 'flyers/1771890331_WhatsApp Image 2026-02-23 at 6.45.07 PM.jpeg', 1, 2, '2026-02-24 04:45:31', '2026-02-24 04:45:31'),
(17, 1, 'PUBLICIDAD', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. CONTACTO: 998316079 www.viacomunicativa.com', '1771890423_PAGINMA WEB RESPONSIVE.png', 'flyers/1771890423_PAGINMA WEB RESPONSIVE.png', 1, 3, '2026-02-24 04:47:03', '2026-02-24 04:47:03'),
(18, 1, 'PUBLICIDAD VIAJES', 'Tus clientes necesitan encontrarte de manera digital efectiva. Si no estás presente con una imagen profesional y estratégica, estás perdiendo oportunidades.\r\n\r\nUna PÁGINA WEB bien diseñada no solo informa sobre tus servicios: convierte visitantes en CLIENTES, atrae más personas interesadas y reduce los gastos en publicidad tradicional al trabajar para ti 24/7.\r\n\r\nAdemás, si tienes comercio electrónico, el Libro de Reclamaciones Virtual es obligatorio en Perú según Indecopi. Implementarlo en tu web transmite transparencia, genera confianza y te protege legalmente. Integrarlo demuestra profesionalismo y un compromiso real con tus clientes.\r\n\r\nEn Via Comunicativa REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web, e INSTALAMOS tu Libro de Reclamaciones Virtual para que cumplas la normativa y potencies tu presencia digital.\r\n\r\n📞 CONTACTO: 936 613 758\r\n🌐 www.viacomunicativa.com', '1771890454_5.png', 'flyers/1771890454_5.png', 1, 4, '2026-02-24 04:47:34', '2026-02-24 04:47:34'),
(19, 1, 'HOTELES', 'Tus clientes necesitan encontrarte de manera digital efectiva. Si no estás presente con una imagen profesional y estratégica, estás perdiendo oportunidades.\r\n\r\nUna PÁGINA WEB bien diseñada no solo informa sobre tus servicios: convierte visitantes en CLIENTES, atrae más personas interesadas y reduce los gastos en publicidad tradicional al trabajar para ti 24/7.\r\n\r\nAdemás, si tienes comercio electrónico, el Libro de Reclamaciones Virtual es obligatorio en Perú según Indecopi. Implementarlo en tu web transmite transparencia, genera confianza y te protege legalmente. Integrarlo demuestra profesionalismo y un compromiso real con tus clientes.\r\n\r\nEn Via Comunicativa REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web, e INSTALAMOS tu Libro de Reclamaciones Virtual para que cumplas la normativa y potencies tu presencia digital.\r\n\r\n📞 CONTACTO: 936 613 758\r\n🌐 www.viacomunicativa.com', '1771890522_2.png', 'flyers/1771890522_2.png', 1, 5, '2026-02-24 04:48:42', '2026-02-24 04:48:42'),
(20, 1, 'BROCHURE', 'Un brochure digital e interactivo es la herramienta perfecta para destacar hoy. Diseñamos presentaciones modernas, enviables por WhatsApp o correo, que capturan la atención de tus clientes, comunican tu valor profesional y multiplican tus cierres comerciales.', '1771890544_brochure.png', 'flyers/1771890544_brochure.png', 1, 6, '2026-02-24 04:49:04', '2026-02-24 04:49:04'),
(21, 1, 'INGENIEROS', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890578_4.png', 'flyers/1771890578_4.png', 1, 7, '2026-02-24 04:49:38', '2026-02-24 04:49:38'),
(22, 1, 'ARQUITECTO', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890630_3.png', 'flyers/1771890630_3.png', 1, 8, '2026-02-24 04:50:30', '2026-02-24 04:50:30'),
(23, 1, 'ABOGADOS', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890657_6.png', 'flyers/1771890657_6.png', 1, 9, '2026-02-24 04:50:57', '2026-02-24 04:50:57'),
(24, 1, 'REESTRUCTURACIÓN', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890672_REESTRUCTURACIÓN WEB.png', 'flyers/1771890672_REESTRUCTURACIÓN WEB.png', 1, 10, '2026-02-24 04:51:12', '2026-02-24 04:51:12'),
(25, 1, 'PLUGINS', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890858_POSICIONAMIENTO.png', 'flyers/1771890858_POSICIONAMIENTO.png', 1, 11, '2026-02-24 04:54:18', '2026-02-24 04:54:18'),
(26, 1, 'SISTEMAS', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771890886_SISTEMAS DMASSJ.png', 'flyers/1771890886_SISTEMAS DMASSJ.png', 1, 12, '2026-02-24 04:54:46', '2026-02-24 04:54:46'),
(27, 1, 'PÁGINA WEB', 'Tus clientes necesitan encontrarte de manera digital efectiva y una PÁGINA WEB PUEDE AYUDARTE a convertir personas informadas de tus servicios en CLIENTES. Por ejemplo, una página web bien diseñada puede atraer más clientes y reducir los gastos de publicidad tradicional. REESTRUCTURAMOS, REDISEÑAMOS Y ACTUALIZAMOS tu web. CONTACTO: 998316079 www.viacomunicativa.com', '1771891281_PAGINMA WEB RESPONSIVE.png', 'flyers/1771891281_PAGINMA WEB RESPONSIVE.png', 1, 13, '2026-02-24 05:01:22', '2026-02-24 05:01:22'),
(28, 1, 'bbva', NULL, '1775176349_WhatsApp Image 2026-03-31 at 10.26.49 AM (1).jpeg', 'flyers/1775176349_WhatsApp Image 2026-03-31 at 10.26.49 AM (1).jpeg', 1, 14, '2026-04-03 00:32:29', '2026-04-03 00:32:29'),
(29, 1, 'BCP', NULL, '1775176364_WhatsApp Image 2026-03-31 at 10.26.49 AM (2).jpeg', 'flyers/1775176364_WhatsApp Image 2026-03-31 at 10.26.49 AM (2).jpeg', 1, 15, '2026-04-03 00:32:44', '2026-04-03 00:32:44');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `messages`
--

CREATE TABLE `messages` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('email','whatsapp','sms','notification') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'email',
  `priority` enum('low','normal','high','urgent') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` enum('draft','sent','delivered','failed','pending') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `recipients` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `recipient_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `is_hidden` tinyint(1) NOT NULL DEFAULT '0',
  `hidden_at` timestamp NULL DEFAULT NULL,
  `message_number` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `messages`
--

INSERT INTO `messages` (`id`, `user_id`, `subject`, `content`, `type`, `priority`, `status`, `recipients`, `recipient_type`, `scheduled_at`, `sent_at`, `metadata`, `is_hidden`, `hidden_at`, `message_number`, `created_at`, `updated_at`) VALUES
(1, 1, 'WhatsApp: COMPROBANTE DE PAGO', 'Buenas Tardes, estamos a la espera del comprobante de pago. Quedamos Atentos.', 'whatsapp', 'normal', 'sent', '[\"+51998316079\"]', 'custom', NULL, '2026-02-06 01:57:58', '{\"whatsapp_number\":\"998316079\",\"predefined_message_id\":\"11\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 1, '2026-02-06 01:57:58', '2026-02-06 01:57:58'),
(2, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51941593936\"]', 'custom', NULL, '2026-02-06 02:23:34', '{\"whatsapp_number\":\"941593936\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 2, '2026-02-06 02:23:34', '2026-02-06 02:23:34'),
(3, 1, 'WhatsApp: LLAMADA', 'Buenas Tardes, en un momento un asesor se pondrá en contacto con usted, atento a la llamada.', 'whatsapp', 'normal', 'sent', '[\"+51921275562\"]', 'custom', NULL, '2026-02-06 03:19:53', '{\"whatsapp_number\":\"921275562\",\"predefined_message_id\":\"9\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 3, '2026-02-06 03:19:53', '2026-02-06 03:19:53'),
(4, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51989595158\"]', 'custom', NULL, '2026-02-06 03:23:59', '{\"whatsapp_number\":\"989595158\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 4, '2026-02-06 03:23:59', '2026-02-06 03:23:59'),
(5, 1, 'WhatsApp: ACTUALIZACIONES', 'Somos Via Comunicativa, agencia de marketing y publicidad.\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio] sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción busca potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nQuedamos atentos a sus indicaciones.\n\nSaludos,\nVia Comunicativa\nviacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51913828396\"]', 'custom', NULL, '2026-02-06 03:55:49', '{\"whatsapp_number\":\"913828396\",\"predefined_message_id\":\"6\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 5, '2026-02-06 03:55:49', '2026-02-06 03:55:49'),
(6, 1, 'WhatsApp: ACTUALIZACIONES', 'Somos Via Comunicativa, agencia de marketing y publicidad.\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio] sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción busca potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nQuedamos atentos a sus indicaciones.\n\nSaludos,\nVia Comunicativa\nviacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51932625254\"]', 'custom', NULL, '2026-02-06 04:04:08', '{\"whatsapp_number\":\"932625254\",\"predefined_message_id\":\"6\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 6, '2026-02-06 04:04:08', '2026-02-06 04:04:08'),
(7, 1, 'WhatsApp: ACTUALIZACIONES', 'Somos Via Comunicativa, agencia de marketing y publicidad.\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio] sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción busca potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nQuedamos atentos a sus indicaciones.\n\nSaludos,\nVia Comunicativa\nviacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51954861051\"]', 'custom', NULL, '2026-02-06 04:06:48', '{\"whatsapp_number\":\"954861051\",\"predefined_message_id\":\"6\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 7, '2026-02-06 04:06:48', '2026-02-06 04:06:48'),
(8, 1, 'WhatsApp: ACTUALIZACIONES', 'Somos Via Comunicativa, agencia de marketing y publicidad.\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio] sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción busca potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nQuedamos atentos a sus indicaciones.\n\nSaludos,\nVia Comunicativa\nviacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51926804527\"]', 'custom', NULL, '2026-02-07 01:23:09', '{\"whatsapp_number\":\"926804527\",\"predefined_message_id\":\"6\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 8, '2026-02-07 01:23:09', '2026-02-07 01:23:09'),
(9, 1, 'WhatsApp: RESPUESTA DE COTIZACIÓNÓN', 'Buenas Tardes quedamos pendiente la respuesta referente a la revisión de la cotización para el desarrollo de su servicio. Quedamos Atento', 'whatsapp', 'normal', 'sent', '[\"+51903510375\"]', 'custom', NULL, '2026-02-07 02:33:03', '{\"whatsapp_number\":\"903510375\",\"predefined_message_id\":\"14\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 9, '2026-02-07 02:33:03', '2026-02-07 02:33:03'),
(10, 1, 'WhatsApp: ACTUALIZACIONES', 'Somos Via Comunicativa, agencia de marketing y publicidad.\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio] sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción busca potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nQuedamos atentos a sus indicaciones.\n\nSaludos,\nVia Comunicativa\nviacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51969095165\"]', 'custom', NULL, '2026-02-07 04:29:58', '{\"whatsapp_number\":\"969095165\",\"predefined_message_id\":\"6\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 10, '2026-02-07 04:29:58', '2026-02-07 04:29:58'),
(11, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51953576234\"]', 'custom', NULL, '2026-02-07 04:56:50', '{\"whatsapp_number\":\"953576234\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 11, '2026-02-07 04:56:50', '2026-02-07 04:56:50'),
(12, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51940216039\"]', 'custom', NULL, '2026-02-07 04:58:30', '{\"whatsapp_number\":\"940216039\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 12, '2026-02-07 04:58:30', '2026-02-07 04:58:30'),
(13, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51912383235\"]', 'custom', NULL, '2026-02-07 19:19:44', '{\"whatsapp_number\":\"912383235\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 13, '2026-02-07 19:19:44', '2026-02-07 19:19:44'),
(14, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51977885290\"]', 'custom', NULL, '2026-02-08 01:39:25', '{\"whatsapp_number\":\"977885290\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 14, '2026-02-08 01:39:25', '2026-02-08 01:39:25'),
(15, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51926753242\"]', 'custom', NULL, '2026-02-09 20:04:34', '{\"whatsapp_number\":\"926753242\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 15, '2026-02-09 20:04:34', '2026-02-09 20:04:34'),
(16, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51945505085\"]', 'custom', NULL, '2026-02-09 21:41:53', '{\"whatsapp_number\":\"945505085\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 16, '2026-02-09 21:41:53', '2026-02-09 21:41:53'),
(17, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51990848596\"]', 'custom', NULL, '2026-02-10 20:36:08', '{\"whatsapp_number\":\"990848596\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 17, '2026-02-10 20:36:08', '2026-02-10 20:36:08'),
(20, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51954512120\"]', 'custom', NULL, '2026-02-12 19:27:18', '{\"whatsapp_number\":\"954512120\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 20, '2026-02-12 19:27:18', '2026-02-12 19:27:18'),
(21, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51925522356\"]', 'custom', NULL, '2026-02-13 03:37:52', '{\"whatsapp_number\":\"925522356\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 21, '2026-02-13 03:37:52', '2026-02-13 03:37:52'),
(22, 1, 'WhatsApp: RESPUESTA DE COTIZACIÓNÓN', 'Buenas Tardes quedamos pendiente la respuesta referente a la revisión de la cotización para el desarrollo de su servicio. Quedamos Atento', 'whatsapp', 'normal', 'sent', '[\"+51943808180\"]', 'custom', NULL, '2026-02-13 20:53:05', '{\"whatsapp_number\":\"943808180\",\"predefined_message_id\":\"14\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 22, '2026-02-13 20:53:05', '2026-02-13 20:53:05'),
(23, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51922333100\"]', 'custom', NULL, '2026-02-13 22:07:44', '{\"whatsapp_number\":\"922333100\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 23, '2026-02-13 22:07:44', '2026-02-13 22:07:44'),
(24, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51990233458\"]', 'custom', NULL, '2026-02-14 18:37:48', '{\"whatsapp_number\":\"990233458\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 24, '2026-02-14 18:37:48', '2026-02-14 18:37:48'),
(25, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51959019461\"]', 'custom', NULL, '2026-02-14 18:40:26', '{\"whatsapp_number\":\"959019461\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 25, '2026-02-14 18:40:26', '2026-02-14 18:40:26'),
(26, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51948329451\"]', 'custom', NULL, '2026-02-14 19:19:01', '{\"whatsapp_number\":\"948329451\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 26, '2026-02-14 19:19:01', '2026-02-14 19:19:01'),
(27, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51976476728\"]', 'custom', NULL, '2026-02-16 19:52:32', '{\"whatsapp_number\":\"976476728\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 27, '2026-02-16 19:52:32', '2026-02-16 19:52:32'),
(28, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51927296913\"]', 'custom', NULL, '2026-02-16 21:31:22', '{\"whatsapp_number\":\"927296913\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 28, '2026-02-16 21:31:22', '2026-02-16 21:31:22'),
(29, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51962911994\"]', 'custom', NULL, '2026-02-18 01:00:14', '{\"whatsapp_number\":\"962911994\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 29, '2026-02-18 01:00:14', '2026-02-18 01:00:14'),
(30, 1, 'WhatsApp: FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'normal', 'sent', '[\"+51930329855\"]', 'custom', NULL, '2026-02-18 20:55:22', '{\"whatsapp_number\":\"930329855\",\"predefined_message_id\":\"10\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 30, '2026-02-18 20:55:22', '2026-02-18 20:55:22'),
(31, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51982358447\"]', 'custom', NULL, '2026-02-22 01:07:08', '{\"whatsapp_number\":\"982358447\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 31, '2026-02-22 01:07:08', '2026-02-22 01:07:08'),
(32, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51947363157\"]', 'custom', NULL, '2026-02-22 01:07:43', '{\"whatsapp_number\":\"947363157\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 32, '2026-02-22 01:07:43', '2026-02-22 01:07:43'),
(33, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51955449874\"]', 'custom', NULL, '2026-02-22 01:08:14', '{\"whatsapp_number\":\"955449874\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 33, '2026-02-22 01:08:14', '2026-02-22 01:08:14'),
(34, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51936621199\"]', 'custom', NULL, '2026-02-22 01:24:59', '{\"whatsapp_number\":\"936621199\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 34, '2026-02-22 01:24:59', '2026-02-22 01:24:59'),
(35, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51955743075\"]', 'custom', NULL, '2026-02-22 01:25:30', '{\"whatsapp_number\":\"955743075\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 35, '2026-02-22 01:25:30', '2026-02-22 01:25:30'),
(36, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51966360584\"]', 'custom', NULL, '2026-02-22 01:25:55', '{\"whatsapp_number\":\"966360584\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 36, '2026-02-22 01:25:55', '2026-02-22 01:25:55'),
(37, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51935995965\"]', 'custom', NULL, '2026-02-22 01:26:28', '{\"whatsapp_number\":\"935995965\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 37, '2026-02-22 01:26:28', '2026-02-22 01:26:28'),
(38, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51936011362\"]', 'custom', NULL, '2026-02-22 01:26:54', '{\"whatsapp_number\":\"936011362\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 38, '2026-02-22 01:26:54', '2026-02-22 01:26:54'),
(39, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51947380503\"]', 'custom', NULL, '2026-02-22 01:28:52', '{\"whatsapp_number\":\"947380503\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 39, '2026-02-22 01:28:52', '2026-02-22 01:28:52'),
(40, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51947380503\"]', 'custom', NULL, '2026-02-22 01:29:34', '{\"whatsapp_number\":\"947380503\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 40, '2026-02-22 01:29:34', '2026-02-22 01:29:34'),
(41, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51927990328\"]', 'custom', NULL, '2026-02-22 01:30:08', '{\"whatsapp_number\":\"927990328\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 41, '2026-02-22 01:30:08', '2026-02-22 01:30:08'),
(42, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51927990328\"]', 'custom', NULL, '2026-02-22 01:31:01', '{\"whatsapp_number\":\"927990328\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 42, '2026-02-22 01:31:01', '2026-02-22 01:31:01'),
(43, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51920527671\"]', 'custom', NULL, '2026-02-22 01:31:46', '{\"whatsapp_number\":\"920527671\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 43, '2026-02-22 01:31:46', '2026-02-22 01:31:46'),
(44, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51977294694\"]', 'custom', NULL, '2026-02-22 01:32:17', '{\"whatsapp_number\":\"977294694\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 44, '2026-02-22 01:32:17', '2026-02-22 01:32:17'),
(45, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51998651352\"]', 'custom', NULL, '2026-02-22 01:32:57', '{\"whatsapp_number\":\"998651352\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 45, '2026-02-22 01:32:57', '2026-02-22 01:32:57'),
(46, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51994111792\"]', 'custom', NULL, '2026-02-22 01:33:31', '{\"whatsapp_number\":\"994111792\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 46, '2026-02-22 01:33:31', '2026-02-22 01:33:31'),
(47, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51992777850\"]', 'custom', NULL, '2026-02-22 01:34:01', '{\"whatsapp_number\":\"992777850\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 47, '2026-02-22 01:34:01', '2026-02-22 01:34:01'),
(48, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51945401515\"]', 'custom', NULL, '2026-02-22 01:34:45', '{\"whatsapp_number\":\"945401515\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 48, '2026-02-22 01:34:45', '2026-02-22 01:34:45'),
(49, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51994155527\"]', 'custom', NULL, '2026-02-22 01:35:19', '{\"whatsapp_number\":\"994155527\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 49, '2026-02-22 01:35:19', '2026-02-22 01:35:19'),
(50, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51929702973\"]', 'custom', NULL, '2026-02-22 01:35:50', '{\"whatsapp_number\":\"929702973\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 50, '2026-02-22 01:35:50', '2026-02-22 01:35:50'),
(51, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51933606031\"]', 'custom', NULL, '2026-02-22 01:36:26', '{\"whatsapp_number\":\"933606031\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 51, '2026-02-22 01:36:26', '2026-02-22 01:36:26'),
(52, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51948357064\"]', 'custom', NULL, '2026-02-22 01:36:58', '{\"whatsapp_number\":\"948357064\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 52, '2026-02-22 01:36:58', '2026-02-22 01:36:58'),
(53, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51920133382\"]', 'custom', NULL, '2026-02-22 01:37:44', '{\"whatsapp_number\":\"920133382\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 53, '2026-02-22 01:37:44', '2026-02-22 01:37:44'),
(54, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51964770720\"]', 'custom', NULL, '2026-02-22 01:40:00', '{\"whatsapp_number\":\"964770720\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 54, '2026-02-22 01:40:00', '2026-02-22 01:40:00'),
(55, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51935005354\"]', 'custom', NULL, '2026-02-22 01:40:28', '{\"whatsapp_number\":\"935005354\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 55, '2026-02-22 01:40:28', '2026-02-22 01:40:28'),
(56, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51937616657\"]', 'custom', NULL, '2026-02-22 01:41:12', '{\"whatsapp_number\":\"937616657\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 56, '2026-02-22 01:41:12', '2026-02-22 01:41:12'),
(57, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51942919408\"]', 'custom', NULL, '2026-02-22 01:41:41', '{\"whatsapp_number\":\"942919408\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 57, '2026-02-22 01:41:41', '2026-02-22 01:41:41'),
(58, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51923263326\"]', 'custom', NULL, '2026-02-22 01:42:22', '{\"whatsapp_number\":\"923263326\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 58, '2026-02-22 01:42:22', '2026-02-22 01:42:22'),
(59, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51994400871\"]', 'custom', NULL, '2026-02-22 01:42:48', '{\"whatsapp_number\":\"994400871\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 59, '2026-02-22 01:42:48', '2026-02-22 01:42:48'),
(60, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51942875258\"]', 'custom', NULL, '2026-02-22 01:43:18', '{\"whatsapp_number\":\"942875258\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 60, '2026-02-22 01:43:18', '2026-02-22 01:43:18'),
(61, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51926487651\"]', 'custom', NULL, '2026-02-22 01:43:47', '{\"whatsapp_number\":\"926487651\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 61, '2026-02-22 01:43:47', '2026-02-22 01:43:47'),
(62, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51920883869\"]', 'custom', NULL, '2026-02-22 01:45:03', '{\"whatsapp_number\":\"920883869\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 62, '2026-02-22 01:45:03', '2026-02-22 01:45:03'),
(63, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51913828396\"]', 'custom', NULL, '2026-02-22 01:45:43', '{\"whatsapp_number\":\"913828396\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 63, '2026-02-22 01:45:43', '2026-02-22 01:45:43'),
(64, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51959354215\"]', 'custom', NULL, '2026-02-22 01:46:24', '{\"whatsapp_number\":\"959354215\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 64, '2026-02-22 01:46:24', '2026-02-22 01:46:24'),
(65, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51963374900\"]', 'custom', NULL, '2026-02-22 01:46:57', '{\"whatsapp_number\":\"963374900\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 65, '2026-02-22 01:46:57', '2026-02-22 01:46:57'),
(66, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51900651696\"]', 'custom', NULL, '2026-02-22 01:47:44', '{\"whatsapp_number\":\"900651696\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 66, '2026-02-22 01:47:44', '2026-02-22 01:47:44'),
(67, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51974460119\"]', 'custom', NULL, '2026-02-22 01:48:24', '{\"whatsapp_number\":\"974460119\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 67, '2026-02-22 01:48:24', '2026-02-22 01:48:24'),
(68, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51940939429\"]', 'custom', NULL, '2026-02-22 01:49:18', '{\"whatsapp_number\":\"940939429\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 68, '2026-02-22 01:49:18', '2026-02-22 01:49:18'),
(69, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51943307422\"]', 'custom', NULL, '2026-02-22 01:50:42', '{\"whatsapp_number\":\"943307422\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 69, '2026-02-22 01:50:42', '2026-02-22 01:50:42');
INSERT INTO `messages` (`id`, `user_id`, `subject`, `content`, `type`, `priority`, `status`, `recipients`, `recipient_type`, `scheduled_at`, `sent_at`, `metadata`, `is_hidden`, `hidden_at`, `message_number`, `created_at`, `updated_at`) VALUES
(70, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51958714458\"]', 'custom', NULL, '2026-02-22 01:51:09', '{\"whatsapp_number\":\"958714458\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 70, '2026-02-22 01:51:09', '2026-02-22 01:51:09'),
(71, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51959271818\"]', 'custom', NULL, '2026-02-22 01:51:42', '{\"whatsapp_number\":\"959271818\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 71, '2026-02-22 01:51:42', '2026-02-22 01:51:42'),
(72, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51954861051\"]', 'custom', NULL, '2026-02-22 01:52:13', '{\"whatsapp_number\":\"954861051\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 72, '2026-02-22 01:52:13', '2026-02-22 01:52:13'),
(73, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51913879561\"]', 'custom', NULL, '2026-02-22 01:53:14', '{\"whatsapp_number\":\"913879561\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 73, '2026-02-22 01:53:14', '2026-02-22 01:53:14'),
(74, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51913879561\"]', 'custom', NULL, '2026-02-22 01:54:34', '{\"whatsapp_number\":\"913879561\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 74, '2026-02-22 01:54:34', '2026-02-22 01:54:34'),
(75, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51964464259\"]', 'custom', NULL, '2026-02-22 01:54:58', '{\"whatsapp_number\":\"964464259\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 75, '2026-02-22 01:54:58', '2026-02-22 01:54:58'),
(76, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51992846267\"]', 'custom', NULL, '2026-02-22 01:55:24', '{\"whatsapp_number\":\"992846267\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 76, '2026-02-22 01:55:24', '2026-02-22 01:55:24'),
(77, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51984000176\"]', 'custom', NULL, '2026-02-22 01:55:51', '{\"whatsapp_number\":\"984000176\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 77, '2026-02-22 01:55:51', '2026-02-22 01:55:51'),
(78, 1, 'WhatsApp: ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51975178929\"]', 'custom', NULL, '2026-02-22 01:56:15', '{\"whatsapp_number\":\"975178929\",\"predefined_message_id\":\"7\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 78, '2026-02-22 01:56:15', '2026-02-22 01:56:15'),
(79, 1, 'WhatsApp: LLAMADA', 'Buenas Tardes, en un momento un asesor se pondrá en contacto con usted, atento a la llamada.', 'whatsapp', 'normal', 'sent', '[\"+51958546994\"]', 'custom', NULL, '2026-02-22 02:13:24', '{\"whatsapp_number\":\"958546994\",\"predefined_message_id\":\"9\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 79, '2026-02-22 02:13:24', '2026-02-22 02:13:24'),
(80, 1, 'WhatsApp: COMPROBANTE DE PAGO', 'Buenas Tardes, estamos a la espera del comprobante de pago. Quedamos Atentos.', 'whatsapp', 'normal', 'sent', '[\"+51955328972\"]', 'custom', NULL, '2026-02-24 04:35:06', '{\"whatsapp_number\":\"955328972\",\"predefined_message_id\":\"11\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 80, '2026-02-24 04:35:06', '2026-02-24 04:35:06'),
(81, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51984909859\"]', 'custom', NULL, '2026-02-28 22:13:28', '{\"whatsapp_number\":\"984909859\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 81, '2026-02-28 22:13:28', '2026-02-28 22:13:28'),
(82, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51979165812\"]', 'custom', NULL, '2026-02-28 22:14:39', '{\"whatsapp_number\":\"979165812\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 82, '2026-02-28 22:14:39', '2026-02-28 22:14:39'),
(83, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51941970301\"]', 'custom', NULL, '2026-02-28 22:15:35', '{\"whatsapp_number\":\"941970301\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 83, '2026-02-28 22:15:35', '2026-02-28 22:15:35'),
(84, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51984263781\"]', 'custom', NULL, '2026-02-28 22:16:28', '{\"whatsapp_number\":\"984263781\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 84, '2026-02-28 22:16:29', '2026-02-28 22:16:29'),
(85, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51943225530\"]', 'custom', NULL, '2026-02-28 22:17:11', '{\"whatsapp_number\":\"943225530\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 85, '2026-02-28 22:17:11', '2026-02-28 22:17:11'),
(86, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51943225530\"]', 'custom', NULL, '2026-02-28 22:18:09', '{\"whatsapp_number\":\"943225530\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 86, '2026-02-28 22:18:09', '2026-02-28 22:18:09'),
(87, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51984207793\"]', 'custom', NULL, '2026-02-28 22:19:16', '{\"whatsapp_number\":\"984207793\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 87, '2026-02-28 22:19:16', '2026-02-28 22:19:16'),
(88, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51984263781\"]', 'custom', NULL, '2026-03-02 15:19:27', '{\"whatsapp_number\":\"984263781\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 88, '2026-03-02 15:19:27', '2026-03-02 15:19:27'),
(89, 1, 'WhatsApp: SALUDO', 'Buenas Tardes, Somos de la Agencia de Publicidad VIA COMUNICATIVA', 'whatsapp', 'normal', 'sent', '[\"+51984263781\"]', 'custom', NULL, '2026-03-02 15:40:26', '{\"whatsapp_number\":\"984263781\",\"predefined_message_id\":\"8\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 89, '2026-03-02 15:40:26', '2026-03-02 15:40:26'),
(90, 1, 'WhatsApp: RENOVACIÓN CORRETCTO', '{{saludo}} \r\nEstimado cliente: \r\nEsta por concluir su año de servicio el pago para el servicio de renovación de su servicio es de s/.250.00 confirmar con el comprobante pago.\r\n Queremos evitar cualquier interrupción o suspensión.\r\n Atentamente, Vía Comunicativa', 'whatsapp', 'normal', 'sent', '[\"+51994400871\"]', 'custom', NULL, '2026-03-05 16:13:44', '{\"whatsapp_number\":\"994400871\",\"predefined_message_id\":\"23\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 90, '2026-03-05 16:13:44', '2026-03-05 16:13:44'),
(91, 1, 'WhatsApp: RENOVACIÓN CORRETCTO', '{{saludo}} \r\nEstimado cliente: \r\nEsta por concluir su año de servicio el pago para el servicio de renovación de su servicio es de s/.250.00 confirmar con el comprobante pago.\r\n Queremos evitar cualquier interrupción o suspensión.\r\n Atentamente, Vía Comunicativa', 'whatsapp', 'normal', 'sent', '[\"+51942875256\"]', 'custom', NULL, '2026-03-05 16:14:33', '{\"whatsapp_number\":\"942875256\",\"predefined_message_id\":\"23\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 91, '2026-03-05 16:14:33', '2026-03-05 16:14:33'),
(92, 1, 'WhatsApp: RENOVACIÓN CORRETCTO', '{{saludo}} \r\nEstimado cliente: \r\nEsta por concluir su año de servicio el pago para el servicio de renovación de su servicio es de s/.250.00 confirmar con el comprobante pago.\r\n Queremos evitar cualquier interrupción o suspensión.\r\n Atentamente, Vía Comunicativa', 'whatsapp', 'normal', 'sent', '[\"+51920883869\"]', 'custom', NULL, '2026-03-05 16:15:16', '{\"whatsapp_number\":\"920883869\",\"predefined_message_id\":\"23\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 92, '2026-03-05 16:15:16', '2026-03-05 16:15:16'),
(93, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51984646700\"]', 'custom', NULL, '2026-03-15 19:33:57', '{\"whatsapp_number\":\"984646700\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 93, '2026-03-15 19:33:57', '2026-03-15 19:33:57'),
(94, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51992450818\"]', 'custom', NULL, '2026-03-15 19:34:57', '{\"whatsapp_number\":\"992450818\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 94, '2026-03-15 19:34:57', '2026-03-15 19:34:57'),
(95, 1, 'WhatsApp: LLAMADA', 'Buenas Tardes, en un momento un asesor se pondrá en contacto con usted, atento a la llamada.', 'whatsapp', 'normal', 'sent', '[\"+51965207588\"]', 'custom', NULL, '2026-03-15 19:43:12', '{\"whatsapp_number\":\"965207588\",\"predefined_message_id\":\"9\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 95, '2026-03-15 19:43:12', '2026-03-15 19:43:12'),
(96, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51984646700\"]', 'custom', NULL, '2026-03-16 14:15:22', '{\"whatsapp_number\":\"984646700\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 96, '2026-03-16 14:15:22', '2026-03-16 14:15:22'),
(97, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51998450818\"]', 'custom', NULL, '2026-03-16 19:08:51', '{\"whatsapp_number\":\"998450818\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 97, '2026-03-16 19:08:51', '2026-03-16 19:08:51'),
(98, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51998450818\"]', 'custom', NULL, '2026-03-16 19:09:24', '{\"whatsapp_number\":\"998450818\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 98, '2026-03-16 19:09:24', '2026-03-16 19:09:24'),
(99, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51992450818\"]', 'custom', NULL, '2026-03-16 19:10:06', '{\"whatsapp_number\":\"992450818\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 99, '2026-03-16 19:10:06', '2026-03-16 19:10:06'),
(100, 1, 'WhatsApp: ESPERA DE INFORMACIÓN', 'Buenas Tardes, estimado cliente, estamos a la espera de la información pendiente para el desarrollo del servicio, quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51984646700\"]', 'custom', NULL, '2026-03-16 19:20:55', '{\"whatsapp_number\":\"984646700\",\"predefined_message_id\":\"24\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 100, '2026-03-16 19:20:55', '2026-03-16 19:20:55'),
(101, 1, 'WhatsApp: COMPROBANTE DE PAGO', 'Buenas Tardes, estamos a la espera del comprobante de pago. Quedamos Atentos.', 'whatsapp', 'normal', 'sent', '[\"+51979467299\"]', 'custom', NULL, '2026-03-16 22:16:37', '{\"whatsapp_number\":\"979467299\",\"predefined_message_id\":\"11\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 101, '2026-03-16 22:16:37', '2026-03-16 22:16:37'),
(102, 1, 'WhatsApp: contactarse con soporte', 'Buenas Tardes.\r\nComunicarse de manera directa con el area de SOPORTE para su rápida atención, al siguinte número 924461828. Quedamos atentos.\r\nwww.viacomunicativa.com', 'whatsapp', 'normal', 'sent', '[\"+51980741425\"]', 'custom', NULL, '2026-03-16 23:40:01', '{\"whatsapp_number\":\"980741425\",\"predefined_message_id\":\"25\",\"sent_from\":\"whatsapp_widget\"}', 0, NULL, 102, '2026-03-16 23:40:01', '2026-03-16 23:40:01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_03_140644_create_quotations_table', 1),
(5, '2025_12_03_140645_create_quotation_items_table', 1),
(6, '2025_12_03_154320_add_followup_to_quotations_table', 1),
(7, '2025_12_03_160302_create_settings_table', 1),
(8, '2025_12_03_174037_add_follow_up_note_to_quotations_table', 1),
(9, '2025_12_04_161414_create_domains_table', 1),
(10, '2025_12_04_214842_add_soft_deletes_to_quotations_table', 2),
(11, '2025_12_04_225007_add_image_path_to_quotation_items_table', 3),
(12, '2025_12_05_210932_create_service_images_table', 4),
(13, '2025_12_05_210932_create_service_mappings_table', 4),
(15, '2025_12_05_212950_recreate_service_images_tables', 5),
(16, '2025_12_11_000000_add_email_fields_to_domains_table', 6),
(17, '2025_12_11_232847_add_phone_to_domains_table', 7),
(18, '2025_12_14_201256_create_custom_messages_table', 8),
(19, '2026_02_05_000000_create_messages_table', 9),
(20, '2026_02_05_000001_add_hidden_to_messages_table', 9),
(21, '2026_02_05_000002_create_predefined_messages_table', 9),
(22, '2026_02_05_162246_add_is_favorite_to_predefined_messages_table', 9),
(23, '2026_02_05_164000_migrate_custom_messages_to_predefined', 9),
(24, '2026_02_05_215703_add_social_networks_to_domains_table', 10),
(25, '2026_02_15_022151_add_status_to_quotations_table', 10),
(26, '2026_02_15_022153_add_status_to_quotations_table', 10),
(27, '2026_02_21_180000_create_flyer_templates_table', 11),
(28, '2026_02_23_170000_add_client_name_to_domains_table', 12),
(29, '2026_02_27_000001_create_notes_table', 12),
(30, '2026_02_27_000002_add_collapsed_fields_to_notes_table', 12),
(31, '2026_02_27_172541_add_ruc_to_notes_table', 13),
(32, '2026_03_25_000000_add_slug_to_quotations_table', 14),
(33, '2026_03_31_143600_add_usage_to_predefined_messages', 15);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notes`
--

CREATE TABLE `notes` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `cliente` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ruc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `llamar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `servicio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `collapsed` tinyint(1) NOT NULL DEFAULT '0',
  `pin_side` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'right',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `notes`
--

INSERT INTO `notes` (`id`, `user_id`, `cliente`, `ruc`, `telefono`, `llamar`, `servicio`, `descripcion`, `collapsed`, `pin_side`, `created_at`, `updated_at`) VALUES
(6, 1, 'DALGADO MANIHUARI', '', '938489620', '20 marzo', 'WEB E-COMMERCE', '650', 0, 'right', '2026-03-20 16:32:46', '2026-07-22 12:54:00'),
(9, 1, '', '', '949558575', '', '', '', 0, 'left', '2026-03-20 16:47:15', '2026-07-22 12:54:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `predefined_messages`
--

CREATE TABLE `predefined_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `number` int NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('email','whatsapp','both') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'both',
  `usage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_favorite` tinyint(1) NOT NULL DEFAULT '0',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `predefined_messages`
--

INSERT INTO `predefined_messages` (`id`, `number`, `title`, `content`, `type`, `usage`, `is_active`, `is_favorite`, `order`, `created_at`, `updated_at`) VALUES
(1, 101, 'YOAST SEO OF', 'Buenas Tardes.\n[Dominio]\nDesde ya tienes la herramienta más importante de la actualidad para posicionarte, en este mes estamos instalando un plugin importante para tu web YOAST SEO que optimizara las visitas y te otorgará cliente.\nTenemos Ofertas Especiales.\nwww.viacomunicativa.com\n ¿Te interesaría saber mas?', 'whatsapp', 'general', 1, 0, 0, '2026-02-06 01:34:14', '2026-02-06 01:34:14'),
(2, 102, 'FELIZ NAVIDAD', '¡Felices Fiestas! nosotros.\nEstimado Cliente:\nAl cerrar este año, queremos hacer una pausa para agradecerles la confianza depositada en nuestro equipo. Trabajar a su lado ha sido uno de nuestros mayores logros este 2025.\nQue esta Navidad sea una oportunidad para compartir en familia y que el próximo año esté lleno de nuevos proyectos y éxitos compartidos.\n\nCon gratitud VIA  COMUNICATIVA \"Publicidad que marca tu éxito\"', 'whatsapp', 'general', 1, 0, 0, '2026-02-06 01:34:14', '2026-02-06 01:34:14'),
(3, 105, 'AÑO NUEVO', '¡Bienvenido 2026! Iniciemos este año juntos.\n¡Feliz Año Nuevo! Iniciamos este 2026 con la energía renovada y el firme compromiso de seguir brindándole la excelencia que nos caracteriza.\n\nEsperamos que este primer día del año sea el comienzo de una etapa llena de metas cumplidas y grandes éxitos. Gracias por permitirnos ser parte de su camino.\n\nAtentamente,\n\nEl equipo de VIA COMUNICATIVA \"Publicidad que marca tu éxito\"', 'whatsapp', 'general', 1, 0, 0, '2026-02-06 01:34:14', '2026-02-06 01:34:14'),
(4, 106, 'SOPORTE - VENTA', 'Buenos días,\nSomos Via Comunicativa, agencia de marketing y publicidad especializada en presencia digital y optimización web.\nQueríamos saber si actualmente su web [Dominio] cuentan con alguna actualización, mejora o cambio pendiente para su sitio web, o si han considerado optimizar diseño, velocidad o contenido para potenciar su marca este año.\nNos encantaría evaluar su web y, si lo consideran oportuno, proponerles mejoras concretas alineadas a sus objetivos.\nQuedamos atentos a su respuesta.\nMuchas gracias por su tiempo.\nSaludos cordiales,\nVia Comunicativa\nAgencia de Marketing y Publicidad', 'whatsapp', 'general', 1, 0, 0, '2026-02-06 01:34:14', '2026-02-06 01:34:14'),
(7, 109, 'ACTUALIZACIONES PRO', 'Somos Via Comunicativa, agencia de marketing y publicidad.\n\nComo parte de una mejora continua, estamos realizando actualizaciones y optimizaciones en su sitio web [Dominio], sin costo alguno, incluyendo ajustes visuales, contenido y estructura.\n\nEsta acción tiene como objetivo potenciar la presencia digital de su marca y mejorar la experiencia de sus clientes.\n\nPara  adjuntar cambios o enviar solicitudes de modificación, pueden comunicarse directamente al número:\n📱 +51 936 613 758\n\nQuedamos atentos a sus indicaciones.\n\nSaludos cordiales,\nVia Comunicativa\n🌐 viacomunicativa.com', 'whatsapp', 'general', 1, 0, 0, '2026-02-06 01:34:14', '2026-02-06 01:34:14'),
(10, 112, 'FLAYER', 'Buenas Tardes, adjuntamos los precios de los servicios nos indica en cual está interesado para poder enviarle a más detalle una cotización personalizada.', 'whatsapp', 'general', 1, 1, 0, '2026-02-06 01:56:30', '2026-02-06 01:56:30'),
(11, 113, 'COMPROBANTE DE PAGO', 'Buenas Tardes, estamos a la espera del comprobante de pago. Quedamos Atentos.', 'whatsapp', 'general', 1, 1, 0, '2026-02-06 01:56:50', '2026-02-06 01:56:50'),
(12, 114, 'REUNION', 'Buenas Tardes, en unos minutos le enviaremos el enlace para la reunión. Esté atento.', 'whatsapp', 'general', 1, 1, 0, '2026-02-06 01:57:08', '2026-02-06 01:57:08'),
(13, 115, 'REDES SOCIALESS', 'Buenas Tardes, los costos de campañas y manejo de redes sociales están en nuestra página web adjuntamos la dirección URL: https://viacomunicativa.com/publicidad-digital/ quedamos atentos para una comunicación a más detalle con un profesional. No indica, Quedamos Atentos.', 'whatsapp', 'general', 1, 1, 0, '2026-02-06 01:57:23', '2026-02-06 01:57:23'),
(14, 116, 'RESPUESTA DE COTIZACIÓNÓN', 'Buenas Tardes quedamos pendiente la respuesta referente a la revisión de la cotización para el desarrollo de su servicio. Quedamos Atento', 'whatsapp', 'general', 1, 1, 0, '2026-02-07 02:32:40', '2026-02-07 02:32:40'),
(21, 121, 'RENOVACION  MENSAJES', 'Estimado cliente:  [Dominio]\r\nEstamos esperando la confirmación de la comprobación de su pago para el servicio de renovación de su servicio.\r\n Queremos evitar cualquier interrupción o suspensión.\r\n Atentamente, Vía Comunicativa', 'whatsapp', 'general', 1, 1, 0, '2026-02-12 19:45:25', '2026-02-12 19:45:25');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `quotations`
--

CREATE TABLE `quotations` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_company` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_ruc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `client_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date` date NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `igv` decimal(10,2) NOT NULL DEFAULT '0.00',
  `total` decimal(10,2) NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `response_date` date DEFAULT NULL,
  `follow_up_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `follow_up_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `quotations`
--

INSERT INTO `quotations` (`id`, `user_id`, `client_name`, `client_company`, `client_ruc`, `client_phone`, `client_email`, `client_address`, `date`, `subtotal`, `igv`, `total`, `slug`, `status`, `response_date`, `follow_up_message`, `follow_up_note`, `created_at`, `updated_at`, `deleted_at`) VALUES
(23, 1, 'EMPRESA DE COMPUTADORAS Y COMUNICACION EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'EMPRESA DE COMPUTADORAS Y COMUNICACION EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20506241619', '948565600', NULL, 'AV. CARLOS ALBERTO IZAGUIRRE NRO. 200 INT. 1A21 URB. EL NARANJAL (COSTADO PLAZA VEA) LIMA - LIMA - INDEPENDENCIA', '2025-12-06', 1200.00, 216.00, 1416.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-06 21:51:39', '2026-01-16 01:56:51', '2026-01-16 01:56:51'),
(24, 1, 'lp', 'lp', NULL, NULL, NULL, NULL, '2025-12-06', 522.00, 0.00, 522.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-06 21:58:41', '2025-12-06 22:31:27', '2025-12-06 22:31:27'),
(25, 1, 'lp', 'lp', NULL, '982206704', NULL, NULL, '2025-12-06', 522.00, 0.00, 522.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-06 21:59:03', '2025-12-06 22:31:16', '2025-12-06 22:31:16'),
(26, 1, 'ENKI CONSTRUYE E.I.R.L', 'ENKI CONSTRUYE E.I.R.L', '20600856759', '959884962', NULL, 'MZA. G LOTE. 3 PUEBLO TRADICIONAL SAN COSME (ESPALDAS I.E. ANGEL FRANCISCO ALI GUILLE) AREQUIPA - AREQUIPA - CHARACATO', '2025-12-06', 750.00, 135.00, 885.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-06 22:33:10', '2025-12-10 01:07:13', '2025-12-10 01:07:13'),
(27, 1, 'ACOSTA COLLAZOS JUAN CARLOS', 'ACOSTA COLLAZOS JUAN CARLOS', '10400501543', '936321458', 'acostacollazosj12@gmail.com', 'CHICLAYO', '2025-12-06', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-07 02:26:41', '2026-01-02 06:41:23', '2026-01-02 06:41:23'),
(28, 1, 'Via Comunicativa', 'Via Comunicativa', NULL, NULL, NULL, NULL, '2025-12-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-07 05:19:27', '2025-12-09 01:17:56', '2025-12-09 01:17:56'),
(29, 1, 'Via Comunicativa', 'Via Comunicativa', NULL, NULL, NULL, NULL, '2025-12-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-07 05:19:35', '2025-12-09 01:18:10', '2025-12-09 01:18:10'),
(30, 1, 'Via Comunicativa', 'Via Comunicativa', NULL, NULL, NULL, NULL, '2025-12-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-07 05:19:53', '2025-12-09 01:18:03', '2025-12-09 01:18:03'),
(31, 1, 'GRUPO VISTA E.I.R.L.', 'GRUPO VISTA E.I.R.L.', '20610223576', '927171966', 'vistaopticahyo@gmail.com', 'PJ. MAGISTERIAL MZA. B LOTE. 9 OTR. SAN CARLOS (ENTRE FERROCARRIL Y PROL. ABANCAY) JUNIN - HUANCAYO - HUANCAYO', '2025-12-09', 750.00, 0.00, 750.00, NULL, 'pending', '2026-01-02', NULL, 'Llamar para ACTIVACIÓN', '2025-12-09 22:08:06', '2026-01-10 01:45:50', '2026-01-10 01:45:50'),
(32, 1, 'ASOCIACION P&V SOLUCIONES MILAGROSAS', 'ASOCIACION P&V SOLUCIONES MILAGROSAS', '20611151986', '950387613', NULL, 'AV. GENERAL ALVAREZ DE ARENALES NRO. 395 INT. 708 URB. SANTA BEATRIZ LIMA - LIMA - LIMA', '2025-12-12', 450.00, 0.00, 450.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-12 22:07:20', '2025-12-21 10:46:44', '2025-12-21 10:46:44'),
(33, 1, 'ASOCIACION MELGAREJO MOLINA', 'ASOCIACION MELGAREJO MOLINA', '20613066315', '900637188', 'asociacionmelgarejomolina@gmail.com', 'PJ. SAN MARTIN NRO. 166 (PRIMER PISO LETRA C Y G) LIMA - LIMA - INDEPENDENCIA', '2025-12-12', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'no quiere', '2025-12-12 22:48:44', '2026-02-10 21:47:11', '2026-02-10 21:47:11'),
(34, 1, 'HOTEL RESTAURANTE SUMMITA', 'HOTEL RESTAURANTE SUMMITA', '10420162583', '970000165', NULL, 'PUNO - PERÚ', '2025-12-15', 600.00, 0.00, 600.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-15 18:14:26', '2025-12-21 10:46:23', '2025-12-21 10:46:23'),
(35, 1, 'HOTEL RESTAURANTE SUMMITA', 'HOTEL RESTAURANTE SUMMITA', '10420162583', '970000165', NULL, 'PUNO - PERÚ', '2025-12-15', 600.00, 0.00, 600.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-15 18:15:40', '2026-01-16 23:28:12', '2026-01-16 23:28:12'),
(36, 1, 'ASOCIACION PACIFICANDO PERU R Y R', 'ASOCIACION PACIFICANDO PERU R Y R', '20603089163', '960147962', NULL, 'AV. PROCERES DE LA INDEPENDENCIA MZA. E LOTE. 06 APV LOS ALAMOS DE CANTO GRANDE LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2025-12-15', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Servicio', NULL, '2025-12-16 00:55:03', '2026-01-05 20:27:27', '2026-01-05 20:27:27'),
(37, 1, 'EXONDER GROUP S.A.C.', 'EXONDER GROUP S.A.C.', '20613287486', '983902583', 'exondergroup@gmail.com', 'AV. FRANCISCO DE ANGULO NRO. 585 BAR. SANTA ANA HUANCAVELICA - HUANCAVELICA - HUANCAVELICA', '2025-12-15', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-16 01:24:45', '2026-01-13 18:36:37', '2026-01-13 18:36:37'),
(38, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20610580913', '923263326', 'geinsapaginaweb@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2025-12-16', 570.00, 0.00, 570.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-16 05:09:55', '2026-01-05 20:25:21', '2026-01-05 20:25:21'),
(39, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20610580913', '923263326', 'geinsapaginaweb@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2025-12-16', 570.00, 0.00, 570.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-16 05:10:37', '2025-12-18 02:07:13', '2025-12-18 02:07:13'),
(40, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20610580913', '923263326', 'geinsapaginaweb@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2025-12-16', 570.00, 0.00, 570.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-16 05:10:56', '2025-12-18 02:07:03', '2025-12-18 02:07:03'),
(41, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20610580913', '923263326', 'geinsapaginaweb@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2025-12-16', 570.00, 0.00, 570.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2025-12-16 05:14:59', '2025-12-18 02:06:54', '2025-12-18 02:06:54'),
(42, 1, 'ORDOÑEZ SOTO NEIL ALCIDES', 'ORDOÑEZ SOTO NEIL ALCIDES', '10411855908', NULL, NULL, NULL, '2025-12-22', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, NULL, '2025-12-23 03:31:33', '2026-01-11 02:47:25', '2026-01-11 02:47:25'),
(43, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20610580913', NULL, NULL, NULL, '2026-01-07', 1.00, 0.00, 1.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-07 23:52:53', '2026-01-08 00:44:10', '2026-01-08 00:44:10'),
(44, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', NULL, NULL, NULL, NULL, '2026-01-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-07 23:55:00', '2026-01-08 00:44:11', '2026-01-08 00:44:11'),
(45, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', NULL, NULL, NULL, NULL, '2026-01-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-07 23:55:08', '2026-01-08 00:44:17', '2026-01-08 00:44:17'),
(46, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', NULL, NULL, NULL, NULL, '2026-01-07', 2.00, 0.00, 2.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-08 00:43:50', '2026-01-08 00:44:14', '2026-01-08 00:44:14'),
(47, 1, 'ACOSTA COLLAZOS JUAN CARLOS', 'ACOSTA COLLAZOS JUAN CARLOS', '10400501543', '936321458', NULL, 'Chiclayo - Jaen', '2026-01-07', 870.00, 0.00, 870.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-08 00:47:50', '2026-01-16 01:05:27', '2026-01-16 01:05:27'),
(48, 1, 'CORPORACIÓN YAKU INGENIEROS E.I.R.L.', 'CORPORACIÓN YAKU INGENIEROS E.I.R.L.', '20604654212', NULL, NULL, NULL, '2026-01-08', 760.00, 0.00, 760.00, 'web-informativa-48-SVxJp', 'pending', '2026-06-12', 'Servicio', 'LLAMAR ESA FECHA', '2026-01-09 02:03:34', '2026-03-25 14:48:16', NULL),
(49, 1, 'GRUPO DE INVERSIONES ENDARA S.R.L.', 'GRUPO DE INVERSIONES ENDARA S.R.L.', '20607511480', '914297530', 'group.endara@gmail.com', 'JR. LOS NOGALES MZA. Ñ LOTE. 2 DPTO. B INT. 3 URB. LOS KEÑUALES (A 5 CUADRAS PISCINA MUNICIPAL) PUNO - SAN ROMAN - JULIACA', '2026-01-09', 500.00, 0.00, 500.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-09 22:13:03', '2026-01-16 01:57:58', '2026-01-16 01:57:58'),
(50, 1, 'RUMINCO S.A.C.', 'RUMINCO S.A.C.', '20614037068', '973240277', 'rumincosas@gmail.com', 'CAL.CALLE REAL MZA. C LOTE. 13 OTR. CALLE REAL APURIMAC - ABANCAY - ABANCAY', '2026-01-09', 500.00, 0.00, 500.00, NULL, 'pending', '2026-02-03', 'Confirmación', 'LLAMAR FEBRERO', '2026-01-10 00:18:09', '2026-01-16 23:28:21', '2026-01-16 23:28:21'),
(51, 1, 'SOTO PACCAYA FREDY', 'SOTO PACCAYA FREDY', '10424494017', '948126360', 'freddysp.0506@gmail.com', 'Cusco', '2026-01-09', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-10 00:58:35', '2026-01-23 02:59:42', '2026-01-23 02:59:42'),
(52, 1, 'Alexander Castro', 'Alexander Castro', NULL, '954915907', 'alescasme@gmail.com', 'Huancayo', '2026-01-12', 650.00, 0.00, 650.00, 'restructuracion-basica-52-QfHC3', 'pending', NULL, 'Servicio', 'Aun tienen contrato con otra empresa.', '2026-01-12 22:20:30', '2026-03-25 14:48:16', NULL),
(53, 1, 'CORP BOBADILLA S.A.C.', 'CORP BOBADILLA S.A.C.', '20613774298', '998470531', 'diegocamu@outlook.com', 'JR. HIGUERAS MZA. D14 LOTE. 12 URB. TAPARACHI III ETAPA PUNO - SAN ROMAN - JULIACA', '2026-01-12', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-12 22:41:31', '2026-01-16 00:58:59', '2026-01-16 00:58:59'),
(54, 1, 'CARUANAMBO CORTEZ GUILLERMO EDUARDO', 'CARUANAMBO CORTEZ GUILLERMO EDUARDO', '10401978807', '976487767', 'cyg.constructora@yahoo.es', 'CAJAMARCA', '2026-01-12', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-13 02:12:00', '2026-01-19 19:48:54', '2026-01-19 19:48:54'),
(55, 1, 'GISMHA INGENIEROS SOCIEDAD ANONIMA CERRADA', 'GISMHA INGENIEROS SOCIEDAD ANONIMA CERRADA', '20608635671', '959173750', 'gesmhaingenieros@gmail.com', 'CAL.LOS NOGALES MZA. I LOTE. 18 APV. ALTIVA CANAS (A UNA CUADRA DE LA SUB ESTACIÓN ELECTRO) CUSCO - CUSCO - SAN JERONIMO', '2026-01-12', 680.00, 0.00, 680.00, 'web-informativa-55-c4g15', 'pending', NULL, 'Confirmación', 'ya son clientes', '2026-01-13 02:35:53', '2026-03-25 14:48:16', NULL),
(56, 1, 'SERVICIOS MULTIPLES TECNICOS EJECUTORES REYNER E.I.R.L.', 'SERVICIOS MULTIPLES TECNICOS EJECUTORES REYNER E.I.R.L.', '20603580819', '900427110', NULL, 'AV. ARGENTINA NRO. 238 URB. AMERICAS (2CS HOS. ARGENTINA,C5P EN TDA ELECTRICA) APURIMAC - ABANCAY - ABANCAY', '2026-01-13', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-14 02:08:23', '2026-01-19 19:50:56', '2026-01-19 19:50:56'),
(57, 1, 'BRIMUN INGENIERIA, DISEÑO Y CONSTRUCCION S.A.C.', 'BRIMUN INGENIERIA, DISEÑO Y CONSTRUCCION S.A.C.', '20608286901', '949338061', 'contacto.brimun@gmail.com', 'CAL.BELEN NRO. 678 BAR. 2 DE MAYO CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-01-14', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-14 05:03:39', '2026-01-23 03:06:41', '2026-01-23 03:06:41'),
(58, 1, 'KLIMATECHNIK S.A.C.', 'KLIMATECHNIK S.A.C.', '20141323921', '998374366', 'avasquez@ktperu.com', 'MZA. 12 LOTE. 16 PARCEL 1 DEL PARQUE INDUS (ALT CDRAS 41 Y 42 AV PACHACUTEC) LIMA - LIMA - VILLA EL SALVADOR', '2026-01-14', 750.00, 0.00, 750.00, 'restructuracion-e-commerce-58-G69nn', 'pending', NULL, 'Confirmación', 'no es el número', '2026-01-14 20:16:51', '2026-03-25 14:48:16', NULL),
(59, 1, 'KLIMATECHNIK S.A.C.', 'KLIMATECHNIK S.A.C.', '20141323921', '998374366', 'avasquez@ktperu.com', 'MZA. 12 LOTE. 16 PARCEL 1 DEL PARQUE INDUS (ALT CDRAS 41 Y 42 AV PACHACUTEC) LIMA - LIMA - VILLA EL SALVADOR', '2026-01-14', 850.00, 0.00, 850.00, 'web-e-commerce-59-lpjAJ', 'pending', NULL, 'Confirmación', 'no es el número', '2026-01-14 20:19:48', '2026-03-25 14:48:16', NULL),
(60, 1, 'CONSTRUCTORA ISANORTE S.R.L.', 'CONSTRUCTORA ISANORTE S.R.L.', '20613978926', '972745873', 'alcalde12.97@gmail.com', 'CAL.LOS NARANJOS NRO. 643 BAR. 22 DE OCTUBRE CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-01-14', 850.00, 0.00, 850.00, NULL, 'pending', NULL, 'Confirmación', 'esta interesado pero no sabe fecha', '2026-01-14 22:27:27', '2026-02-04 05:51:04', '2026-02-04 05:51:04'),
(61, 1, 'SANTA ROSA SERVICIOS GENERALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'SANTA ROSA SERVICIOS GENERALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20496092300', '949654072', NULL, NULL, '2026-01-15', 650.00, 0.00, 650.00, 'web-informativa-61-Cp4qk', 'pending', '2026-02-05', 'Servicio', 'si desea el servicio /llamar el dia jueves', '2026-01-15 19:50:22', '2026-03-25 14:48:16', NULL),
(62, 1, 'TABOADA SORIA DANIELA MAYERLIN', 'TABOADA SORIA DANIELA MAYERLIN', '10728501346', '962218551', 'danielamayerlintaboadasoriano@gmail.com', 'LIMA', '2026-01-15', 650.00, 0.00, 650.00, 'web-informativa-62-jSzNr', 'pending', NULL, 'Confirmación', 'ya es clienta', '2026-01-16 01:38:46', '2026-03-25 14:48:16', NULL),
(63, 1, 'METIS DREG S.A.C.', 'METIS DREG S.A.C.', '20607151688', '990047764', 'ggalvez3g@gmail.com', 'JR. CUSCO NRO. 425 INT. 606 CERCADO DE LIMA LIMA - LIMA - LIMA', '2026-01-16', 650.00, 0.00, 650.00, NULL, 'pending', '2026-02-27', 'Confirmación', 'SI ESTA INTERESADO LLAMAR EN LA TARDE', '2026-01-16 21:38:16', '2026-02-13 04:47:09', '2026-02-13 04:47:09'),
(64, 1, 'CLOUD PETALS S.A.C.', 'CLOUD PETALS S.A.C.', '20614528177', NULL, NULL, 'Trujillo', '2026-01-16', 4500.00, 810.00, 5310.00, 'web-fusion-e-commerce-64-HVppy', 'pending', NULL, NULL, 'no hay numero para llamar', '2026-01-17 02:14:05', '2026-03-25 14:48:17', NULL),
(65, 1, 'SAUCE ADVENTURE PA & CE E.I.R.L.', 'SAUCE ADVENTURE PA & CE E.I.R.L.', '20609148463', '949099241', 'rukuyanqa@gmail.com', 'TRUJILLO', '2026-01-16', 4500.00, 810.00, 5310.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-17 02:30:16', '2026-01-19 19:51:06', '2026-01-19 19:51:06'),
(66, 1, 'INGEOMATICA S.R.L.', 'INGEOMATICA S.R.L.', '20600968905', '976388685', 'ingeomatica.lidar@gmail.com', 'AV. LUIS REBAZA NEYRA NRO. 339 URB. VICTOR RAUL HAYA DE LA TORRE CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-01-17', 550.00, 0.00, 550.00, NULL, 'pending', NULL, NULL, 'cliente', '2026-01-17 19:26:24', '2026-02-05 04:21:02', '2026-02-05 04:21:02'),
(67, 1, 'TAMBRAICO CHUHUI EDISON', 'TAMBRAICO CHUHUI EDISON', '10741305513', '+51 986 732 416', 'edisontambraicochuhui@gmail.com', NULL, '2026-01-17', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-18 01:48:08', '2026-01-20 03:10:40', '2026-01-20 03:10:40'),
(68, 1, 'INVERSIONES EN ENERGIA Y CONSTRUCCION SOLARLED EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'INVERSIONES EN ENERGIA Y CONSTRUCCION SOLARLED EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20606503271', '+51 914 928 239', 'iecsolarled@gmail.com', 'JR. LAMBAYEQUE NRO. 596 A.H. HUERTO FAMILIAR (ESQUINA CON JR TACNA) MADRE DE DIOS - TAMBOPATA - TAMBOPATA', '2026-01-17', 750.00, 0.00, 750.00, 'web-informativa-fusion-con-extension-compe-68-YaIQ8', 'pending', NULL, 'Confirmación', 'cliente', '2026-01-18 03:16:48', '2026-03-25 14:48:17', NULL),
(69, 1, 'CORPORACIÓN SANTA EULALIA PERU S.A.C.', 'CORPORACIÓN SANTA EULALIA PERU S.A.C.', '20604154848', '913763602', NULL, 'AV. TACABAMBA NRO. 590 CAJAMARCA - CHOTA - CHOTA', '2026-01-19', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-19 20:27:17', '2026-01-28 02:22:10', '2026-01-28 02:22:10'),
(70, 1, 'PRADOS HOTEL E.I.R.L.', 'PRADOS HOTEL E.I.R.L.', '20530085181', '969338538', NULL, 'NRO. 01 CAL. PUNTA SAL (A 50 METRAS DE LA TRANQUERA) TUMBES - CONTRALMIRANTE VILLAR - CANOAS DE PUNTA SAL', '2026-01-19', 1300.00, 0.00, 1300.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-19 21:04:43', '2026-01-27 19:43:19', '2026-01-27 19:43:19'),
(71, 1, 'AMCA INGENIEROS Y CONTRATISTAS GENERALES S.A.C.', 'AMCA INGENIEROS Y CONTRATISTAS GENERALES S.A.C.', '20607957593', '974566929', NULL, 'AV. BOLIVAR NRO. 139 SAN GREGORIO AREQUIPA - CAMANA - NICOLAS DE PIEROLA', '2026-01-19', 750.00, 0.00, 750.00, 'web-informativa-71-sPPqb', 'pending', '2026-02-03', 'Servicio', 'aun no lo revisa/ lunes estara revisando/ llamar el martes', '2026-01-19 23:54:55', '2026-03-25 14:48:17', NULL),
(72, 1, 'B Y P INSTALACIONES ELECTRICAS EN GENERAL E.I.R.L.', 'B Y P INSTALACIONES ELECTRICAS EN GENERAL E.I.R.L.', '20612951315', '953413891', NULL, 'CAL.LOS ANGELES NRO. 127 URB. CERCADO DE HUNTER AREQUIPA - AREQUIPA - JACOBO HUNTER', '2026-01-19', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-20 00:08:03', '2026-01-28 02:35:05', '2026-01-28 02:35:05'),
(73, 1, 'INDUSTRIAS ZETO E.I.R.L.', 'INDUSTRIAS ZETO E.I.R.L.', '20606189835', '923967882', NULL, 'CAL.AMERICA NRO. 180 INT. A URB. SAN CARLOS LAMBAYEQUE - CHICLAYO - JOSE LEONARDO ORTIZ', '2026-01-19', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'no quieren', '2026-01-20 01:05:37', '2026-02-11 02:27:44', '2026-02-11 02:27:44'),
(74, 1, 'G Y D INGENIERIA DE SERVICIOS S.A.C.', 'G Y D INGENIERIA DE SERVICIOS S.A.C.', '20600777263', '914928239', NULL, 'JR. JOSE FAUSTINO SANCHEZ CARRION NRO. 190 A.H. INDEPENDENCIA (ALTURA DE LA AV. TUPAC AMARU KM 4.5) LIMA - LIMA - INDEPENDENCIA', '2026-01-20', 900.00, 0.00, 900.00, 'web-informativa-74-MqsL7', 'pending', NULL, 'Confirmación', 'no contesta', '2026-01-20 20:32:39', '2026-03-25 14:48:17', NULL),
(75, 1, 'ESPINOZA RONDAN JIMY ANTONY', 'ESPINOZA RONDAN JIMY ANTONY', '10439562477', '918811965', NULL, 'HUARAL', '2026-01-20', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-20 21:48:49', '2026-01-29 02:09:53', '2026-01-29 02:09:53'),
(76, 1, 'G Y D INGENIERIA DE SERVICIOS S.A.C.', 'G Y D INGENIERIA DE SERVICIOS S.A.C.', '20600777263', '954306937', NULL, 'JR. JOSE FAUSTINO SANCHEZ CARRION NRO. 190 A.H. INDEPENDENCIA (ALTURA DE LA AV. TUPAC AMARU KM 4.5) LIMA - LIMA - INDEPENDENCIA', '2026-01-20', 900.00, 0.00, 900.00, 'web-informativa-76-q6yK9', 'pending', NULL, 'Confirmación', 'no contesta', '2026-01-21 00:52:54', '2026-03-25 14:48:17', NULL),
(77, 1, 'CONSTRUCTORA E INMOBILIARIA J & R S.A.C.', 'CONSTRUCTORA E INMOBILIARIA J & R S.A.C.', '20608365037', NULL, NULL, 'MZA. C LOTE. 03 A.F. LAS COLINAS DE SJL LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-01-20', 750.00, 0.00, 750.00, 'web-informativa-77-nssMD', 'pending', NULL, 'Confirmación', 'no hay numero', '2026-01-21 02:01:22', '2026-03-25 14:48:17', NULL),
(78, 1, 'CONSTRUCTORA E INMOBILIARIA J & R S.A.C.', 'CONSTRUCTORA E INMOBILIARIA J & R S.A.C.', '20608365037', '900808918', NULL, 'MZA. C LOTE. 03 A.F. LAS COLINAS DE SJL LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-01-20', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'ya envió la cotización por WhatsAap', '2026-01-21 02:04:07', '2026-02-19 02:55:31', '2026-02-19 02:55:31'),
(79, 1, 'CABELLO VEGA VLADIMIR RUBEN', 'CABELLO VEGA VLADIMIR RUBEN', '10456852560', '926923066', 'bcabellovega@gmail.com', 'LIMA', '2026-01-20', 2150.00, 0.00, 2150.00, NULL, 'pending', '2026-02-02', 'Confirmación', 'lo evaluará este fin de semana con su socia', '2026-01-21 02:51:53', '2026-02-03 00:29:21', '2026-02-03 00:29:21'),
(80, 1, 'MEDINA PROJECTS S.A.C.S', 'MEDINA PROJECTS S.A.C.S', '20615034178', '992074243', 'proyec_med@hotmail.com', 'MZA. O LOTE. 14 COO. MUSA LIMA - LIMA - LA MOLINA', '2026-01-20', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'ya no quiere', '2026-01-21 04:21:35', '2026-02-04 05:32:21', '2026-02-04 05:32:21'),
(81, 1, 'CHAPOÑAN ESTRUCTURAS E.I.R.L.', 'CHAPOÑAN ESTRUCTURAS E.I.R.L.', '20609408716', '978', 'joelchapo-1997-98@hotmail.com', 'MZA. D LOTE. 14 CAS. NUEVO SAN MIGUEL LAMBAYEQUE - LAMBAYEQUE - LAMBAYEQUE', '2026-01-20', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-21 06:02:10', '2026-01-29 02:30:44', '2026-01-29 02:30:44'),
(82, 1, 'CHAPOÑAN ESTRUCTURAS E.I.R.L.', 'CHAPOÑAN ESTRUCTURAS E.I.R.L.', '20609408716', '978884518', 'joelchapo-1997-98@hotmail.com', 'MZA. D LOTE. 14 CAS. NUEVO SAN MIGUEL LAMBAYEQUE - LAMBAYEQUE - LAMBAYEQUE', '2026-01-20', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'colgó la llamada', '2026-01-21 06:04:37', '2026-01-29 02:30:56', '2026-01-29 02:30:56'),
(83, 1, 'INGENIERIA METALICA Y PERNOS S.A.C.', 'INGENIERIA METALICA Y PERNOS S.A.C.', '20613634674', NULL, NULL, 'CAL.23 DE SETIEMBRE NRO. 268 URB. VILLA HIPER LIMA - LIMA - COMAS', '2026-01-22', 750.00, 0.00, 750.00, 'web-informativa-83-tP6cs', 'pending', NULL, 'Confirmación', NULL, '2026-01-23 02:54:24', '2026-03-25 14:48:17', NULL),
(84, 1, 'INGENIERIA METALICA Y PERNOS S.A.C.', 'INGENIERIA METALICA Y PERNOS S.A.C.', '20613634674', '903442110', NULL, 'CAL.23 DE SETIEMBRE NRO. 268 URB. VILLA HIPER LIMA - LIMA - COMAS', '2026-01-22', 750.00, 0.00, 750.00, 'web-informativa-84-mqD2Q', 'pending', NULL, 'Confirmación', 'ya son clientes', '2026-01-23 02:54:46', '2026-03-25 14:48:17', NULL),
(85, 1, 'CHACHAPOYAS EXPEDITION E.I.R.L.', 'CHACHAPOYAS EXPEDITION E.I.R.L.', '20601317991', '941978382', NULL, 'EMPRESA INDIVIDUAL DE RESP. LTDA', '2026-01-22', 650.00, 0.00, 650.00, 'web-informativa-85-ycyF1', 'pending', NULL, 'Confirmación', 'no quiere', '2026-01-23 04:19:28', '2026-03-25 14:48:17', NULL),
(86, 1, 'LABCIVIL PERU E.I.R.L.', 'LABCIVIL PERU E.I.R.L.', '20614786605v', '903510375', NULL, 'AV. SÁNCHEZ CARRIÓN MZA. F LOTE. 18 URB. LOS PORTALES LA LIBERTAD - TRUJILLO - TRUJILLO', '2026-01-23', 750.00, 0.00, 750.00, 'web-informativa-86-xVRhl', 'pending', '2026-02-06', 'Acceso de su servicio', 'llamar en la tarde', '2026-01-24 00:41:25', '2026-03-25 14:48:17', NULL),
(87, 1, 'OLAZABAL GUTIERREZ RONALD', 'OLAZABAL GUTIERREZ RONALD', '10416410033', '904642708', NULL, 'TRUJILLO', '2026-01-26', 420.00, 0.00, 420.00, 'redes-sociales-87-Xeavk', 'pending', '2026-01-29', 'Confirmación', 'llamar en la tarde', '2026-01-26 22:33:39', '2026-03-25 14:48:17', NULL),
(88, 1, 'INVERSIONES NELLY S.A.C.', 'INVERSIONES NELLY S.A.C.', '20568219296', '946483150', 'invernellysac@gmail.com', 'PJ. ESMERALDA NRO. SN SEC. 10 (S77406120 BRISAS DEL MANTARO 1 CDR ETRAN) JUNIN - HUANCAYO - EL TAMBO', '2026-01-26', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-01-26 22:37:17', '2026-01-29 03:20:58', '2026-01-29 03:20:58'),
(89, 1, 'OROPEZA GONZALES YULIXA YULIVET', 'OROPEZA GONZALES YULIXA YULIVET', '15614844016', '954193781', 'bostarbobbletea@gmail.com', 'BAGUA CHICA - CAJAMARCA', '2026-01-27', 650.00, 0.00, 650.00, NULL, 'pending', '2026-02-04', 'Confirmación', 'llamar el día de la fecha', '2026-01-27 21:24:33', '2026-02-19 02:55:48', '2026-02-19 02:55:48'),
(90, 1, 'ALISON MENDOZA', 'ALISON MENDOZA', NULL, '906083969', NULL, 'LIMA', '2026-01-27', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'no quiere', '2026-01-28 01:24:50', '2026-02-04 05:04:33', '2026-02-04 05:04:33'),
(91, 1, 'JORGE GALVEZ', 'JORGE GALVEZ', '40368626', '990047764', 'ggalvez3g@gmail.com', 'LIMA', '2026-01-28', 1800.00, 324.00, 2124.00, 'web-informativa-91-kOcsi', 'pending', '2026-02-02', 'Confirmación', NULL, '2026-01-28 05:45:20', '2026-03-25 14:48:17', NULL),
(92, 1, 'ASOCIACION QUILLABAMBA', 'ASOCIACION QUILLABAMBA', '20607081957959579476', NULL, NULL, 'JR. KUMPIRUSHIATO MZA. J LOTE. 6 (FRENTE I.E INICIAL SAN FRANCISCO JAVIER) CUSCO - LA CONVENCION - SANTA ANA', '2026-01-28', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, NULL, '2026-01-28 19:38:13', '2026-01-29 03:31:32', '2026-01-29 03:31:32'),
(93, 1, 'ASOCIACION QUILLABAMBA', 'ASOCIACION QUILLABAMBA', '20607081957', '959579476', NULL, 'JR. KUMPIRUSHIATO MZA. J LOTE. 6 (FRENTE I.E INICIAL SAN FRANCISCO JAVIER) CUSCO - LA CONVENCION - SANTA ANA', '2026-01-28', 750.00, 0.00, 750.00, 'web-informativa-93-kYpn9', 'pending', NULL, 'Confirmación', 'VA A REVISAR', '2026-01-28 19:38:42', '2026-03-25 14:48:17', NULL),
(94, 1, 'DRYMEQ INVERSIONES E INGENIERIA E.I.R.L.', 'DRYMEQ INVERSIONES E INGENIERIA E.I.R.L.', '20614271940', '943108718', 'drymew@gmail.com', 'AV. LOS GERANIOS NRO. 372 URB. SAN ANDRES (PARALELA A LA POSTA) CUSCO - CANCHIS - SICUANI', '2026-01-28', 850.00, 0.00, 850.00, NULL, 'pending', '2026-01-31', 'Confirmación', 'llamar / revisar pizarra', '2026-01-29 01:29:41', '2026-02-04 05:41:19', '2026-02-04 05:41:19'),
(95, 1, 'MAQUIMPORT PERU E.I.R.L.', 'MAQUIMPORT PERU E.I.R.L.', '20601491436', '986714199', 'maquimporperu@gmail.com', 'AV. VIA DE EVITAMIENTO SUR NRO. 1230 BAR. SAN MARTIN DE PORRES (A UNA CUADRA DEL MERCADO SAN MARTIN) CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-01-28', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', 'no esta interesado', '2026-01-29 04:46:04', '2026-02-04 05:03:44', '2026-02-04 05:03:44'),
(96, 1, 'TOURS MARIA BELEN E.I.R.L.', 'TOURS MARIA BELEN E.I.R.L.', '20604158789', '967288042', NULL, 'CAL.UGARTE NRO. 110 AREQUIPA - AREQUIPA - AREQUIPA', '2026-01-30', 650.00, 0.00, 650.00, NULL, 'pending', NULL, 'Confirmación', 'no quiere', '2026-01-30 21:46:00', '2026-02-04 05:04:06', '2026-02-04 05:04:06'),
(97, 1, 'WORLD SEND EXPRESS S.R.L.', 'WORLD SEND EXPRESS S.R.L.', '20612963275', '928004643', NULL, 'PJ. LAS VIÑAS NRO. 120 URB. NUEVA ESPERANZA ANCASH - HUARAZ - INDEPENDENCIA', '2026-01-30', 750.00, 0.00, 750.00, 'web-informativa-97-NLni2', 'pending', '2026-02-16', 'Confirmación', 'LLAMAR', '2026-01-30 22:13:15', '2026-03-25 14:48:17', NULL),
(98, 1, 'MANUEL ALVA', 'MANUEL ALVA', NULL, '922400802', NULL, 'LIMA', '2026-01-30', 650.00, 0.00, 650.00, 'web-informativa-98-rhhMG', 'pending', NULL, 'Confirmación', 'no contesta', '2026-01-30 22:49:24', '2026-03-25 14:48:18', NULL),
(99, 1, 'ESTRUCTURAS METAL STEEL E.I.R.L.', 'ESTRUCTURAS METAL STEEL E.I.R.L.', '20612121509', '989824362', NULL, 'AV. NUEVO CAJAMARCA NRO. 213 BAR. CAJAMARCA CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-01-30', 750.00, 0.00, 750.00, NULL, 'pending', NULL, 'Confirmación', 'no quiere por el momento', '2026-01-31 02:31:22', '2026-02-04 05:04:19', '2026-02-04 05:04:19'),
(100, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-03', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-100-vZ4s6', 'pending', NULL, 'Confirmación', NULL, '2026-02-03 21:57:27', '2026-03-25 14:48:18', NULL),
(101, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-03', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-101-Qv10o', 'pending', NULL, 'Confirmación', NULL, '2026-02-03 21:58:09', '2026-03-25 14:48:18', NULL),
(102, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-03', 550.00, 0.00, 550.00, 'web-e-commerce-102-9eP6j', 'pending', NULL, 'Confirmación', NULL, '2026-02-03 21:58:19', '2026-03-25 14:48:18', NULL),
(103, 1, 'RUSEG JIMENEZ S.A.C.', 'RUSEG JIMENEZ S.A.C.', '20566225868', '9745397236', NULL, NULL, '2026-02-03', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-103-vII2m', 'pending', NULL, 'Confirmación', 'YA ES CLIENTE', '2026-02-03 22:37:00', '2026-03-25 14:48:18', NULL),
(104, 1, 'GRUPO REZILHY S.R.L.', 'GRUPO REZILHY S.R.L.', '20614076306', '996222338', NULL, 'AV. CARLOS BOTTO BERNALES NRO. 859 URB. MAZAMARI (A MEDIA CUADRA DEL GRIFO SEÑOR DE LOS MI) JUNIN - SATIPO - MAZAMARI', '2026-02-03', 650.00, 0.00, 650.00, 'web-informativa-104-DHW2z', 'pending', NULL, 'Confirmación', 'NO TIENE RESPUESTA AUN', '2026-02-04 03:41:55', '2026-03-25 14:48:18', NULL),
(105, 1, 'ANDARES WORLD INNOVA S.A.C.', 'ANDARES WORLD INNOVA S.A.C.', '20611091045', '928889884', NULL, 'JR. SAN MIGUEL NRO. 687 PBLO. HUARIPAMPA (ALT. PLAZA PRINCIPAL DE HUARIPAMPA) JUNIN - JAUJA - HUARIPAMPA', '2026-02-03', 2300.00, 0.00, 2300.00, 'web-informativa-105-QMQXo', 'pending', NULL, 'Confirmación', 'en esta semana tienen la respuesta.', '2026-02-04 03:54:17', '2026-03-25 14:48:18', NULL),
(106, 1, 'CORONEL VILCA OSCAR', 'CORONEL VILCA OSCAR', '10448180285', '956744201', NULL, 'LIMA', '2026-02-03', 650.00, 0.00, 650.00, 'web-e-commerce-106-3JbdC', 'pending', NULL, 'Confirmación', 'no contesta', '2026-02-04 04:15:13', '2026-03-25 14:48:18', NULL),
(107, 1, 'FERRETERÍA LA CONSTRUCTORA S.A.C.', 'FERRETERÍA LA CONSTRUCTORA S.A.C.', '20612573116', '980741425', NULL, 'AV. SAN LORENZO NRO. 351 URB. LOS CEDROS DE VILLA LIMA - LIMA - CHORRILLOS', '2026-02-03', 750.00, 0.00, 750.00, 'web-e-commerce-107-EHmE2', 'pending', NULL, 'Confirmación', 'llamar m,as tard3', '2026-02-04 04:43:20', '2026-03-25 14:48:18', NULL),
(108, 1, 'ABARCA ARIAS MIGUEL ANGELES', 'ABARCA ARIAS MIGUEL ANGELES', '10205635900', '964641449', NULL, 'CHANCHAMAYO', '2026-02-04', 650.00, 0.00, 650.00, 'web-informativa-108-K9bIV', 'pending', '2026-02-25', 'Confirmación', 'llamar a las 7pm', '2026-02-04 06:33:24', '2026-03-25 14:48:18', NULL),
(109, 1, 'SUR ORIENTE INGENIERIA PERU S.R.L.', 'SUR ORIENTE INGENIERIA PERU S.R.L.', '20610122851', '992450818', NULL, 'AV. FITZCARRALD NRO. 470 URB. CERCADO MADRE DE DIOS - TAMBOPATA - TAMBOPATA', '2026-02-04', 650.00, 0.00, 650.00, 'web-informativa-109-x4eqs', 'pending', '2026-02-20', 'Confirmación', 'RESPUESTA 2PM', '2026-02-04 20:18:21', '2026-03-25 14:48:18', NULL),
(110, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '20601564999', '943539286', NULL, 'CAL.SANTA CATALINA NRO. 112 AREQUIPA - AREQUIPA - AREQUIPA', '2026-02-04', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-04 22:22:43', '2026-02-10 01:15:56', '2026-02-10 01:15:56'),
(111, 1, 'SANTA ROSA SERVICIOS GENERALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'SANTA ROSA SERVICIOS GENERALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20496092300', '949654072', NULL, 'JR. MARISCAL CACERES NRO. 623 BAR. MOLLEPAMPA BAJA (A TRES CUADRAS DEL CEMENTERIO) CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-02-05', 750.00, 0.00, 750.00, 'web-aula-virtual-111-VWFy8', 'pending', NULL, 'Confirmación', 'no contesta', '2026-02-05 20:59:05', '2026-03-25 14:48:19', NULL),
(112, 1, 'CONSULTORIA DE PROYECTOS Y SERVICIOS TURISTICOS PERU DURABLE SOCIEDAD ANONIMA CERRADA', 'CONSULTORIA DE PROYECTOS Y SERVICIOS TURISTICOS PERU DURABLE SOCIEDAD ANONIMA CERRADA', '20539561571', '941593936', NULL, 'CAL.JERUSALEN NRO. 115 (COSTADO DEL BANCO BAN BIF) AREQUIPA - AREQUIPA - AREQUIPA', '2026-02-05', 650.00, 0.00, 650.00, 'web-informativa-112-no9Hi', 'pending', NULL, 'Confirmación', NULL, '2026-02-06 02:25:39', '2026-03-25 14:48:19', NULL),
(113, 1, 'CONSULTORIA DE PROYECTOS Y SERVICIOS TURISTICOS PERU DURABLE SOCIEDAD ANONIMA CERRADA', 'CONSULTORIA DE PROYECTOS Y SERVICIOS TURISTICOS PERU DURABLE SOCIEDAD ANONIMA CERRADA', '20539561571', '941593936', NULL, 'CAL.JERUSALEN NRO. 115 (COSTADO DEL BANCO BAN BIF) AREQUIPA - AREQUIPA - AREQUIPA', '2026-02-05', 650.00, 0.00, 650.00, 'restructuracion-e-commerce-113-5oEn5', 'pending', NULL, 'Confirmación', 'no contesta', '2026-02-06 02:53:47', '2026-03-25 14:48:19', NULL),
(114, 1, 'SERVICIOS GENERALES LUZ Y ANGEL E.I.R.L.', 'SERVICIOS GENERALES LUZ Y ANGEL E.I.R.L.', '20613062221', '921275562', NULL, 'AV. NUEVO CAJAMARCA NRO. 1330 APV. LUIS ALBERTO SANCHEZ CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-02-05', 1400.00, 0.00, 1400.00, 'web-informativa-114-3TSvC', 'pending', NULL, 'Confirmación', 'no quiere', '2026-02-06 03:23:05', '2026-03-25 14:48:19', NULL),
(115, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '20601564999', '943539286', NULL, 'CAL.SANTA CATALINA NRO. 112 AREQUIPA - AREQUIPA - AREQUIPA', '2026-02-05', 1000.00, 0.00, 1000.00, 'web-e-commerce-115-cJXuO', 'pending', NULL, NULL, 'ya es cliente', '2026-02-06 04:04:05', '2026-03-25 14:48:19', NULL),
(116, 1, 'JFR SERVICIOS GENERALES E.I.R.L.', 'JFR SERVICIOS GENERALES E.I.R.L.', '20602471145', '987115840', NULL, 'JR. CARABAYA NRO. 940 INT. 109 CERCADO DE LIMA LIMA - LIMA - LIMA', '2026-02-05', 750.00, 0.00, 750.00, NULL, 'pending', NULL, NULL, 'a es clientey', '2026-02-06 04:35:23', '2026-02-13 04:54:50', '2026-02-13 04:54:50'),
(117, 1, 'MARTINEZ TRAVEL TOURS E.I.R.L.', 'MARTINEZ TRAVEL TOURS E.I.R.L.', '20612071170', '918134353', NULL, 'OVL.SANTA ROSA MZA. D LOTE. 8 APV. 4 DE ENERO (INGRESO POR LA SEGUNDA DE PALAO) LIMA - LIMA - SAN MARTIN DE PORRES', '2026-02-06', 750.00, 0.00, 750.00, NULL, 'pending', '2026-02-16', 'Confirmación', 'llamar lunes', '2026-02-07 02:01:58', '2026-02-17 21:40:00', '2026-02-17 21:40:00'),
(118, 1, 'Yoli Agencia de viaje', 'Yoli Agencia de viaje', NULL, '997573750', NULL, NULL, '2026-02-07', 650.00, 0.00, 650.00, 'web-e-commerce-118-J8ri2', 'pending', NULL, 'Confirmación', 'no contesta', '2026-02-07 19:24:55', '2026-03-25 14:48:19', NULL),
(119, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-07', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-07 19:25:48', '2026-02-07 20:22:37', '2026-02-07 20:22:37'),
(120, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-07', 650.00, 0.00, 650.00, 'web-informativa-120-hnyja', 'pending', NULL, 'Confirmación', NULL, '2026-02-07 19:25:53', '2026-03-25 14:48:19', NULL),
(121, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-07', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-07 19:25:58', '2026-02-07 20:22:33', '2026-02-07 20:22:33'),
(122, 1, '1', '1', '1', NULL, NULL, NULL, '2026-02-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-07 20:31:51', '2026-02-08 02:51:26', '2026-02-08 02:51:26'),
(123, 1, '1', '1', NULL, '1', NULL, NULL, '2026-02-07', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-07 22:00:23', '2026-02-08 02:51:17', '2026-02-08 02:51:17'),
(124, 1, 'Luis Jhong Raffo', 'Luis Jhong Raffo', NULL, '958044248', NULL, NULL, '2026-02-07', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-124-PPgZg', 'pending', NULL, 'Confirmación', 'no contesta', '2026-02-07 22:01:29', '2026-03-25 14:48:19', NULL),
(125, 1, 'MD ACEROS INOX E.I.R.L.', 'MD ACEROS INOX E.I.R.L.', '20611435909', '912383235', NULL, 'AV. ARGENTINA NRO. 1707 P.J. 15 DE AGOSTO MZ.31 LT.4 AREQUIPA - AREQUIPA - PAUCARPATA', '2026-02-07', 650.00, 0.00, 650.00, 'web-e-commerce-125-aMdiY', 'pending', NULL, 'Confirmación', 'LO ESTA CONVERSANDO', '2026-02-08 01:02:36', '2026-03-25 14:48:19', NULL),
(126, 1, 'DISTRIBUIDORA INFARLAB S.A.C.', 'DISTRIBUIDORA INFARLAB S.A.C.', '20610225595', '924395732', NULL, 'CAL.RIO PATIVILCA MZA. R LOTE. 20A URB. LOS ANGELES DE VITARTE LIMA - LIMA - ATE', '2026-02-09', 250.00, 0.00, 250.00, 'dominio-y-hosting-almacenamiento-ssd-126-YvNbe', 'pending', NULL, 'Confirmación', NULL, '2026-02-10 04:55:30', '2026-03-25 14:48:19', NULL),
(127, 1, 'GUERRERO CARDOZO TEODORO', 'GUERRERO CARDOZO TEODORO', '10482433974', '954084039', NULL, 'LIMA', '2026-02-10', 1900.00, 0.00, 1900.00, 'branding-manual-completo-127-VImiP', 'pending', NULL, 'Confirmación', 'PRIMEROS DIAS DE MARZO - URGENTE', '2026-02-10 05:31:43', '2026-03-25 14:48:19', NULL),
(128, 1, 'AGRICOLA SAN JUAN DE LA CALERA SA', 'AGRICOLA SAN JUAN DE LA CALERA SA', '20479694924', '973997051', 'doneto@primefruitspe.com', 'MZA. C LOTE. 1 15 INT. 01 URB. LA ESTACION (LT:1 , 15 16 A-EDIF RESIDENCIAL ALTAMAR) LAMBAYEQUE - CHICLAYO - PIMENTEL', '2026-02-10', 750.00, 0.00, 750.00, 'web-e-commerce-128-TU9Ua', 'pending', NULL, 'Servicio', NULL, '2026-02-10 19:39:59', '2026-03-25 14:48:19', NULL),
(129, 1, 'SACRED LAKE SERVICIOS TURISTICOS EN EL TITIKAKA SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', 'SACRED LAKE SERVICIOS TURISTICOS EN EL TITIKAKA SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', '20406468331', '951755337', NULL, 'MZA. H LOTE. 3 URB. CHANU CHANU PUNO - PUNO - PUNO', '2026-02-10', 750.00, 0.00, 750.00, 'web-e-commerce-129-tmEvU', 'pending', NULL, 'Confirmación', NULL, '2026-02-10 19:48:59', '2026-05-07 20:20:25', NULL),
(130, 1, 'QUISPE TORRES PAUL EDHINSON', 'QUISPE TORRES PAUL EDHINSON', '10476616161', '986203762', NULL, 'CUSCO', '2026-02-10', 650.00, 0.00, 650.00, 'web-e-commerce-130-Irg7w', 'pending', NULL, NULL, NULL, '2026-02-10 20:35:11', '2026-03-25 14:48:19', NULL),
(131, 1, 'QUISPE TORRES PAUL EDHINSON', 'QUISPE TORRES PAUL EDHINSON', '10476616161', '986203762', NULL, 'CUSCO', '2026-02-10', 650.00, 0.00, 650.00, 'web-e-commerce-131-Ioggf', 'pending', NULL, NULL, NULL, '2026-02-10 20:35:21', '2026-03-25 14:48:19', NULL),
(132, 1, 'ARANIBAR AVIATION S.A.C', 'ARANIBAR AVIATION S.A.C', '20392505513', '924282979', NULL, 'CAL.AMERICA NRO. 327 (ALT AV BOLIVAR CDRA 14) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-02-10', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-132-bREwu', 'pending', NULL, NULL, NULL, '2026-02-11 03:09:21', '2026-03-25 14:48:19', NULL),
(133, 1, 'PIANTALE STUDIO 369 S.A.C.', 'PIANTALE STUDIO 369 S.A.C.', '20613897217', '910768421', NULL, 'CAL.10 MZA. P LOTE. 23 URB. CERES 2DA ETAPA LIMA - LIMA - ATE', '2026-02-10', 750.00, 0.00, 750.00, 'web-e-commerce-133-r6n6z', 'pending', NULL, NULL, NULL, '2026-02-11 04:16:08', '2026-03-25 14:48:19', NULL),
(134, 1, 'EURO REPS INTERNATIONAL SERVICE EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - EURO REPS E.I.R.L.', 'EURO REPS INTERNATIONAL SERVICE EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - EURO REPS E.I.R.L.', '20533277455', '952005151', NULL, 'AV. SAN MARTIN NRO. 429 INT. 05 (GALERIA LA NONNA) TACNA - TACNA - TACNA', '2026-02-10', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-134-ZePpS', 'pending', NULL, NULL, NULL, '2026-02-11 04:30:53', '2026-03-25 14:48:20', NULL),
(135, 1, 'PAMELA TOURS S.A.C.', 'PAMELA TOURS S.A.C.', '20545665906', '989321492', NULL, 'MZA. B LOTE. 15 COO. LOS GERANIOS LIMA - LIMA - ATE', '2026-02-11', 1300.00, 0.00, 1300.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-11 06:08:07', '2026-02-13 02:41:01', '2026-02-13 02:41:01'),
(136, 1, 'PERU TRADITIONAL TRAVEL S.A.C', 'PERU TRADITIONAL TRAVEL S.A.C', '20606335793', '953283862', NULL, NULL, '2026-02-11', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-136-e3soX', 'pending', '2026-02-14', NULL, 'llamar el sábado', '2026-02-12 02:59:56', '2026-03-25 14:48:20', NULL),
(137, 1, 'ASOCIACION CIVIL SANTA CRUZ DEL NORTE DEL PERU JOSVIL', 'ASOCIACION CIVIL SANTA CRUZ DEL NORTE DEL PERU JOSVIL', '20609220962', '979616075', NULL, 'MZA. E1 LOTE. 3 C.P. MIRAFLORES LAMBAYEQUE - CHICLAYO - JOSE LEONARDO ORTIZ', '2026-02-13', 850.00, 0.00, 850.00, 'web-aula-virtual-137-c7JBN', 'pending', NULL, NULL, NULL, '2026-02-13 06:12:37', '2026-03-25 14:48:20', NULL),
(138, 1, 'SALAZAR ALBORNOZ CHRISTOPPER VINCENN', 'SALAZAR ALBORNOZ CHRISTOPPER VINCENN', '10735404313', '963424474', NULL, 'HUARAZ - ANCASH', '2026-02-13', 650.00, 0.00, 650.00, 'web-informativa-138-6zX0w', 'pending', '2026-02-20', NULL, 'llamar ESTA RECOGIENDO EL DINERO PARA LA APERTURA', '2026-02-14 02:21:26', '2026-03-25 14:48:20', NULL),
(139, 1, 'G M S NEGOCIOS INDUSTRIALES S.A.', 'G M S NEGOCIOS INDUSTRIALES S.A.', '20396583055', '948329451', NULL, NULL, '2026-02-14', 750.00, 0.00, 750.00, 'web-e-commerce-139-HBWN1', 'pending', NULL, NULL, NULL, '2026-02-14 20:10:03', '2026-03-25 14:48:20', NULL),
(140, 1, 'Gerson Coronel Huaman', 'Gerson Coronel Huaman', NULL, '990233458', NULL, NULL, '2026-02-14', 950.00, 0.00, 950.00, 'web-e-commerce-140-h0FCS', 'pending', '2026-02-20', 'Acceso de su servicio', 'día de su apertura', '2026-02-14 20:51:35', '2026-03-25 14:48:20', NULL),
(141, 1, 'KILLARY TRAVEL SOCIEDAD ANONIMA CERRADA - KILLARY TRAVEL S.A.C.', 'KILLARY TRAVEL SOCIEDAD ANONIMA CERRADA - KILLARY TRAVEL S.A.C.', '20450576663', '984938545', NULL, NULL, '2026-02-16', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-141-rzaoT', 'pending', NULL, NULL, 'ya es cliente', '2026-02-16 19:05:47', '2026-03-25 14:48:20', NULL),
(142, 1, 'BRUMA GROUP S.A.C.', 'BRUMA GROUP S.A.C.', '20613580639', '976476728', NULL, NULL, '2026-02-16', 750.00, 0.00, 750.00, 'web-e-commerce-142-oJXkC', 'pending', NULL, NULL, NULL, '2026-02-16 21:10:20', '2026-03-25 14:48:20', NULL),
(143, 1, 'DELGADO MANIHUARI JAMES DEYVIS', 'DELGADO MANIHUARI JAMES DEYVIS', '10426337920', '938489620', NULL, 'Lima', '2026-02-16', 650.00, 0.00, 650.00, 'web-e-commerce-143-nckkc', 'pending', '2026-02-19', NULL, 'Llamar', '2026-02-17 03:11:39', '2026-03-25 14:48:20', NULL),
(144, 1, 'MAESTROTEC S.A.C.', 'MAESTROTEC S.A.C.', '20611605235', '958098696', NULL, 'JUNIN - HUANCAYO - EL TAMBO', '2026-02-17', 650.00, 0.00, 650.00, 'web-e-commerce-144-vObZo', 'pending', NULL, NULL, NULL, '2026-02-17 19:45:54', '2026-03-25 14:48:20', NULL),
(145, 1, 'SANTOLLO TECHNOLOGY E.I.R.L.', 'SANTOLLO TECHNOLOGY E.I.R.L.', '20607901598', '958021019', NULL, 'SANTOLLO TECHNOLOGY E.I.R.L.', '2026-02-17', 650.00, 0.00, 650.00, 'web-informativa-145-DCIzs', 'pending', NULL, NULL, 'TIENDA DE COMPUTADOPRAS\nVA A CONSULTAR CON SUS SOCIOS', '2026-02-17 20:46:12', '2026-03-25 14:48:20', NULL),
(146, 1, 'TEAM VIAJERO S.A.C.', 'TEAM VIAJERO S.A.C.', '20606082135', '962911994', NULL, 'JR. LIMA NRO. 400 URB. TEJADITA LIMA - LIMA - BARRANCO', '2026-02-17', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-146-7Oz0s', 'pending', NULL, NULL, NULL, '2026-02-18 01:12:38', '2026-03-25 14:48:20', NULL),
(147, 1, '1', '1', '1', '1', NULL, NULL, '2026-02-18', 0.00, 0.00, 0.00, 'servicio-147-jGZtr', 'pending', NULL, NULL, NULL, '2026-02-18 06:32:30', '2026-03-25 14:48:20', NULL),
(148, 1, 'AGENCIA DE VIAJES TAHUANTINSUYO TRAVEL S.A.C.', 'AGENCIA DE VIAJES TAHUANTINSUYO TRAVEL S.A.C.', '20455128863', '959843192', NULL, 'AREQUIPA', '2026-02-18', 650.00, 0.00, 650.00, 'web-e-commerce-148-2r233', 'pending', '2026-02-19', NULL, 'llamar a las 10 am', '2026-02-18 20:52:33', '2026-03-25 14:48:20', NULL),
(149, 1, 'RAFAEL RAMIREZ CESAR AUGUSTO', 'RAFAEL RAMIREZ CESAR AUGUSTO', '10486024572', '952039721', NULL, 'HUARÁZ', '2026-02-18', 650.00, 0.00, 650.00, 'web-e-commerce-149-HZbbz', 'pending', '2026-02-23', 'Servicio', 'Pendiente comunicación Lunes 23 /02/2026 - Hora : 3:30 pm', '2026-02-19 01:41:40', '2026-03-25 14:48:20', NULL),
(150, 1, 'INTERNATIONAL ADVENTURE SPIRIT S.R.L.', 'INTERNATIONAL ADVENTURE SPIRIT S.R.L.', '20600280521', '971671357', NULL, 'AREQUIPA', '2026-02-19', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-150-tu5wq', 'pending', NULL, NULL, NULL, '2026-02-19 05:20:04', '2026-03-25 14:48:20', NULL),
(151, 1, 'MISTIANOS TOURS S.R.L', 'MISTIANOS TOURS S.R.L', '20612679801', '971671357', NULL, 'AREQUIPA', '2026-02-19', 650.00, 0.00, 650.00, 'web-e-commerce-151-buw5u', 'pending', NULL, NULL, NULL, '2026-02-19 05:25:46', '2026-03-25 14:48:20', NULL),
(152, 1, 'KUSKA TRAVEL E.I.R.L.', 'KUSKA TRAVEL E.I.R.L.', '20608871056', '987802341', NULL, 'AYACUCHO - HUAMANGA', '2026-02-19', 650.00, 0.00, 650.00, 'web-e-commerce-152-P358Q', 'pending', NULL, NULL, NULL, '2026-02-19 05:57:40', '2026-03-25 14:48:20', NULL),
(153, 1, 'CHACHAPOYAS TRAVEL TOUR OPERADOR E.I.R.L', 'CHACHAPOYAS TRAVEL TOUR OPERADOR E.I.R.L', '20487743004', '941715623', NULL, 'CHACHAPOYAS', '2026-02-19', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-153-J5CHu', 'pending', NULL, NULL, NULL, '2026-02-19 06:01:30', '2026-03-25 14:48:20', NULL),
(154, 1, 'SPECIAL CLOUD PERU E.I.R.L.', 'SPECIAL CLOUD PERU E.I.R.L.', '20602287077', '941715193', NULL, 'CHACHAPOYAS', '2026-02-19', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-154-npUKH', 'pending', NULL, NULL, NULL, '2026-02-19 06:08:54', '2026-03-25 14:48:20', NULL),
(155, 1, 'TOUR EN HUARAZ', 'TOUR EN HUARAZ', NULL, '945060167', NULL, NULL, '2026-02-19', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-155-1iQNX', 'pending', NULL, NULL, NULL, '2026-02-19 06:11:24', '2026-03-25 14:48:20', NULL),
(156, 1, 'GRUPO VISION ASESORES INMOBILIARIOS Y LEGALES S.A.C.', 'GRUPO VISION ASESORES INMOBILIARIOS Y LEGALES S.A.C.', '20611562749', '946609105', NULL, '----PAMPAS DE POLANCO MZA. B LOTE. 2 COO. DE VIVIENDA ENATRU AREQUIPA - AREQUIPA - ALTO SELVA ALEGRE', '2026-02-19', 650.00, 0.00, 650.00, 'web-informativa-156-igh19', 'in_process', '2026-02-20', 'Confirmación', 'Respuesta día 20/Feb - 2026 Hora: 4:00 pm', '2026-02-19 19:18:17', '2026-03-25 14:48:20', NULL),
(157, 1, 'LAURA BALANDRA JULIO CESAR', 'LAURA BALANDRA JULIO CESAR', '10432633336', '981337000', NULL, NULL, '2026-02-19', 650.00, 0.00, 650.00, 'web-informativa-157-qfZ7d', 'pending', NULL, 'Confirmación', NULL, '2026-02-19 20:24:23', '2026-03-25 14:48:20', NULL),
(158, 1, 'KUSKA TRAVEL E.I.R.L.', 'KUSKA TRAVEL E.I.R.L.', '20608871056', '987802341', NULL, 'JR. MARIA MONTESORI NRO. 191 (HOSPEDAJE WARI WASI) AYACUCHO - HUAMANGA - AYACUCHO', '2026-02-19', 650.00, 0.00, 650.00, 'web-e-commerce-158-OHJQw', 'pending', NULL, 'Confirmación', NULL, '2026-02-20 02:11:19', '2026-03-25 14:48:20', NULL),
(159, 1, 'ARELA LEON JORGE JESUS', 'ARELA LEON JORGE JESUS', '10433384569', '979165812', NULL, 'LIMA', '2026-02-19', 650.00, 0.00, 650.00, 'web-informativa-159-nciZO', 'in_process', NULL, 'Confirmación', NULL, '2026-02-20 03:51:10', '2026-03-25 14:48:20', NULL),
(160, 1, 'PTNL S.A.C.', 'PTNL S.A.C.', '20600246900', '993898151', NULL, 'MZA. A LOTE. 1 URB. AVIENTEL (FRENTE A UNIVERSIDAD CESAR VALLEJO) LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-02-19', 650.00, 0.00, 650.00, 'web-informativa-160-x6oWX', 'pending', NULL, 'Confirmación', NULL, '2026-02-20 03:59:22', '2026-03-25 14:48:20', NULL),
(161, 1, 'MAS ARQUITETURA Y CONSTRUCCIÓN', 'MAS ARQUITETURA Y CONSTRUCCIÓN', NULL, '948532142', NULL, 'CUSCO', '2026-02-20', 750.00, 0.00, 750.00, 'web-informativa-161-BgApK', 'pending', NULL, 'Confirmación', NULL, '2026-02-20 21:02:36', '2026-03-25 14:48:20', NULL),
(162, 1, 'INFRAMIN INFRAESTRUCTURA MINERÍA INGENIERÍA S.R.L.- INFRAMIN S.R.L.', 'INFRAMIN INFRAESTRUCTURA MINERÍA INGENIERÍA S.R.L.- INFRAMIN S.R.L.', '20601275687', '945619999', NULL, 'CAL.LAS ORQUIDEAS MZA. C LOTE. 13 URB. SANTA PATRICIA ET DOS VIPOL LIMA - LIMA - SAN MARTIN DE PORRES', '2026-02-20', 850.00, 0.00, 850.00, 'restructuracion-basica-162-iaa95', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 01:58:53', '2026-03-25 14:48:20', NULL),
(163, 1, 'G C M LA INDUSTRIA DEL MUEBLE EIRL', 'G C M LA INDUSTRIA DEL MUEBLE EIRL', '20568037856', '956417741', NULL, 'JR. GRAU NRO. 1391 (ENTRE RICARDO PALMA Y GRAU) JUNIN - HUANCAYO - EL TAMBO', '2026-02-20', 650.00, 0.00, 650.00, 'web-e-commerce-163-QJbyz', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:01:27', '2026-03-25 14:48:20', NULL),
(164, 1, 'LA CASA DE PAQUITA PERU', 'LA CASA DE PAQUITA PERU', NULL, '93650590', NULL, 'HUANCAYA -  LLAULLA - LIMA', '2026-02-20', 650.00, 0.00, 650.00, 'restructuracion-basica-164-B6WUG', 'pending', NULL, 'Servicio', NULL, '2026-02-21 02:03:34', '2026-03-25 14:48:20', NULL),
(165, 1, 'LA CASA DE PAQUITA PERU', 'LA CASA DE PAQUITA PERU', NULL, '936150590', NULL, 'HUANCAYA -  LLAULLA - LIMA', '2026-02-20', 650.00, 0.00, 650.00, 'restructuracion-basica-165-vPqkd', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:04:09', '2026-03-25 14:48:20', NULL),
(166, 1, 'BLADIMIR TISOC WILLCA - TRANSPORTES TISOC', 'BLADIMIR TISOC WILLCA - TRANSPORTES TISOC', NULL, '993312605', NULL, NULL, '2026-02-20', 650.00, 0.00, 650.00, 'web-informativa-166-3KHLn', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:05:51', '2026-03-25 14:48:20', NULL),
(167, 1, 'FRANCISCO MEREJILDO RODRIGUEZ', 'FRANCISCO MEREJILDO RODRIGUEZ', '1019021824', '983440303', NULL, 'LIMA', '2026-02-20', 650.00, 0.00, 650.00, 'web-informativa-167-ffTno', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:07:11', '2026-03-25 14:48:21', NULL),
(168, 1, 'TOPOGRAFÍA CONTRERAS', 'TOPOGRAFÍA CONTRERAS', '10720382291', '967177632', NULL, 'ICA', '2026-02-20', 650.00, 0.00, 650.00, 'web-informativa-168-ePUFt', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:08:48', '2026-03-25 14:48:21', NULL),
(169, 1, 'CREACIONES ELIZABETH', 'CREACIONES ELIZABETH', '10435249367', '975750206', NULL, 'LIMA', '2026-02-20', 650.00, 0.00, 650.00, 'web-informativa-169-P3NZM', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:10:08', '2026-03-25 14:48:21', NULL),
(170, 1, 'TURISMO TISOC HERMANOS SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', 'TURISMO TISOC HERMANOS SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', '20490513362', '993312605', NULL, 'AV. CIRCUNVALACION NRO. 2621 INT. B11 PUERTO MALDONADO MADRE DE DIOS - TAMBOPATA - TAMBOPATA', '2026-02-20', 4350.00, 783.00, 5133.00, 'web-e-commerce-170-L5qeU', 'pending', NULL, 'Confirmación', NULL, '2026-02-21 02:20:47', '2026-03-25 14:48:21', NULL),
(171, 1, 'GARATE TORRES CRISTIAN ANDRES', 'GARATE TORRES CRISTIAN ANDRES', '10736965602', '955073500', NULL, 'ICA', '2026-02-20', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-171-Rao9r', 'pending', '2026-02-23', 'Servicio', 'LUNES 5PM LLAMAR', '2026-02-21 02:52:00', '2026-03-25 14:48:21', NULL),
(172, 1, 'ACOSTA MARTINEZ RUBEN', 'ACOSTA MARTINEZ RUBEN', '1070144302', '913503579', NULL, 'LIMA', '2026-02-21', 650.00, 0.00, 650.00, 'web-informativa-172-frgo9', 'pending', '2026-02-24', 'Confirmación', 'LLAMAR 3PM', '2026-02-22 01:23:09', '2026-03-25 14:48:21', NULL),
(173, 1, 'DAS', 'DAS', NULL, NULL, NULL, NULL, '2026-02-21', 0.00, 0.00, 0.00, 'da-173-0uGax', 'pending', NULL, NULL, NULL, '2026-02-22 02:04:15', '2026-03-25 14:48:21', NULL),
(174, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-21', 0.00, 0.00, 0.00, 'plugins-174-fuVHQ', 'pending', NULL, NULL, NULL, '2026-02-22 04:39:13', '2026-03-25 14:48:21', NULL),
(175, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', NULL, NULL, NULL, '2026-02-21', 2.00, 0.00, 2.00, 'plugins-175-aSH6R', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 04:39:27', '2026-03-25 14:48:21', NULL);
INSERT INTO `quotations` (`id`, `user_id`, `client_name`, `client_company`, `client_ruc`, `client_phone`, `client_email`, `client_address`, `date`, `subtotal`, `igv`, `total`, `slug`, `status`, `response_date`, `follow_up_message`, `follow_up_note`, `created_at`, `updated_at`, `deleted_at`) VALUES
(176, 1, '213', '213', NULL, '123', NULL, NULL, '2026-02-21', 1.00, 0.00, 1.00, 'libro-de-reclamaciones-176-htfnC', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 04:42:22', '2026-03-25 14:48:21', NULL),
(177, 1, 'INKA POWER PERU ADVENTURE EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'INKA POWER PERU ADVENTURE EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20603605901', '963118503', NULL, 'CUSCO', '2026-02-22', 180.00, 0.00, 180.00, 'libro-de-reclamaciones-177-T1Nyj', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 05:34:46', '2026-03-25 14:48:21', NULL),
(178, 1, 'ILLA KUNTUR TRAVEL S.A.C.', 'ILLA KUNTUR TRAVEL S.A.C.', '20609243717', '925393116', NULL, 'CUSCO', '2026-02-22', 180.00, 0.00, 180.00, 'libro-de-reclamaciones-178-geHje', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 05:39:26', '2026-03-25 14:48:21', NULL),
(179, 1, 'TOURS.DESPEGAR TRAVEL E.I.R.L.', 'TOURS.DESPEGAR TRAVEL E.I.R.L.', '20612846732', '925393116', NULL, 'MADRE DE DIOS - TAMBOPATA - INAMBARI', '2026-02-22', 180.00, 0.00, 180.00, NULL, 'pending', NULL, NULL, NULL, '2026-02-22 05:48:07', '2026-02-22 05:49:45', '2026-02-22 05:49:45'),
(180, 1, 'TOURS.DESPEGAR TRAVEL E.I.R.L.', 'TOURS.DESPEGAR TRAVEL E.I.R.L.', '20612846732', '951282425', NULL, 'MADRE DE DIOS - TAMBOPATA - INAMBARI', '2026-02-22', 180.00, 0.00, 180.00, 'libro-de-reclamaciones-180-Nf5RD', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 05:49:16', '2026-03-25 14:48:21', NULL),
(181, 1, 'Peru Outdoor Travel', 'Peru Outdoor Travel', NULL, '943722688', NULL, NULL, '2026-02-22', 760.00, 0.00, 760.00, 'restructuracion-e-commerce-181-jo9oL', 'pending', NULL, 'Confirmación', NULL, '2026-02-22 05:57:23', '2026-03-25 14:48:21', NULL),
(182, 1, 'GALLEGOS PERALTA GIANCARLO', 'GALLEGOS PERALTA GIANCARLO', '10402200966', '984909859', NULL, 'CUSCO', '2026-02-22', 1500.00, 0.00, 1500.00, 'restructuracion-e-commerce-182-sdA9q', 'in_process', NULL, 'Confirmación', NULL, '2026-02-23 03:57:44', '2026-03-25 14:48:21', NULL),
(183, 1, 'GALLEGOS PERALTA GIANCARLO', 'GALLEGOS PERALTA GIANCARLO', '10402200966', '984909859', NULL, 'CUSCO', '2026-02-22', 1500.00, 0.00, 1500.00, 'restructuracion-e-commerce-183-TY0Ru', 'in_process', NULL, 'Confirmación', NULL, '2026-02-23 04:09:35', '2026-03-25 14:48:21', NULL),
(184, 1, 'FIORI\'S HOSTAL SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA - FIORI\'S HOSTAL S.R.L.', 'FIORI\'S HOSTAL SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA - FIORI\'S HOSTAL S.R.L.', '20564004350916694175', '916694175', NULL, 'AV. 25 DE JULIO NRO. E-12 (ALTURA PAREDERO DE STAREX PARQUE BANDERA) CUSCO - LA CONVENCION - SANTA ANA', '2026-02-23', 650.00, 0.00, 650.00, 'web-informativa-184-47JdL', 'pending', NULL, 'Confirmación', NULL, '2026-02-23 19:16:26', '2026-03-25 14:48:21', NULL),
(185, 1, 'HUAMANCCARI FLOREZ FIORELLA', 'HUAMANCCARI FLOREZ FIORELLA', '10447425331', '984263781', NULL, 'CUSCO', '2026-02-23', 650.00, 0.00, 650.00, 'restructuracion-e-commerce-185-7xa7F', 'pending', '2026-03-02', 'Confirmación', 'LLAMAR LUNES 2 ROLANDO 10:00 am', '2026-02-23 22:34:37', '2026-03-25 14:48:21', NULL),
(186, 1, 'AQUINO HUAMANJULCA LUCIA', 'AQUINO HUAMANJULCA LUCIA', '10335880191', '941970301', NULL, 'SAPOSOA - TARAPOTO - SAN MARTÍN', '2026-02-23', 650.00, 0.00, 650.00, 'web-e-commerce-186-MeGQU', 'in_process', '2026-03-02', 'Servicio', 'LLAMAR EN LA TARDE RESPUIESTA 3 PM', '2026-02-24 01:06:30', '2026-03-25 14:48:21', NULL),
(187, 1, 'ANGLES WITHER NICOLLE', 'ANGLES WITHER NICOLLE', '10772937399', '962911994', NULL, 'LIMA', '2026-02-23', 650.00, 0.00, 650.00, 'web-informativa-187-12JVg', 'pending', NULL, 'Servicio', NULL, '2026-02-24 02:43:25', '2026-03-25 14:48:21', NULL),
(188, 1, 'LA INDUSTRIA GRAFICA ASOCIADOS E.I.R.L.', 'LA INDUSTRIA GRAFICA ASOCIADOS E.I.R.L.', '20604542228', '965718300', NULL, 'CAL.2 DE MAYO NRO. 341 INT. A URB. HOGAR POLICIAL ZONA 3 LIMA - LIMA - VILLA MARIA DEL TRIUNFO', '2026-02-23', 850.00, 0.00, 850.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-02-24 03:29:18', '2026-02-27 13:11:52', '2026-02-27 13:11:52'),
(189, 1, 'PEREZ AGUIRRE LUIS ALFREDO', 'PEREZ AGUIRRE LUIS ALFREDO', '10801999145', '966578775', NULL, 'HUAROCHIRI - LIMA', '2026-02-23', 750.00, 0.00, 750.00, 'web-e-commerce-189-4SRhL', 'pending', NULL, 'Servicio', NULL, '2026-02-24 03:31:30', '2026-03-25 14:48:21', NULL),
(190, 1, 'MAYANGA MOGOLLON JHONN RONALD', 'MAYANGA MOGOLLON JHONN RONALD', '10430704449', '918477719', NULL, NULL, '2026-02-24', 970.00, 0.00, 970.00, 'pagina-web-1-190-ESFGZ', 'pending', NULL, 'Confirmación', NULL, '2026-02-24 20:42:33', '2026-03-25 14:48:21', NULL),
(191, 1, 'CONSTRUCTORA DICASA PERU S.A.C.', 'CONSTRUCTORA DICASA PERU S.A.C.', '20604703817', '957629229', NULL, NULL, '2026-02-24', 900.00, 0.00, 900.00, 'web-informativa-191-rjFZF', 'in_process', '2026-02-25', 'Servicio', 'LLAMAR MAÑANA 3 PM', '2026-02-24 23:00:20', '2026-03-25 14:48:21', NULL),
(192, 1, 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', '20602989241', '974279253', NULL, 'AV. BAJA NRO. 319 (ESQUINA CON CALLE BAYONETA C1P CREMA) CUSCO - CUSCO - CUSCO', '2026-02-24', 750.00, 0.00, 750.00, 'web-e-commerce-192-9yTBW', 'pending', NULL, 'Servicio', NULL, '2026-02-24 23:10:18', '2026-03-25 14:48:21', NULL),
(193, 1, 'GEONET IMPORT S.A.C.', 'GEONET IMPORT S.A.C.', '20611926147', '977575171', NULL, 'CAL.MERCADERES NRO. 368 DPTO. 301 LIMA - LIMA - SANTIAGO DE SURCO', '2026-02-24', 550.00, 0.00, 550.00, 'restructuracion-basica-193-rOaiL', 'confirmed', NULL, 'Confirmación', NULL, '2026-02-24 23:18:46', '2026-03-25 14:48:21', NULL),
(194, 1, 'INVERSIONES HEROICAR S.A.C.', 'INVERSIONES HEROICAR S.A.C.', '20609744481', '991140914', NULL, 'CAL.TALARA MZA. A LOTE. 18 URB. SAN ISIDRO TACNA - TACNA - TACNA', '2026-02-24', 550.00, 0.00, 550.00, 'restructuracion-basica-194-pFszr', 'pending', NULL, 'Confirmación', NULL, '2026-02-24 23:21:28', '2026-03-25 14:48:21', NULL),
(195, 1, 'INGENIERIA & CONSTRUCCIONES COBSA PERU S.A.C.', 'INGENIERIA & CONSTRUCCIONES COBSA PERU S.A.C.', '20609570289', '947840031', NULL, 'JR. ALFONSO UGARTE NRO. 784 CAJAMARCA - HUALGAYOC - BAMBAMARCA', '2026-02-24', 650.00, 0.00, 650.00, 'pagina-web-1-195-b6iZE', 'pending', NULL, 'Servicio', NULL, '2026-02-24 23:36:19', '2026-03-25 14:48:21', NULL),
(196, 1, 'INGENIERIA METALICA Y PERNOS S.A.C.', 'INGENIERIA METALICA Y PERNOS S.A.C.', '20613634674', '903442110', NULL, 'LIMA', '2026-02-27', 320.00, 0.00, 320.00, 'plugin-yoast-seo-196-Hxy3I', 'pending', NULL, 'Servicio', NULL, '2026-02-27 00:18:57', '2026-03-25 14:48:21', NULL),
(197, 1, 'RESERV CUSCO S.R.L.', 'RESERV CUSCO S.R.L.', '20225802999', '984207793', NULL, NULL, '2026-02-27', 1100.00, 0.00, 1100.00, NULL, 'in_process', NULL, NULL, NULL, '2026-02-27 18:04:24', '2026-03-20 16:28:57', '2026-03-20 16:28:57'),
(198, 1, 'HUAMAN BORDA TONY ALEXANDER', 'HUAMAN BORDA TONY ALEXANDER', '10739401564', '918549263', NULL, NULL, '2026-02-28', 750.00, 0.00, 750.00, 'web-e-commerce-198-GEwVj', 'pending', NULL, 'Confirmación', NULL, '2026-02-28 22:44:50', '2026-03-25 14:48:21', NULL),
(199, 1, 'ZUTA CACHAY NILSON', 'ZUTA CACHAY NILSON', '10758655305', '944324996', NULL, NULL, '2026-03-05', 650.00, 0.00, 650.00, 'web-e-commerce-199-u3CRa', 'pending', NULL, 'Servicio', NULL, '2026-03-05 17:11:51', '2026-03-25 14:48:21', NULL),
(200, 1, 'A & C NETWORKS ENERGY S.A.C.', 'A & C NETWORKS ENERGY S.A.C.', '20603674724', '940126031', NULL, NULL, '2026-03-05', 0.00, 0.00, 0.00, 'web-e-commerce-200-iDPao', 'pending', NULL, NULL, NULL, '2026-03-05 18:06:34', '2026-03-25 14:48:21', NULL),
(201, 1, 'A & C NETWORKS ENERGY S.A.C.', 'A & C NETWORKS ENERGY S.A.C.', '20603674724', '940126031', NULL, NULL, '2026-03-05', 2100.00, 0.00, 2100.00, 'web-e-commerce-201-SgobP', 'pending', NULL, NULL, NULL, '2026-03-05 18:08:16', '2026-03-25 14:48:21', NULL),
(202, 1, 'A & C NETWORKS ENERGY S.A.C.', 'A & C NETWORKS ENERGY S.A.C.', '20603674724', '940126031', NULL, NULL, '2026-03-05', 2100.00, 0.00, 2100.00, 'web-e-commerce-202-SNf5I', 'pending', NULL, 'Servicio', NULL, '2026-03-05 18:08:35', '2026-03-25 14:48:21', NULL),
(203, 1, 'ANDES SOUL TRAVEL S.A.C', 'ANDES SOUL TRAVEL S.A.C', '20615285588', '984646700', NULL, 'CAL.PAVITOS NRO. 445 CENTRO HISTORICO CUSCO - CUSCO', '2026-03-06', 1850.00, 0.00, 1850.00, 'restructuracion-basica-203-cF3EY', 'pending', NULL, 'Servicio', NULL, '2026-03-06 21:32:48', '2026-03-25 14:48:21', NULL),
(204, 1, 'MAYO INGENIERIA Y DESARROLLO S.A.C.', 'MAYO INGENIERIA Y DESARROLLO S.A.C.', '20602843018', '986539451', NULL, 'AV. DEL AIRE NRO. 1015 DPTO. 404 URB. TUPAC AMARU LIMA - LIMA - SAN LUIS', '2026-03-06', 550.00, 0.00, 550.00, 'restructuracion-basica-204-atMGb', 'pending', NULL, 'Servicio', NULL, '2026-03-06 23:28:42', '2026-03-28 12:18:12', '2026-03-28 12:18:12'),
(205, 1, 'G&S COMEX S.A.C.', 'G&S COMEX S.A.C.', '20558253194', '958784863', NULL, 'CAL.JUAN BARCLEAY NRO. 259 URB. PARQUE INDUSTRIAL (MZ. J LOTE 3 SUB LOTE B-1) AREQUIPA - AREQUIPA - AREQUIPA', '2026-03-09', 650.00, 0.00, 650.00, 'restructuracion-basica-205-9sC5p', 'pending', NULL, 'Confirmación', NULL, '2026-03-09 14:47:51', '2026-03-25 14:48:21', NULL),
(206, 1, 'CETPRO JUANJUI', 'CETPRO JUANJUI', '20531285566', '979 467 299', NULL, 'JR. HUALLAGA NRO. 311 SAN MARTIN - MARISCAL CACERES - JUANJUI', '2026-03-09', 850.00, 0.00, 850.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-09 15:29:34', '2026-03-19 23:11:48', '2026-03-19 23:11:48'),
(207, 1, 'SADDSAD', 'SADDSAD', NULL, NULL, NULL, NULL, '2026-03-09', 0.00, 0.00, 0.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-09 16:09:26', '2026-03-16 15:26:46', '2026-03-16 15:26:46'),
(208, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', NULL, NULL, NULL, NULL, '2026-03-09', 1.00, 0.00, 1.00, 'sistema-de-gestion-erp-agv-208-O0Taj', 'pending', NULL, 'Confirmación', NULL, '2026-03-09 16:20:06', '2026-03-25 14:48:21', NULL),
(209, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '20601564999', '943539286', NULL, 'CAL.SANTA CATALINA NRO. 112 AREQUIPA - AREQUIPA - AREQUIPA', '2026-03-09', 2500.00, 0.00, 2500.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-09 16:34:50', '2026-03-19 23:11:31', '2026-03-19 23:11:31'),
(210, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '20601564999', '943539286', NULL, 'CAL.SANTA CATALINA NRO. 112 AREQUIPA - AREQUIPA - AREQUIPA', '2026-03-09', 2500.00, 0.00, 2500.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-09 16:35:04', '2026-03-19 23:11:40', '2026-03-19 23:11:40'),
(211, 1, 'COMERCIAL CHEC IMPORT EXPORT S.A.C', 'COMERCIAL CHEC IMPORT EXPORT S.A.C', '20526618549', '968748989', NULL, 'CAR.LA OBRILLA - TAMBOGRANDE MARGEN IZQUIERDA DEL RIO PIURA KM. 19 CAS. S/N SAN VICENTE MEDIO PIURA (AL COSTADO DE FABRICA LINEA PLASTICA S.A) PIURA - PIURA - CASTILLA', '2026-03-11', 600.00, 0.00, 600.00, 'restructuracion-e-commerce-211-b6MRG', 'pending', NULL, 'Confirmación', NULL, '2026-03-11 15:15:10', '2026-03-25 14:48:21', NULL),
(212, 1, 'CHIROQUE BANCES SEGUNDO CONCEPCION', 'CHIROQUE BANCES SEGUNDO CONCEPCION', '10431369805', '924827408', NULL, NULL, '2026-03-11', 750.00, 0.00, 750.00, 'web-informativa-212-1MOGz', 'pending', NULL, 'Confirmación', NULL, '2026-03-11 17:32:53', '2026-03-25 14:48:22', NULL),
(213, 1, 'LOPEZ SERVICIOS AMBIENTALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'LOPEZ SERVICIOS AMBIENTALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20434806934', '957458086', NULL, 'MZA. M LOTE. 16 URB. MONTEBELLO AREQUIPA - AREQUIPA - CERRO COLORADO', '2026-03-11', 550.00, 0.00, 550.00, 'restructuracion-basica-213-6SeFS', 'pending', NULL, 'Confirmación', NULL, '2026-03-11 18:13:07', '2026-03-25 14:48:22', NULL),
(214, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '10420162583', '970000165', 'vistaopticahyo@gmail.com', 'PUNO - PERÚ', '2026-03-11', 2200.00, 0.00, 2200.00, NULL, 'pending', NULL, 'Confirmación', NULL, '2026-03-11 19:43:32', '2026-03-19 23:00:16', '2026-03-19 23:00:16'),
(215, 1, 'ANDES SOUL TRAVEL S.A.C.', 'ANDES SOUL TRAVEL S.A.C.', '20615285588', '984646700', NULL, 'CAL.PAVITOS NRO. 445 CENTRO HISTORICO CUSCO - CUSCO - CUSCO', '2026-03-11', 650.00, 0.00, 650.00, 'web-e-commerce-215-qMq4V', 'pending', NULL, 'Confirmación', NULL, '2026-03-11 22:44:20', '2026-03-25 14:48:22', NULL),
(216, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20496092300', '992982246', 'iecsolarled@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2026-03-12', 120.00, 0.00, 120.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 00:44:03', '2026-03-13 00:16:46', '2026-03-13 00:16:46'),
(217, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20496092300', '992982246', 'iecsolarled@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2026-03-12', 120.00, 21.60, 141.60, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 00:46:01', '2026-03-13 00:17:12', '2026-03-13 00:17:12'),
(218, 1, 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', 'GEOLOGÍA & INGENIERÍA SANITARIA S.A.C.', '20496092300', '992982246', 'iecsolarled@gmail.com', 'AV. JAVIER PRADO ESTE NRO. 416 URB. JARDINES LIMA - LIMA - SAN ISIDRO', '2026-03-12', 120.00, 0.00, 120.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 00:46:57', '2026-03-13 00:18:06', '2026-03-13 00:18:06'),
(219, 1, 'HUARACANE INGENIERIA Y ECOSISTEMAS S.A.C.S.', 'HUARACANE INGENIERIA Y ECOSISTEMAS S.A.C.S.', '20615545008', '959219805', NULL, 'OTR.LA CUARTILLA NRO. S/N C.P. YACANGO (CERCA A ESTADIO) MOQUEGUA - MARISCAL NIETO - TORATA', '2026-03-12', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 23:32:28', '2026-03-13 00:17:06', '2026-03-13 00:17:06'),
(220, 1, 'HUARACANE INGENIERIA Y ECOSISTEMAS S.A.C.S.', 'HUARACANE INGENIERIA Y ECOSISTEMAS S.A.C.S.', '20615545008', '959219805', NULL, 'OTR.LA CUARTILLA NRO. S/N C.P. YACANGO (CERCA A ESTADIO) MOQUEGUA - MARISCAL NIETO - TORATA', '2026-03-12', 650.00, 0.00, 650.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 23:33:17', '2026-03-13 00:17:18', '2026-03-13 00:17:18'),
(221, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', '9745397236', 'vcimagenpublicidad@gmail.com', 'AREQUIPA', '2026-03-12', 250.00, 0.00, 250.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 23:48:11', '2026-03-13 00:16:59', '2026-03-13 00:16:59'),
(222, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', '9745397236', 'vcimagenpublicidad@gmail.com', 'AREQUIPA', '2026-03-12', 250.00, 0.00, 250.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 23:52:00', '2026-03-13 00:16:54', '2026-03-13 00:16:54'),
(223, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', '998316079', 'vcimagenpublicidad@gmail.com', 'AREQUIPA', '2026-03-12', 250.00, 0.00, 250.00, NULL, 'pending', NULL, NULL, NULL, '2026-03-12 23:52:43', '2026-03-13 00:17:57', '2026-03-13 00:17:57'),
(224, 1, 'NH MANIOBRAS & EQUIPOS PERU S.A.C.', 'NH MANIOBRAS & EQUIPOS PERU S.A.C.', '20608954148', '965873104', NULL, 'AV. CHANCHAMAYO NRO. 1023 BAR. SAN JOSE CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-03-16', 550.00, 0.00, 550.00, 'restructuracion-e-commerce-224-DQ4QD', 'pending', NULL, 'Confirmación', NULL, '2026-03-16 22:03:42', '2026-03-28 12:17:34', NULL),
(225, 1, 'RIVERA JIMENEZ ABELARDO', 'RIVERA JIMENEZ ABELARDO', '10031237501', '988304491', NULL, NULL, '2026-03-17', 650.00, 0.00, 650.00, 'web-e-commerce-225-pJzjA', 'pending', NULL, 'Confirmación', NULL, '2026-03-17 17:14:13', '2026-03-25 14:48:22', NULL),
(226, 1, 'EL IMAN F & M INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'EL IMAN F & M INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20603758561', '925317906', NULL, 'CAR.FERNANDO BELAUNDE TERRY KM. 71 (CERCA A LA I.E JOSE CARLOS MARIATEGUI) SAN MARTIN - PICOTA - SAN HILARION', '2026-03-17', 650.00, 0.00, 650.00, 'web-e-commerce-226-wprzh', 'pending', NULL, 'Confirmación', NULL, '2026-03-17 22:19:14', '2026-03-25 14:48:22', NULL),
(227, 1, 'EL IMAN F & M INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'EL IMAN F & M INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20603758561', '986160490', NULL, 'CAR.FERNANDO BELAUNDE TERRY KM. 71 (CERCA A LA I.E JOSE CARLOS MARIATEGUI) SAN MARTIN - PICOTA - SAN HILARION', '2026-03-17', 650.00, 0.00, 650.00, 'web-e-commerce-227-jPGQI', 'pending', NULL, 'Confirmación', NULL, '2026-03-17 22:21:03', '2026-03-25 14:48:22', NULL),
(228, 1, 'SERVICIOS GENERALES EL TIO S.R.L.', 'SERVICIOS GENERALES EL TIO S.R.L.', '20601114195', '949558575', NULL, 'JR. ELADIO TAPULLIMA C-01 NRO. S/N SAN MARTIN - EL DORADO - SAN JOSE DE SISA', '2026-03-17', 650.00, 0.00, 650.00, 'web-e-commerce-228-WMt2b', 'pending', NULL, 'Confirmación', NULL, '2026-03-17 22:24:47', '2026-03-25 14:48:22', NULL),
(229, 1, 'HOTEL ADRIA\'N EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'HOTEL ADRIA\'N EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20487865371', '970835983', NULL, 'AV. CHACHAPOYAS NRO. 2212 AMAZONAS - UTCUBAMBA - BAGUA GRANDE', '2026-03-17', 750.00, 0.00, 750.00, 'web-e-commerce-229-hbNoj', 'pending', NULL, 'Confirmación', NULL, '2026-03-17 23:39:36', '2026-03-25 14:48:22', NULL),
(230, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-03-17', 450.00, 81.00, 531.00, 'web-e-commerce-230-ezpzk', 'pending', NULL, 'Confirmación', NULL, '2026-03-18 01:18:34', '2026-03-25 14:48:22', NULL),
(231, 1, 'J & J QUIMICOS INDUSTRIALES S.A.C.', 'J & J QUIMICOS INDUSTRIALES S.A.C.', '20608318519', '933178421', NULL, 'NRO. 504 A.V. AGRUP SEÑOR DE LA SOLEDAD (A 6CDR. DE LAS TRES RUEDAS) LIMA - LIMA - PUENTE PIEDRA', '2026-03-19', 750.00, 0.00, 750.00, 'web-e-commerce-231-uMTkT', 'pending', NULL, 'Confirmación', NULL, '2026-03-19 20:31:33', '2026-03-25 14:48:22', NULL),
(232, 1, 'GO STUDIO ARQUITECTURA Y DISEÑO SOCIEDAD ANONIMA CERRADA', 'GO STUDIO ARQUITECTURA Y DISEÑO SOCIEDAD ANONIMA CERRADA', '20434831378', NULL, NULL, 'MZA. C LOTE. 9 URB. JUAN EL BUENO (2DO PISO ESPALDAS PARQUE DEL TREN) AREQUIPA - AREQUIPA - AREQUIPA', '2026-03-23', 760.00, 0.00, 760.00, 'web-informativa-232-3qZns', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 15:27:36', '2026-03-25 14:48:22', NULL),
(233, 1, 'GO STUDIO ARQUITECTURA Y DISEÑO SOCIEDAD ANONIMA CERRADA', 'GO STUDIO ARQUITECTURA Y DISEÑO SOCIEDAD ANONIMA CERRADA', '20434831378', '959776633', NULL, 'MZA. C LOTE. 9 URB. JUAN EL BUENO (2DO PISO ESPALDAS PARQUE DEL TREN) AREQUIPA - AREQUIPA - AREQUIPA', '2026-03-23', 760.00, 0.00, 760.00, 'web-informativa-233-BUUqE', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 15:27:55', '2026-03-25 14:48:22', NULL),
(234, 1, 'EMPRESA INVERSIONES WG QUISHUAR S.A.', 'EMPRESA INVERSIONES WG QUISHUAR S.A.', '20453733981', '976396048', NULL, 'CAL.CA PASTAZA NRO. 657 URB. CA PASTAZA 657 -A-103B LIMA - LIMA - BREÑA', '2026-03-23', 650.00, 0.00, 650.00, 'web-informativa-234-uEePA', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 17:00:17', '2026-03-25 14:48:22', NULL),
(235, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', '10073983261', '9745397236', 'vcimagenpublicidad@gmail.com', 'AREQUIPA', '2026-03-23', 0.00, 0.00, 0.00, 'hosting-empresarial-235-MbLp3', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 17:01:10', '2026-03-25 14:48:22', NULL),
(236, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '10420162583', '970000165', NULL, 'LIMA', '2026-03-23', 1109.00, 0.00, 1109.00, 'restructuracion-basica-236-q6O3s', 'pending', NULL, NULL, NULL, '2026-03-23 17:22:13', '2026-03-25 14:48:22', NULL),
(237, 1, 'DEL SOLAR TRA', 'DEL SOLAR TRA', '10420162583', '970000165', 'vistaopticahyo@gmail.com', 'LIMA', '2026-03-23', 877.00, 0.00, 877.00, 'libro-de-reclamaciones-237-t2EJW', 'pending', NULL, NULL, NULL, '2026-03-23 17:32:57', '2026-03-25 14:48:22', NULL),
(238, 1, 'HUAMANI MORENO BETZABE MARYCRUZ', 'HUAMANI MORENO BETZABE MARYCRUZ', '10706698570', '943359101', NULL, 'SONDOR', '2026-03-23', 650.00, 0.00, 650.00, 'web-informativa-238-Gy4SD', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 21:53:52', '2026-03-28 12:16:28', NULL),
(239, 1, 'CORPORACION LAS INDUSTRIAS J & S DIAZ E.I.R.L.', 'CORPORACION LAS INDUSTRIAS J & S DIAZ E.I.R.L.', '20607962899', '980057385', NULL, 'JR. LIBERTAD NRO. SN URB. CENTRO DE HUARI (CENTRO DE HUARI) ANCASH - HUARI - HUARI', '2026-03-23', 650.00, 0.00, 650.00, 'web-informativa-239-sBFtJ', 'pending', NULL, NULL, NULL, '2026-03-23 23:00:20', '2026-03-25 14:48:22', NULL),
(240, 1, 'TERRA CONSUL JC E.I.R.L.', 'TERRA CONSUL JC E.I.R.L.', '20612139556', '927887005', NULL, NULL, '2026-03-23', 650.00, 0.00, 650.00, 'web-informativa-240-wiNJN', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 23:03:33', '2026-04-06 15:41:02', '2026-04-06 15:41:02'),
(241, 1, 'VASQUEZ SILVA LYNDA RUBY AMY', 'VASQUEZ SILVA LYNDA RUBY AMY', '10751566412', '920557806', NULL, 'CHIMBOTE', '2026-03-23', 650.00, 0.00, 650.00, 'web-informativa-241-TfLCk', 'pending', NULL, 'Confirmación', NULL, '2026-03-23 23:12:36', '2026-03-25 14:48:22', NULL),
(242, 1, 'ELECTROTECH DATA S.A.C.', 'ELECTROTECH DATA S.A.C.', '20531680350', '976290092', NULL, 'MZA. G LOTE. 24 URB. NICOLAS GARATEA (FRENTE A MERCADO SANTA ROSA) ANCASH - SANTA - NUEVO CHIMBOTE', '2026-03-24', 650.00, 0.00, 650.00, 'web-informativa-242-ISvLO', 'pending', NULL, 'Confirmación', NULL, '2026-03-24 01:19:57', '2026-05-20 13:51:52', '2026-05-20 13:51:52'),
(243, 1, 'FARMACIA BAMBAMARCA EIRL', 'FARMACIA BAMBAMARCA EIRL', NULL, '948924953', NULL, 'CAL.ALFONSO UGARTE NRO. 390 CAJAMARCA - HUALGAYOC - BAMBAMARCA', '2026-03-24', 1800.00, 0.00, 1800.00, 'web-e-commerce-243-eSfTM', 'pending', NULL, 'Confirmación', NULL, '2026-03-24 16:55:39', '2026-03-28 12:15:00', NULL),
(244, 1, 'COLEG DE INGENIER DEL PERU CONS DEPART I', 'COLEG DE INGENIER DEL PERU CONS DEPART I', '20228051854', '950888540', NULL, 'CAL.LOS NARDOS NRO. 141 INT. 155 URB. SAN ISIDRO (Y 169) ICA - ICA - ICA', '2026-03-24', 1200.00, 0.00, 1200.00, 'web-aula-virtual-244-xiJUG', 'pending', NULL, 'Confirmación', NULL, '2026-03-24 20:27:25', '2026-04-09 20:08:58', NULL),
(245, 1, 'GEOSOIL LABORATORIO DE MECANICA DE SUELOS SOCIEDAD ANONIMA CERRADA', 'GEOSOIL LABORATORIO DE MECANICA DE SUELOS SOCIEDAD ANONIMA CERRADA', '20606923555', '952425117', NULL, 'AV. COSTANERA MZA. B LOTE. 2 VALLECITO (5TO PARADERO DE TTIO POR LA COSTANERA) CUSCO - CUSCO - WANCHAQ', '2026-03-24', 650.00, 0.00, 650.00, 'web-informativa-245-UO064', 'pending', NULL, 'Confirmación', NULL, '2026-03-24 21:01:15', '2026-03-28 12:13:41', NULL),
(246, 1, 'CERAMICA RAMOS K\'INTUS - RAMOS CANDIA SERGIO', 'CERAMICA RAMOS K\'INTUS - RAMOS CANDIA SERGIO', '10238555693', '984142275', NULL, NULL, '2026-03-24', 1200.00, 0.00, 1200.00, 'web-e-commerce-246-3xTam', 'pending', NULL, 'Confirmación', NULL, '2026-03-24 21:54:24', '2026-04-06 15:39:01', '2026-04-06 15:39:01'),
(247, 1, 'INVERSIONES POMA & VIRGEN DE COCHARCAS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'INVERSIONES POMA & VIRGEN DE COCHARCAS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20610350322', '972249110', NULL, 'AV. SAN MARTIN NRO. SN URB. OXAPAMPA PASCO - OXAPAMPA - OXAPAMPA', '2026-03-25', 750.00, 0.00, 750.00, 'web-e-commerce-247-MWDQq', 'pending', NULL, 'Confirmación', NULL, '2026-03-25 14:32:42', '2026-03-28 12:01:41', NULL),
(248, 1, 'EFFIO FUENTES JOSE CARLOS', 'EFFIO FUENTES JOSE CARLOS', '10168025896', '985149257', NULL, 'www.estructurasmetalicascolocho.com', '2026-03-25', 650.00, 0.00, 650.00, 'servicio-248-4YBzJ', 'in_process', NULL, NULL, 'LLAMAR LÑUNES 11:00 AM', '2026-03-25 16:12:45', '2026-03-25 16:15:17', NULL),
(249, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '10420162583', NULL, NULL, NULL, '2026-03-25', 0.00, 0.00, 0.00, 'servicio-249-UvJw7', 'pending', NULL, NULL, NULL, '2026-03-25 16:14:30', '2026-03-28 12:01:14', '2026-03-28 12:01:14'),
(250, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '10420162583', '943539286', NULL, NULL, '2026-03-25', 0.00, 0.00, 0.00, 'servicio-250-9nu6C', 'pending', NULL, NULL, NULL, '2026-03-25 16:14:42', '2026-03-28 12:01:08', '2026-03-28 12:01:08'),
(251, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', NULL, '9745397236', NULL, NULL, '2026-03-25', 0.00, 0.00, 0.00, 'servicio-251-siyxp', 'pending', NULL, NULL, NULL, '2026-03-25 16:21:48', '2026-03-26 15:55:01', '2026-03-26 15:55:01'),
(252, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', NULL, '9745397236', NULL, NULL, '2026-03-25', 0.00, 0.00, 0.00, 'servicio-252-G0PPi', 'pending', NULL, NULL, NULL, '2026-03-25 16:29:04', '2026-03-26 15:54:56', '2026-03-26 15:54:56'),
(253, 1, 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', 'GONZALES DEL VALLE RIVAS NANCY ROSARIO', NULL, '9745397236', NULL, NULL, '2026-03-25', 0.00, 0.00, 0.00, 'servicio-253-HMUXQ', 'pending', NULL, NULL, NULL, '2026-03-25 16:35:38', '2026-03-26 15:54:51', '2026-03-26 15:54:51'),
(254, 1, 'HUARY VILCA', 'HUARY VILCA', NULL, '901650124', NULL, 'AYACUCHO', '2026-03-25', 2200.00, 0.00, 2200.00, 'servicio-254-GCm9e', 'in_process', NULL, NULL, 'LLAMAR MIERCOLES SIGUIENTE SEMANA', '2026-03-25 21:34:29', '2026-03-25 21:37:29', NULL),
(255, 1, 'RAMOS GUTIERREZ VICTOR RAUL', 'RAMOS GUTIERREZ VICTOR RAUL', '10430988765', '966010134', NULL, 'AYACUCHO', '2026-03-26', 650.00, 0.00, 650.00, 'servicio-255-IrfMG', 'completed', NULL, NULL, 'llamar hoy 26 a las 5pm', '2026-03-26 15:34:44', '2026-03-30 14:44:12', '2026-03-30 14:44:12'),
(256, 1, 'MARCO BAEZ', 'MARCO BAEZ', NULL, '972459616', NULL, 'CUSCO', '2026-03-27', 650.00, 0.00, 650.00, 'servicio-256-KervF', 'pending', NULL, NULL, NULL, '2026-03-27 15:40:43', '2026-03-27 15:40:43', NULL),
(257, 1, 'IMPORTACIONES JAELUX LATAM E.I.R.L.', 'IMPORTACIONES JAELUX LATAM E.I.R.L.', '20608876465', '960682471', NULL, 'AV. REPUBLICA DE ARGENTINA NRO. 299E URB. LIMA INDUSTRIAL (CENTRO COMERCIAL NICOLINI) LIMA - LIMA - LIMA', '2026-03-30', 550.00, 0.00, 550.00, 'servicio-257-17EVG', 'pending', NULL, NULL, NULL, '2026-03-30 14:43:48', '2026-03-30 14:43:48', NULL),
(258, 1, 'RAYMUNDO SAAVEDRA CRISTHIAN MARTIN', 'RAYMUNDO SAAVEDRA CRISTHIAN MARTIN', '10479630424', '940 823 228', NULL, NULL, '2026-03-30', 650.00, 0.00, 650.00, 'servicio-258-c2CGw', 'pending', NULL, 'Confirmación', NULL, '2026-03-30 22:11:54', '2026-03-30 23:58:28', NULL),
(259, 1, 'CERRO JESUS S.R.L.', 'CERRO JESUS S.R.L.', '20491800128', '970580500', NULL, 'CAL.LOS ALISOS NRO. 158 URB. SANTA ROSA (PISO 2) CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-03-31', 650.00, 0.00, 650.00, 'servicio-259-hp9s3', 'pending', NULL, 'Confirmación', NULL, '2026-03-31 15:12:01', '2026-04-06 15:45:58', NULL),
(260, 1, 'COPPER SECHURA SOCIEDAD ANONIMA CERRADA', 'COPPER SECHURA SOCIEDAD ANONIMA CERRADA', '20609177811', '924844485', NULL, 'MZA. B LOTE. 23 A.H. LOS JARDINES SUR ESTE PIURA - SECHURA - SECHURA', '2026-03-31', 550.00, 0.00, 550.00, 'servicio-260-0hnak', 'pending', NULL, 'Confirmación', NULL, '2026-03-31 15:35:51', '2026-04-06 15:46:24', NULL),
(261, 1, 'INVERSIONES GRASEL S.A.C.', 'INVERSIONES GRASEL S.A.C.', '20603374321', '998445481', NULL, 'JR. ITALIA NRO. 1715 URB. SAN PABLO LIMA - LIMA - LA VICTORIA', '2026-04-01', 550.00, 0.00, 550.00, 'servicio-261-Z4YcW', 'pending', NULL, 'Confirmación', NULL, '2026-04-01 17:42:35', '2026-05-20 13:50:49', '2026-05-20 13:50:49'),
(262, 1, 'NEONHOUSELED S.A.C.', 'NEONHOUSELED S.A.C.', '20492552250', '936 910 425', NULL, 'JR. PARURO NRO. 1401 INT. 130S (CENTRO COMERCIAL SHOPIN CENTER) LIMA - LIMA - LIMA', '2026-04-02', 550.00, 0.00, 550.00, 'servicio-262-tbBee', 'pending', NULL, 'Confirmación', NULL, '2026-04-02 20:18:22', '2026-04-06 15:47:12', NULL),
(263, 1, 'ASDAS', 'ASDAS', NULL, NULL, NULL, NULL, '2026-04-05', 0.00, 0.00, 0.00, 'servicio-263-z4Cnk', 'pending', NULL, 'Confirmación', NULL, '2026-04-05 00:10:43', '2026-04-06 15:47:48', '2026-04-06 15:47:48'),
(264, 1, 'ACTIO CONTRA INCENDIO S.A.C.', 'ACTIO CONTRA INCENDIO S.A.C.', '20612901032', '937198324', NULL, 'CAL.CERRO BELLO MZA. G1 LOTE. 21 URB. URBANIZACION AMPLIACION SAN IGNACIO DE LOYOLA LIMA - LIMA - SANTIAGO DE SURCO', '2026-04-06', 750.00, 0.00, 750.00, 'servicio-264-LGCeI', 'pending', NULL, NULL, NULL, '2026-04-06 16:26:37', '2026-04-06 16:26:37', NULL),
(265, 1, 'ACTIO CONTRA INCENDIO S.A.C.', 'ACTIO CONTRA INCENDIO S.A.C.', '20612901032', '937198324', NULL, 'CAL.CERRO BELLO MZA. G1 LOTE. 21 URB. URBANIZACION AMPLIACION SAN IGNACIO DE LOYOLA LIMA - LIMA - SANTIAGO DE SURCO', '2026-04-06', 550.00, 0.00, 550.00, 'servicio-265-L4ZjA', 'completed', NULL, NULL, NULL, '2026-04-06 16:31:28', '2026-04-08 01:06:34', NULL),
(266, 1, 'QINCHA ARQUITECTURA S.A.C.', 'QINCHA ARQUITECTURA S.A.C.', '20606358068', '975708776', NULL, 'CAL.LAS ACACIAS NRO. 171 URB. LAS LOMAS DE MONTERRICO LIMA - LIMA - SANTIAGO DE SURCO', '2026-04-07', 600.00, 0.00, 600.00, 'servicio-266-oPxp6', 'confirmed', NULL, NULL, NULL, '2026-04-07 14:22:55', '2026-04-08 00:41:46', NULL),
(267, 1, 'DON MACO - ARRAZOLA PARADA GRACIELA', 'DON MACO - ARRAZOLA PARADA GRACIELA', '15602515297', '987861022', NULL, 'TRUJILLO - SIMBAL', '2026-04-07', 650.00, 0.00, 650.00, 'servicio-267-3vegm', 'confirmed', NULL, NULL, NULL, '2026-04-07 16:06:30', '2026-04-08 00:41:41', NULL),
(268, 1, 'dsada', 'dsada', NULL, NULL, NULL, NULL, '2026-04-07', 0.00, 0.00, 0.00, 'servicio-268-U215y', 'pending', NULL, NULL, NULL, '2026-04-07 16:29:57', '2026-04-07 16:29:57', NULL),
(269, 1, 'FERREKASA COMERCIAL E.I.R.L.', 'FERREKASA COMERCIAL E.I.R.L.', '20607945013', '947316144', NULL, 'AV. TOMS MARSANO 1439 NRO. 1439 OTR. TOMAS MARSANO 1439 LIMA - LIMA - SURQUILLO', '2026-04-07', 700.00, 0.00, 700.00, 'servicio-269-KPmrA', 'in_process', NULL, 'Confirmación', NULL, '2026-04-07 16:32:36', '2026-05-04 13:34:38', NULL),
(270, 1, 'CASTAÑEDA BENGOLEA MARLENY', 'CASTAÑEDA BENGOLEA MARLENY', '10432394625', '974286762', NULL, 'Tacna', '2026-04-07', 700.00, 0.00, 700.00, 'servicio-270-jG4vf', 'pending', NULL, 'Confirmación', NULL, '2026-04-07 17:58:01', '2026-05-04 13:35:53', NULL),
(271, 1, 'MENDIOLA LAZO RAUL MARTIN', 'MENDIOLA LAZO RAUL MARTIN', '10104268051', '965618277', NULL, NULL, '2026-04-07', 650.00, 0.00, 650.00, 'servicio-271-Syp5M', 'pending', NULL, NULL, NULL, '2026-04-07 20:27:56', '2026-04-07 20:27:56', NULL),
(272, 1, 'INVERSIONES HEROICAR S.A.C.', 'INVERSIONES HEROICAR S.A.C.', '20609744481', '992387702', NULL, 'CAL.TALARA MZA. A LOTE. 18 URB. SAN ISIDRO TACNA - TACNA - TACNA', '2026-04-07', 700.00, 0.00, 700.00, 'servicio-272-tzcwt', 'pending', NULL, NULL, NULL, '2026-04-07 20:50:52', '2026-04-07 20:50:52', NULL),
(273, 1, 'OZONOMEDICA S.A.C', 'OZONOMEDICA S.A.C', '20535746452', '940303342', NULL, 'AV. LOS CONSTRUCTORES NRO. 701 URB. LAS ACACIAS DE MONTERRICO LIMA - LIMA - LA MOLINA', '2026-04-07', 600.00, 0.00, 600.00, 'servicio-273-OLOPW', 'completed', NULL, NULL, 'JUEVES LLAMAR A LAS 6PM', '2026-04-07 23:01:33', '2026-04-27 19:58:19', NULL),
(274, 1, 'SCHEMIN PERU S.A', 'SCHEMIN PERU S.A', '20537601559', '998157417', NULL, 'CAL.CASAPALCA NRO. 1654 URB. CHACRA RIOS NORTE LIMA - LIMA - LIMA', '2026-04-09', 650.00, 0.00, 650.00, 'servicio-274-5Ssyt', 'pending', NULL, 'Confirmación', NULL, '2026-04-09 16:21:53', '2026-05-04 13:38:40', NULL),
(275, 1, 'TOVAR OBREGON MICHAEL PEDRO', 'TOVAR OBREGON MICHAEL PEDRO', '10423691331', '999991795', NULL, NULL, '2026-04-09', 650.00, 0.00, 650.00, 'servicio-275-teZq6', 'pending', NULL, 'Confirmación', NULL, '2026-04-09 16:39:55', '2026-04-14 20:56:55', NULL),
(276, 1, 'RODRIGUEZ FERNANDEZ ROYNER DIONEL', 'RODRIGUEZ FERNANDEZ ROYNER DIONEL', '10721837811', '948793154', NULL, NULL, '2026-04-09', 600.00, 0.00, 600.00, 'servicio-276-o5lAn', 'pending', NULL, 'Confirmación', NULL, '2026-04-09 18:07:36', '2026-04-15 12:50:09', NULL),
(277, 1, 'MULTISERVICIOS HANKROM SAC', 'MULTISERVICIOS HANKROM SAC', '20613442899', '931953760', NULL, 'MZA. C LOTE. 5 URB. HUALCARA LIMA - CAÑETE - SAN VICENTE DE CAÑETE', '2026-04-09', 750.00, 0.00, 750.00, 'servicio-277-U0z3g', 'pending', NULL, 'Confirmación', NULL, '2026-04-09 20:58:06', '2026-05-20 13:48:56', '2026-05-20 13:48:56'),
(278, 1, 'GB TECNOLOGIA VERDE E.I.R.L.', 'GB TECNOLOGIA VERDE E.I.R.L.', '20614249111', '928179294', NULL, 'JR. ALEGRIA ARIAS DE MOREY NRO. 151 BAR. BARRIO CERCADO (AL COSTADO DE WESTER UNION) SAN MARTIN - SAN MARTIN - TARAPOTO', '2026-04-09', 650.00, 0.00, 650.00, 'servicio-278-u5yw1', 'pending', NULL, 'Confirmación', NULL, '2026-04-09 22:25:54', '2026-05-20 13:46:26', '2026-05-20 13:46:26'),
(279, 1, 'CONSORCIO FERRETERO VASQUEZ S.A.C.', 'CONSORCIO FERRETERO VASQUEZ S.A.C.', '20529451190', NULL, NULL, 'MZA. I LOTE. 5 SEC. 2 GRUPO 24-A LIMA - LIMA - VILLA EL SALVADOR', '2026-04-10', 750.00, 0.00, 750.00, 'servicio-279-1LAGJ', 'pending', NULL, NULL, NULL, '2026-04-10 14:42:29', '2026-04-10 14:42:29', NULL),
(280, 1, 'CONSORCIO FERRETERO VASQUEZ S.A.C.', 'CONSORCIO FERRETERO VASQUEZ S.A.C.', '20529451190', '913828396', NULL, 'MZA. I LOTE. 5 SEC. 2 GRUPO 24-A LIMA - LIMA - VILLA EL SALVADOR', '2026-04-10', 750.00, 0.00, 750.00, 'servicio-280-ZI2qs', 'pending', NULL, NULL, NULL, '2026-04-10 14:43:03', '2026-04-10 14:43:03', NULL),
(281, 1, 'CONSORCIO FERRETERO VASQUEZ S.A.C.', 'CONSORCIO FERRETERO VASQUEZ S.A.C.', '20529451190', '913828396', NULL, 'MZA. I LOTE. 5 SEC. 2 GRUPO 24-A (CERCA AL HOSPITAL) LIMA - LIMA - VILLA EL SALVADOR', '2026-04-10', 0.00, 0.00, 0.00, 'servicio-281-f3jKp', 'pending', NULL, NULL, NULL, '2026-04-10 17:14:50', '2026-04-10 17:14:50', NULL),
(282, 1, 'CONSORCIO FERRETERO VASQUEZ S.A.C.', 'CONSORCIO FERRETERO VASQUEZ S.A.C.', '20529451190', '913828396', NULL, 'MZA. I LOTE. 5 SEC. 2 GRUPO 24-A (CERCA AL HOSPITAL) LIMA - LIMA - VILLA EL SALVADOR', '2026-04-10', 250.00, 0.00, 250.00, 'servicio-282-mbE4X', 'completed', NULL, NULL, NULL, '2026-04-10 17:15:10', '2026-04-16 20:04:52', NULL),
(283, 1, 'GEOJAVAR INGENIEROS E.I.R.L.', 'GEOJAVAR INGENIEROS E.I.R.L.', '20570537718', '913828396', NULL, 'AV. INDUSTRIAL NRO. 862 URB. MOLLEPAMPA BAJA CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-04-10', 250.00, 0.00, 250.00, 'servicio-283-lixC5', 'completed', NULL, NULL, NULL, '2026-04-10 17:17:57', '2026-04-29 21:37:24', NULL),
(284, 1, 'GEOJAVAR INGENIEROS E.I.R.L.', 'GEOJAVAR INGENIEROS E.I.R.L.', '20570537718', '913828396', NULL, 'AV. INDUSTRIAL NRO. 862 URB. MOLLEPAMPA BAJA CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-04-10', 250.00, 0.00, 250.00, 'servicio-284-ghjOg', 'pending', NULL, NULL, NULL, '2026-04-10 17:18:15', '2026-04-10 17:18:15', NULL),
(285, 1, 'MULTISERVICIOS ELECTRICOS INDUSTRIALES CASTRO E.I.R.L.', 'MULTISERVICIOS ELECTRICOS INDUSTRIALES CASTRO E.I.R.L.', '20572103979', '968075531', NULL, 'AV. CAJAMARCA NORTE NRO. C-04 (AL COSTADO DEL GRIFO LOS OLIVOS) SAN MARTIN - RIOJA - NUEVA CAJAMARCA', '2026-04-11', 650.00, 0.00, 650.00, 'servicio-285-Bdsjz', 'pending', NULL, 'Confirmación', NULL, '2026-04-11 16:20:01', '2026-05-20 13:43:41', '2026-05-20 13:43:41'),
(286, 1, 'CONSORCIO FERRETERO VASQUEZ S.A.C.', 'CONSORCIO FERRETERO VASQUEZ S.A.C.', '20529451190', '913828396', NULL, 'MZA. I LOTE. 5 SEC. 2 GRUPO 24-A (CERCA AL HOSPITAL) LIMA - LIMA - VILLA EL SALVADOR', '2026-04-11', 600.00, 0.00, 600.00, 'servicio-286-A6D5r', 'pending', NULL, 'Confirmación', NULL, '2026-04-11 17:58:11', '2026-04-15 12:57:29', NULL),
(287, 1, 'ELECTRO PROYECTOS PERU S.R.L. - ELPRO PERU S.R.L.', 'ELECTRO PROYECTOS PERU S.R.L. - ELPRO PERU S.R.L.', '20496068697', '975768527', NULL, 'PJ. SAN BENITO NRO. 121 LOT SAN CARLOS CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-04-13', 550.00, 0.00, 550.00, 'servicio-287-1FJ8j', 'completed', NULL, 'Confirmación', NULL, '2026-04-13 15:30:18', '2026-04-27 17:12:22', NULL),
(288, 1, 'LIDETAB MELECSA SOCIEDAD ANONIMA CERRADA - MELECSA S.A.C', 'LIDETAB MELECSA SOCIEDAD ANONIMA CERRADA - MELECSA S.A.C', '20478162201', NULL, NULL, 'MZA. E LOTE. 7 A.V. LOS SUYOS LIMA - LIMA - CARABAYLLO', '2026-04-13', 550.00, 0.00, 550.00, 'servicio-288-0U1qM', 'pending', NULL, NULL, NULL, '2026-04-13 17:49:20', '2026-05-20 13:42:32', '2026-05-20 13:42:32'),
(289, 1, 'LIDETAB MELECSA SOCIEDAD ANONIMA CERRADA - MELECSA S.A.C', 'LIDETAB MELECSA SOCIEDAD ANONIMA CERRADA - MELECSA S.A.C', '20478162201', '973 380 801', NULL, 'MZA. E LOTE. 7 A.V. LOS SUYOS LIMA - LIMA - CARABAYLLO', '2026-04-13', 550.00, 0.00, 550.00, 'servicio-289-4P5En', 'pending', NULL, 'Confirmación', NULL, '2026-04-13 17:49:45', '2026-05-20 13:41:44', '2026-05-20 13:41:44'),
(290, 1, 'INSTEL PERU E.I.R.L.', 'INSTEL PERU E.I.R.L.', '20608085131', '931447029', NULL, 'OTR.ASC. SAN MARTÍN DE PORRES MZA. K LOTE. 14 OTR. ASC. SAN MARTÍN DE PORRES AYACUCHO - HUAMANGA - AYACUCHO', '2026-04-14', 750.00, 0.00, 750.00, 'servicio-290-iEnMf', 'in_process', NULL, 'Confirmación', NULL, '2026-04-14 13:49:11', '2026-05-04 13:52:15', NULL),
(291, 1, 'MAMANI QUISPE RENE ELOY', 'MAMANI QUISPE RENE ELOY', '10705449983', '957747292', NULL, 'CUSCO', '2026-04-14', 650.00, 0.00, 650.00, 'servicio-291-zlvAb', 'pending', NULL, NULL, NULL, '2026-04-14 14:13:02', '2026-04-14 14:13:02', NULL),
(292, 1, 'MAMANI QUISPE RENE ELOY', 'MAMANI QUISPE RENE ELOY', '10705449983', '957747292', NULL, 'CUSCO', '2026-04-14', 650.00, 0.00, 650.00, 'servicio-292-3LVtZ', 'pending', NULL, 'Confirmación', NULL, '2026-04-14 14:13:09', '2026-04-15 12:41:58', NULL),
(293, 1, 'ELECTROCANO SERVICIOS GENERALES E.I.R.L.', 'ELECTROCANO SERVICIOS GENERALES E.I.R.L.', '20612935166', '946 524 080', NULL, 'PJ. SAN GABRIEL NRO. 149 JUNIN - HUANCAYO - CHILCA', '2026-04-14', 650.00, 0.00, 650.00, 'servicio-293-EY0El', 'pending', NULL, 'Confirmación', NULL, '2026-04-14 14:24:54', '2026-05-20 13:39:52', '2026-05-20 13:39:52'),
(294, 1, 'FABRICANTES Y DISTRIBUIDORES ELECTRICOS S.A.C.', 'FABRICANTES Y DISTRIBUIDORES ELECTRICOS S.A.C.', '20601663695', '936974695', NULL, 'MZA. F LOTE. 28 A.V. CRUZ D. MOTUPE (ALT DEL KM 27.5 DE PANM. NORTE) LIMA - LIMA - PUENTE PIEDRA', '2026-04-14', 550.00, 0.00, 550.00, 'servicio-294-ZIuaj', 'pending', NULL, 'Confirmación', 'mañana 17 LLAMAR POR LA MAÑANA.', '2026-04-14 16:13:18', '2026-04-16 19:51:31', NULL),
(295, 1, 'HUAMAN VARGAS JORGE LUIS', 'HUAMAN VARGAS JORGE LUIS', '10405433317', '987134517', NULL, 'CELENDIN', '2026-04-15', 650.00, 0.00, 650.00, 'servicio-295-hbtv4', 'pending', NULL, 'Confirmación', NULL, '2026-04-15 14:31:22', '2026-04-16 15:45:05', NULL),
(296, 1, 'INVERSIONES AUTOMOTRICES M & K E.I.R.L.', 'INVERSIONES AUTOMOTRICES M & K E.I.R.L.', '20477216529', '923148973', NULL, 'www.inversionesautomotricesmyk.com', '2026-04-15', 650.00, 0.00, 650.00, 'servicio-296-iMR8B', 'pending', NULL, 'Confirmación', NULL, '2026-04-15 15:43:29', '2026-04-29 18:16:55', NULL),
(297, 1, 'ALLIN ÑAWI S.A.C.', 'ALLIN ÑAWI S.A.C.', '20615407993', '988002790', NULL, 'JR. MOROCHUCOS NRO. 390 URB. MIRAFLORES AYACUCHO - HUAMANGA - SAN JUAN BAUTISTA', '2026-04-15', 750.00, 0.00, 750.00, 'servicio-297-txSSw', 'completed', NULL, 'Confirmación', NULL, '2026-04-15 17:23:08', '2026-04-24 22:24:51', NULL),
(298, 1, 'MINARES SOUTH S.R.L.', 'MINARES SOUTH S.R.L.', '20517745741', '967605686', NULL, 'AV. SIMON BOLIVAR NRO. 147 (ALTURA CUADRA 15 DE LA AVENIDA BRASIL) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-04-15', 1600.00, 0.00, 1600.00, 'servicio-298-7Nzqt', 'calls', NULL, 'Confirmación', NULL, '2026-04-15 18:04:10', '2026-04-27 17:10:18', NULL),
(299, 1, 'KAPOKPERU S.A.C.', 'KAPOKPERU S.A.C.', '20608445405', '918810290', NULL, 'CAL.B MZA. A LOTE. 35 APV. EL PINO (PARADERO EL PINO) LIMA - LIMA - CARABAYLLO', '2026-04-15', 650.00, 0.00, 650.00, 'servicio-299-QTuze', 'pending', NULL, 'Confirmación', NULL, '2026-04-15 22:58:59', '2026-04-16 15:41:17', NULL),
(300, 1, 'SANCHEZ RAICO JAMER GRABIEL', 'SANCHEZ RAICO JAMER GRABIEL', '10454320536', '965467981', NULL, NULL, '2026-04-16', 650.00, 0.00, 650.00, 'servicio-300-tPSaw', 'multiple_calls', NULL, 'Confirmación', NULL, '2026-04-16 14:41:44', '2026-04-27 17:10:59', NULL),
(301, 1, 'CUEVA VALDIVIA NILVER WILLINGTON', 'CUEVA VALDIVIA NILVER WILLINGTON', '10107780951', '933 826 309', NULL, NULL, '2026-04-16', 650.00, 0.00, 650.00, 'servicio-301-yx4nG', 'denied', NULL, 'Confirmación', NULL, '2026-04-16 14:57:27', '2026-04-27 15:37:01', NULL),
(302, 1, 'PALOMINO GONZALES SAMUEL', 'PALOMINO GONZALES SAMUEL', '10741279059', '930318204', NULL, 'AV. JORGE CHÁVEZ - CASERIO SAN MARTIN DE PORRES- ICA', '2026-04-16', 650.00, 0.00, 650.00, 'servicio-302-mQQO3', 'calls', NULL, NULL, NULL, '2026-04-16 20:30:40', '2026-04-17 15:21:04', NULL),
(303, 1, 'ERMINSUB SUMINISTROS MINEROS S.A.C.', 'ERMINSUB SUMINISTROS MINEROS S.A.C.', '20612584967', '929701717', NULL, 'CAL.MIGUEL GRAU NRO. 265 URB. SAN JUANITO LIMA - LIMA - SAN JUAN DE MIRAFLORES', '2026-04-17', 850.00, 0.00, 850.00, 'servicio-303-KqgKr', 'denied', NULL, 'Confirmación', NULL, '2026-04-17 17:02:50', '2026-04-27 15:10:15', NULL),
(304, 1, 'BALCONES PLAZA CAJAMARCA TOURS E.I.R.L.', 'BALCONES PLAZA CAJAMARCA TOURS E.I.R.L.', '20601630304', '989294934', NULL, 'JR. TAYABAMBA NRO. 380 CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-04-24', 650.00, 0.00, 650.00, 'servicio-304-JwwDc', 'in_process', NULL, NULL, 'Nos contactamos el domingo por la tarde para saber la respuiesta del servicio.', '2026-04-24 22:20:01', '2026-04-24 22:24:34', NULL),
(305, 1, 'IMPORT MAQUICENTER MILLA E.I.R.L.', 'IMPORT MAQUICENTER MILLA E.I.R.L.', '20607071811', '981517318', NULL, 'AV. GUILLERMO DANSEY NRO. 530 INT. 7C2 C.C. LA BELLOTA (PSJE. 2 PRINCIPAL TIENDA 7C2) LIMA - LIMA - LIMA', '2026-04-24', 650.00, 0.00, 650.00, 'servicio-305-rccpL', 'pending', NULL, 'Confirmación', NULL, '2026-04-24 22:41:42', '2026-04-25 13:40:59', NULL),
(306, 1, 'INVERSIONES LOS BALCONES LAS ORQUIDEAS E.I.R.L.', 'INVERSIONES LOS BALCONES LAS ORQUIDEAS E.I.R.L.', '20609208628', '916382234', NULL, 'JR. COMERCIO NRO. 460 (PLAZA ARMAS) AMAZONAS - BONGARA - JUMBILLA', '2026-04-27', 650.00, 0.00, 650.00, 'servicio-306-HmnPj', 'denied', NULL, NULL, NULL, '2026-04-27 14:40:10', '2026-04-29 20:51:04', NULL),
(307, 1, 'COOPERATIVA AGRARIA APROCAM', 'COOPERATIVA AGRARIA APROCAM', '20480458550', '921154665', NULL, 'OTR.CARRETERA BAGUA COPALLIN KM. 4 C.P. CERCADO (KILOMETRO 4.5 C.P. TOMAQUE) AMAZONAS - BAGUA - BAGUA', '2026-04-27', 550.00, 0.00, 550.00, 'servicio-307-Xhgw6', 'pending', NULL, 'Confirmación', NULL, '2026-04-27 21:48:00', '2026-04-29 18:16:06', NULL),
(308, 1, 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', '20602989241', '974279251', NULL, 'AV. BAJA NRO. 319 (ESQUINA CON CALLE BAYONETA C1P CREMA) CUSCO - CUSCO - CUSCO', '2026-04-27', 650.00, 0.00, 650.00, 'servicio-308-0tL1x', 'confirmed', NULL, NULL, NULL, '2026-04-27 23:02:29', '2026-04-28 16:37:54', NULL),
(309, 1, 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', 'PROYECTOS METALMECANICOS Y MONTAJES E.I.R.L. PMYM E.I.R.L.', '20602989241', '974279251', NULL, 'AV. BAJA NRO. 319 (ESQUINA CON CALLE BAYONETA C1P CREMA) CUSCO - CUSCO - CUSCO', '2026-04-27', 899.99, 0.00, 899.99, 'servicio-309-SwbeJ', 'confirmed', NULL, NULL, NULL, '2026-04-27 23:10:15', '2026-04-28 00:48:22', NULL),
(310, 1, 'MOTRIX J & C S.A.C.', 'MOTRIX J & C S.A.C.', '20600433386', '956016330', NULL, 'MZA. B LOTE. 17 SEC. PANAMERICANA (FRENTE DE GRIFO PRIMAX) ANCASH - HUARMEY - HUARMEY', '2026-04-27', 650.00, 0.00, 650.00, 'servicio-310-314fV', 'denied', NULL, 'Confirmación', NULL, '2026-04-27 23:11:17', '2026-05-02 22:23:26', NULL),
(311, 1, 'CORPORACION INNOVADORA V & A S.A.C.', 'CORPORACION INNOVADORA V & A S.A.C.', '20610033807', '902947642', NULL, 'OTR.SAN ANDRES MZA. M-5 LOTE. 21 URB. LOS ROSALES DE SAN ANDRES LA LIBERTAD - TRUJILLO - TRUJILLO', '2026-04-28', 6800.00, 0.00, 6800.00, 'servicio-311-Sv5r0', 'pending', NULL, NULL, NULL, '2026-04-28 23:11:29', '2026-05-20 13:53:37', '2026-05-20 13:53:37'),
(312, 1, 'REPRESENTACIONES FLORES HNOS E.I.R.L', 'REPRESENTACIONES FLORES HNOS E.I.R.L', '20603662769', NULL, NULL, 'AV. GUILLERMO DANSEY NRO. 918 INT. A-14 COO. NIÑO JESUS LIMA - LIMA - LIMA', '2026-05-04', 1300.00, 0.00, 1300.00, 'servicio-312-8Sa1u', 'pending', NULL, NULL, NULL, '2026-05-04 15:42:14', '2026-05-04 15:42:14', NULL),
(313, 1, 'REPRESENTACIONES FLORES HNOS E.I.R.L', 'REPRESENTACIONES FLORES HNOS E.I.R.L', '20603662769', '981188058', NULL, 'AV. GUILLERMO DANSEY NRO. 918 INT. A-14 COO. NIÑO JESUS LIMA - LIMA - LIMA', '2026-05-04', 1300.00, 0.00, 1300.00, 'servicio-313-Srzyy', 'pending', NULL, 'Confirmación', NULL, '2026-05-04 15:42:33', '2026-05-05 16:30:36', NULL),
(314, 1, 'NEONHOUSELED S.A.C.', 'NEONHOUSELED S.A.C.', '20492552250', '936 910 425', NULL, 'JR. PARURO NRO. 1401 INT. 130S (CENTRO COMERCIAL SHOPIN CENTER) LIMA - LIMA - LIMA', '2026-05-06', 850.00, 0.00, 850.00, 'servicio-314-VivRX', 'pending', NULL, 'Confirmación', NULL, '2026-05-06 17:03:53', '2026-05-11 15:28:34', NULL),
(315, 1, 'RITUALES INN HOTEL AND TRAVEL AGENCY SOCIEDAD ANONIMA CERRADA', 'RITUALES INN HOTEL AND TRAVEL AGENCY SOCIEDAD ANONIMA CERRADA', '20615478688', '984000176', NULL, 'JR. TUPAC INCA YUPANQUI NRO. 280 URB. TAHUANTINSUYO CUSCO - CUSCO - CUSCO', '2026-05-08', 300.00, 0.00, 300.00, 'servicio-315-H9qlJ', 'pending', NULL, 'Confirmación', NULL, '2026-05-08 21:29:34', '2026-05-11 15:28:19', NULL),
(316, 1, 'INVERSIONES JODIMAC SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA-INVERSIONES JODIMAC S.R.L.', 'INVERSIONES JODIMAC SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA-INVERSIONES JODIMAC S.R.L.', '20449280513976943344', NULL, NULL, 'PRO.ANCASH LOTE. 12 URB. EL GRAMADAL (FRENTE AL NARANJAL) MOQUEGUA - MARISCAL NIETO - MOQUEGUA', '2026-05-11', 550.00, 0.00, 550.00, 'servicio-316-egNpE', 'pending', NULL, NULL, NULL, '2026-05-11 15:54:57', '2026-05-11 15:54:57', NULL),
(317, 1, 'INVERSIONES JODIMAC SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA-INVERSIONES JODIMAC S.R.L.', 'INVERSIONES JODIMAC SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA-INVERSIONES JODIMAC S.R.L.', '20449280513', '976943344', NULL, 'PRO.ANCASH LOTE. 12 URB. EL GRAMADAL (FRENTE AL NARANJAL) MOQUEGUA - MARISCAL NIETO - MOQUEGUA', '2026-05-11', 550.00, 0.00, 550.00, 'servicio-317-L2uZm', 'pending', NULL, 'Confirmación', NULL, '2026-05-11 15:55:19', '2026-05-19 14:28:52', NULL),
(318, 1, 'PEREZ NINAQUISPE FLAVIO SEGUNDO', 'PEREZ NINAQUISPE FLAVIO SEGUNDO', '10181361901', '930873083', NULL, 'www.exttecnologiaeinsumos.com', '2026-05-12', 750.00, 0.00, 750.00, 'servicio-318-6vPz6', 'pending', '2026-05-20', 'Confirmación', 'llamar', '2026-05-12 17:34:01', '2026-05-19 14:28:23', NULL),
(319, 1, 'CONFEX AREQUIPA E.I.R.L.', 'CONFEX AREQUIPA E.I.R.L.', '20608892550', '918350647', NULL, 'MZA. M LOTE. 9 APV. SANTA MARIA ZONA II AREQUIPA - AREQUIPA - PAUCARPATA', '2026-05-13', 650.00, 0.00, 650.00, 'servicio-319-a4EuZ', 'pending', NULL, NULL, NULL, '2026-05-13 15:24:16', '2026-05-13 15:43:28', '2026-05-13 15:43:28'),
(320, 1, 'CONFEX AREQUIPA E.I.R.L.', 'CONFEX AREQUIPA E.I.R.L.', '20608892550', '918350647', NULL, 'MZA. M LOTE. 9 APV. SANTA MARIA ZONA II AREQUIPA - AREQUIPA - PAUCARPATA', '2026-05-13', 650.00, 0.00, 650.00, 'servicio-320-uTyu7', 'denied', NULL, 'Confirmación', NULL, '2026-05-13 15:24:22', '2026-05-25 13:11:15', NULL),
(321, 1, 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', '20610114106', '905466803', NULL, 'JR. DANIEL HERNANDEZ NRO. 1315 URB. SILGAL (CUADRA 8 AV. LA MARINA) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-05-18', 2200.00, 0.00, 2200.00, 'servicio-321-ISeAY', 'pending', NULL, 'Confirmación', NULL, '2026-05-18 16:21:22', '2026-05-20 13:19:20', NULL),
(322, 1, 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', '20610114106', '905466803', NULL, 'JR. DANIEL HERNANDEZ NRO. 1315 URB. SILGAL (CUADRA 8 AV. LA MARINA) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-05-18', 2200.00, 0.00, 2200.00, 'servicio-322-fHJ0V', 'pending', NULL, 'Confirmación', NULL, '2026-05-18 16:24:27', '2026-05-20 13:19:15', NULL),
(323, 1, 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', '20610114106', '905466803', NULL, 'JR. DANIEL HERNANDEZ NRO. 1315 URB. SILGAL (CUADRA 8 AV. LA MARINA) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-05-18', 2200.00, 0.00, 2200.00, 'servicio-323-kVuTL', 'pending', NULL, 'Confirmación', NULL, '2026-05-18 16:24:46', '2026-05-20 13:19:13', NULL),
(324, 1, 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', '20610114106', '905466803', NULL, 'JR. DANIEL HERNANDEZ NRO. 1315 URB. SILGAL (CUADRA 8 AV. LA MARINA) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-05-18', 0.00, 0.00, 0.00, 'servicio-324-VwNo0', 'pending', NULL, 'Confirmación', NULL, '2026-05-18 16:32:41', '2026-05-20 13:18:58', NULL),
(325, 1, 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', 'COLEGIO DE BIOLOGOS DEL PERU CONSEJO REGIONAL VII - LIMA', '20610114106', '905466803', NULL, 'JR. DANIEL HERNANDEZ NRO. 1315 URB. SILGAL (CUADRA 8 AV. LA MARINA) LIMA - LIMA - PUEBLO LIBRE (MAGDALENA VIEJA)', '2026-05-18', 2200.00, 0.00, 2200.00, 'servicio-325-5dqNL', 'pending', NULL, 'Confirmación', NULL, '2026-05-18 16:35:39', '2026-05-19 14:27:05', NULL);
INSERT INTO `quotations` (`id`, `user_id`, `client_name`, `client_company`, `client_ruc`, `client_phone`, `client_email`, `client_address`, `date`, `subtotal`, `igv`, `total`, `slug`, `status`, `response_date`, `follow_up_message`, `follow_up_note`, `created_at`, `updated_at`, `deleted_at`) VALUES
(326, 1, 'COMPANIA SEMILLERA MONTOYA FAKHYE EIRL', 'COMPANIA SEMILLERA MONTOYA FAKHYE EIRL', '20497671702', '959299500', NULL, 'CAL.LEONCIO PRADO NRO. 205 OTR. PUEBLO TRADICIONAL (ALTURA DE 4TA CUADRA CALLE MISTI) AREQUIPA - AREQUIPA - YANAHUARA', '2026-05-19', 850.00, 0.00, 850.00, 'servicio-326-LYn0k', 'pending', NULL, 'Confirmación', NULL, '2026-05-19 14:47:35', '2026-05-20 13:18:27', NULL),
(327, 1, 'MELAMINES DEL NORTE S.A.C.', 'MELAMINES DEL NORTE S.A.C.', '20560067373', '941489639', NULL, 'AV. UNION NRO. 10 INT. 2PIS URB. SANTA ELENA LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-05-19', 850.00, 0.00, 850.00, 'servicio-327-TIRvC', 'denied', NULL, 'Confirmación', NULL, '2026-05-19 15:44:04', '2026-06-01 21:17:23', NULL),
(328, 1, 'LAURACIO MAMANI MAURO SEGUNDO', 'LAURACIO MAMANI MAURO SEGUNDO', '10400497678', '952686863', NULL, NULL, '2026-05-20', 650.00, 0.00, 650.00, 'servicio-328-38uhP', 'denied', NULL, NULL, NULL, '2026-05-20 13:21:36', '2026-06-26 16:21:49', NULL),
(329, 1, 'V Y B CONSULTORES Y CONSTRUCTORES S.A.C.', 'V Y B CONSULTORES Y CONSTRUCTORES S.A.C.', '20605890106', '969489177', NULL, 'CAL.JOSE JULIO MORALES NRO. 256 URB. APOLO LIMA - LIMA - LA VICTORIA', '2026-05-20', 650.00, 0.00, 650.00, 'servicio-329-035E5', 'denied', NULL, 'Confirmación', NULL, '2026-05-20 13:23:38', '2026-06-15 21:19:08', NULL),
(330, 1, 'CORPORACION TECNOLOGICA NATEL PERU E.I.R.L.', 'CORPORACION TECNOLOGICA NATEL PERU E.I.R.L.', '20604421137', '923757353', NULL, 'MZA. B LOTE. 3 DPTO. 502 URB. LOS GIRASOLES DE SAN ISID (A DOS CDRAS DE CENTRO COMERCIAL MACRO.) LA LIBERTAD - TRUJILLO - TRUJILLO', '2026-05-19', 650.00, 0.00, 650.00, 'servicio-330-yYwRm', 'completed', NULL, 'Confirmación', NULL, '2026-05-20 13:26:46', '2026-06-26 16:20:47', NULL),
(331, 1, 'CNC CREATIVOS 3D E.I.R.L', 'CNC CREATIVOS 3D E.I.R.L', '20609198100', '948880726', NULL, 'JR. INDEPENDENCIA NRO. 691 URB. HUAMACHUCO (A MEDIA CUADRA DEL BANCO DE LA NACION) LA LIBERTAD - SANCHEZ CARRION - HUAMACHUCO', '2026-05-19', 650.00, 0.00, 650.00, 'servicio-331-dQECc', 'calls', NULL, 'Confirmación', NULL, '2026-05-20 13:28:57', '2026-06-06 13:54:00', NULL),
(332, 1, 'SEGURA PITTMAN ARMANDO FLORENCIO', 'SEGURA PITTMAN ARMANDO FLORENCIO', '15505588786', '993 002 156', NULL, 'www.compraseguraperumotos.pe', '2026-05-21', 850.00, 0.00, 850.00, 'servicio-332-ApGEI', 'in_process', NULL, 'Confirmación', NULL, '2026-05-21 13:50:53', '2026-05-24 18:54:31', NULL),
(333, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-333-5MOd0', 'pending', NULL, NULL, NULL, '2026-05-21 17:57:52', '2026-05-21 17:57:52', NULL),
(334, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-334-j3852', 'pending', NULL, NULL, NULL, '2026-05-21 18:10:36', '2026-05-21 18:10:36', NULL),
(335, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-335-OBk3q', 'pending', NULL, NULL, NULL, '2026-05-21 18:10:55', '2026-05-21 18:10:55', NULL),
(336, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-336-GdzUx', 'pending', NULL, NULL, NULL, '2026-05-21 18:16:46', '2026-05-21 18:16:46', NULL),
(337, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-337-NBRqd', 'pending', NULL, NULL, NULL, '2026-05-21 18:16:57', '2026-05-21 18:16:57', NULL),
(338, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '996424765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-05-21', 550.00, 0.00, 550.00, 'servicio-338-vrLjh', 'pending', NULL, 'Confirmación', NULL, '2026-05-21 18:17:14', '2026-05-23 21:24:07', NULL),
(339, 1, 'PAICO GUERRERO CARMEN', 'PAICO GUERRERO CARMEN', '03234936', '930024418', NULL, 'AYMARES', '2026-05-25', 650.00, 0.00, 650.00, 'servicio-339-O04Xn', 'pending', NULL, 'Confirmación', NULL, '2026-05-25 13:49:33', '2026-06-09 17:02:14', NULL),
(340, 1, 'J & M GLOBAL SOLUTION S.A.C.', 'J & M GLOBAL SOLUTION S.A.C.', '20609329522', '910032540', NULL, 'CAL.1 MZA. E LOTE. 11 ASC. MI CASA LIMA - LIMA - COMAS', '2026-05-25', 550.00, 0.00, 550.00, 'servicio-340-CytXM', 'calls', NULL, 'Confirmación', 'LLAMAR 25 DE JUNIO', '2026-05-25 14:22:51', '2026-06-01 14:58:58', NULL),
(341, 1, 'CHAVEZ CABRERA JANTHER ELISEO', 'CHAVEZ CABRERA JANTHER ELISEO', '10479866185', '944249437', NULL, 'ANDAHUAYLAS - APURIMAC', '2026-05-25', 650.00, 0.00, 650.00, 'servicio-341-aAkPy', 'pending', NULL, 'Confirmación', NULL, '2026-05-25 15:49:43', '2026-05-30 20:18:12', NULL),
(342, 1, 'COMPAÑIA VENTANILLA TEXTILES S.A.C.', 'COMPAÑIA VENTANILLA TEXTILES S.A.C.', '20610059148', '970653221', NULL, 'OTR.M D10 LOTE. 9-10 OTR. PARQUE INDUSTRIAL ASEMYPE PERU PROV. CONST. DEL CALLAO - PROV. CONST. DEL CALLAO - VENTANILLA', '2026-05-30', 750.00, 0.00, 750.00, 'servicio-342-n2woK', 'calls', NULL, NULL, NULL, '2026-05-30 16:19:43', '2026-06-01 21:20:46', NULL),
(343, 1, 'YALLICO CARHUAMACA MAGDALENA', 'YALLICO CARHUAMACA MAGDALENA', '10419274106', '979008717', NULL, 'www.amolinasport.com', '2026-06-01', 650.00, 0.00, 650.00, 'servicio-343-KriMZ', 'calls', NULL, 'Confirmación', NULL, '2026-06-01 17:10:48', '2026-06-09 15:17:52', NULL),
(344, 1, 'AGRICOLA FINCA TECNOLOGICA DEL PERU E.I.R.L.', 'AGRICOLA FINCA TECNOLOGICA DEL PERU E.I.R.L.', '20603136404', '966667532', NULL, 'AV. SAN CRISTOBAL NRO. 105 (FRENTE DEL GRIFO SAN CRISTOBAL CEMENTERI) ICA - CHINCHA - CHINCHA ALTA', '2026-06-03', 550.00, 0.00, 550.00, 'servicio-344-zLG92', 'completed', NULL, NULL, NULL, '2026-06-03 14:48:46', '2026-06-15 14:59:59', NULL),
(345, 1, 'SEREMAGRI E.I.R.L.', 'SEREMAGRI E.I.R.L.', '20480940581', '948998444', NULL, 'PROLONGACION UNION NRO. 1816 URB. LA RINCONADA (ALTURA COLEG.SAGRADO CORAZON) LA LIBERTAD - TRUJILLO - TRUJILLO', '2026-06-03', 650.00, 0.00, 650.00, 'servicio-345-jAXcD', 'pending', NULL, 'Confirmación', NULL, '2026-06-03 16:18:37', '2026-06-04 15:24:55', NULL),
(346, 1, 'PROSIECT INGENIERIA & CONSTRUCCION E.I.R.L', 'PROSIECT INGENIERIA & CONSTRUCCION E.I.R.L', '20608544748', NULL, NULL, 'MZA. H LOTE. 26 P.J. SAN JUAN (SIMON BOLIVAR) LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-06-03', 649.99, 0.00, 649.99, 'servicio-346-l1z3a', 'pending', NULL, 'Confirmación', NULL, '2026-06-03 17:59:01', '2026-06-09 14:38:01', NULL),
(347, 1, 'PROSIECT INGENIERIA & CONSTRUCCION E.I.R.L', 'PROSIECT INGENIERIA & CONSTRUCCION E.I.R.L', '20608544748', '954647477', NULL, 'MZA. H LOTE. 26 P.J. SAN JUAN (SIMON BOLIVAR) LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-06-03', 649.99, 0.00, 649.99, 'servicio-347-Jt0Yl', 'pending', NULL, 'Confirmación', NULL, '2026-06-03 17:59:26', '2026-06-04 15:23:49', NULL),
(348, 1, 'CORPORACION TECNOLOGICA NATEL PERU E.I.R.L.', 'CORPORACION TECNOLOGICA NATEL PERU E.I.R.L.', '20604421137', '923757353', NULL, 'MZA. B LOTE. 3 DPTO. 502 URB. LOS GIRASOLES DE SAN ISID (A DOS CDRAS DE CENTRO COMERCIAL MACRO.) LA LIBERTAD - TRUJILLO - TRUJILLO', '2026-06-06', 750.00, 0.00, 750.00, 'servicio-348-JAxjj', 'completed', NULL, NULL, NULL, '2026-06-06 14:41:39', '2026-06-15 14:59:42', NULL),
(349, 1, 'SERVI´S RENT GUERREROS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - SERVI´S RENT GUERREROS EIRL', 'SERVI´S RENT GUERREROS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - SERVI´S RENT GUERREROS EIRL', '20600300084', '958234559', NULL, 'CAL.TACNA MZA. T LOTE. 2A P.J. RIO SECO AREQUIPA - AREQUIPA - CERRO COLORADO', '2026-06-06', 750.00, 0.00, 750.00, 'servicio-349-lG4LW', 'pending', NULL, NULL, NULL, '2026-06-06 15:11:55', '2026-06-06 15:11:55', NULL),
(350, 1, 'AMAZON EXPEDITION E.I.R.L.', 'AMAZON EXPEDITION E.I.R.L.', '20605976361', '928429916', NULL, 'AV. ORTIZ ARRIETA NRO. 135 A.H. ALONSO DE ALVARADO AMAZONAS - CHACHAPOYAS - CHACHAPOYAS', '2026-06-10', 550.00, 0.00, 550.00, 'servicio-350-nXA9J', 'denied', NULL, 'Confirmación', NULL, '2026-06-10 00:23:33', '2026-06-14 17:55:07', NULL),
(351, 1, 'INVERSIONES FIRSA S.A.C.', 'INVERSIONES FIRSA S.A.C.', '20614107058', '955449874', NULL, 'AV. MATIAZ MANZANILLA NRO. 354 (CERCA A PLAZUELA JERONIMO DE CABRERA) ICA - ICA - ICA', '2026-06-10', 250.00, 0.00, 250.00, 'servicio-351-2tl1v', 'pending', NULL, 'Confirmación', NULL, '2026-06-10 20:30:58', '2026-06-12 17:07:00', NULL),
(352, 1, 'A.I TABLEROS INDUSTRIALES S.A.C.', 'A.I TABLEROS INDUSTRIALES S.A.C.', '20614978903', '973380801', NULL, NULL, '2026-06-11', 650.00, 0.00, 650.00, 'servicio-352-fEPfl', 'pending', NULL, 'Confirmación', NULL, '2026-06-11 23:49:40', '2026-06-12 17:06:34', NULL),
(353, 1, 'TURISMO  KONCHUCOS - AGENCIA DE VIAJES', 'TURISMO  KONCHUCOS - AGENCIA DE VIAJES', NULL, '982915542', NULL, 'HUARI - ANCASH PERÚ', '2026-06-12', 1000.00, 180.00, 1180.00, 'servicio-353-Atxrp', 'pending', NULL, 'Confirmación', NULL, '2026-06-12 22:52:25', '2026-06-15 13:41:46', NULL),
(354, 1, 'AISLASISTEMAS Y SERVICIOS S.A.C.', 'AISLASISTEMAS Y SERVICIOS S.A.C.', '20610091181', '999959853', NULL, 'JR. JOSÉ DE SAN MARTIN MZA. R LOTE. 49-5 DPTO. A INT. 4TO URB. EL TREBOL ET. TRES (3CUADRAS DE LA AV TOMAS VALLE C/AV BETA) LIMA - LIMA - LOS OLIVOS', '2026-06-12', 750.00, 0.00, 750.00, 'servicio-354-C5fxj', 'calls', NULL, 'Confirmación', NULL, '2026-06-12 23:17:21', '2026-06-15 17:07:45', NULL),
(355, 1, 'A & S ORTIZ GROUP CONSTRUCTORA Y SERVICIOS GENERALES E.I.R.L.', 'A & S ORTIZ GROUP CONSTRUCTORA Y SERVICIOS GENERALES E.I.R.L.', '20607076007', '965207588', NULL, 'CAL.15 DE AGOSTO MZ.A LT.06 ASENT.H. MADEROS MZA. A LOTE. 06 LORETO - ALTO AMAZONAS - YURIMAGUAS', '2026-06-16', 1580.00, 0.00, 1580.00, 'servicio-355-3BrvK', 'pending', NULL, NULL, NULL, '2026-06-16 15:14:38', '2026-06-16 15:14:38', NULL),
(356, 1, 'CRUSEG.COM', 'CRUSEG.COM', NULL, '945397236', NULL, NULL, '2026-06-16', 220.00, 0.00, 220.00, 'servicio-356-hDLKz', 'denied', NULL, NULL, NULL, '2026-06-16 15:26:26', '2026-06-29 21:26:52', NULL),
(357, 1, 'ESTUDIOS Y DATOS PUBLICOS JEA SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', 'ESTUDIOS Y DATOS PUBLICOS JEA SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', '20602073549', '950745042', NULL, 'JR. JR 11 DE MARZO 154 NRO. 154 URB. MIRAFLORES CUSCO - CANCHIS - SICUANI', '2026-06-17', 750.00, 0.00, 750.00, 'servicio-357-tKMeE', 'pending', NULL, NULL, NULL, '2026-06-17 18:05:54', '2026-06-17 18:05:54', NULL),
(358, 1, 'GEOMG S.A.C.', 'GEOMG S.A.C.', '20445568636', '998185953', NULL, 'MZA. J2 LOTE. 8 URB. LOS HEROES (POR OVALO FAMILIA,ALTURA HOSTAL LEO) ANCASH - SANTA - NUEVO CHIMBOTE', '2026-06-22', 650.00, 0.00, 650.00, 'servicio-358-jXZUO', 'pending', NULL, 'Confirmación', NULL, '2026-06-22 14:02:00', '2026-06-25 19:43:54', NULL),
(359, 1, 'SIERRAMOTORS SAC', 'SIERRAMOTORS SAC', '20518320603', '981329475', NULL, 'AV. OSCAR R BENAVIDES NRO. 707 OTR. LIMA CERCADO (AL COSTADO DE MAESTRO HOME CENTER) LIMA - LIMA - LIMA', '2026-06-22', 3220.00, 0.00, 3220.00, 'servicio-359-iKGHO', 'in_process', NULL, 'Confirmación', NULL, '2026-06-22 14:37:32', '2026-06-29 21:26:59', NULL),
(360, 1, 'METAL TOP E.I.R.L.', 'METAL TOP E.I.R.L.', '2060835383', '981329475', NULL, 'JR. LOS ROBLES NRO. 476 URB. CANTO BELLO LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-06-22', 1720.00, 0.00, 1720.00, 'servicio-360-6frYE', 'in_process', NULL, NULL, NULL, '2026-06-22 14:51:43', '2026-06-29 21:27:09', NULL),
(361, 1, 'METAL TOP E.I.R.L.', 'METAL TOP E.I.R.L.', '2060835383', '981329475', NULL, 'JR. LOS ROBLES NRO. 476 URB. CANTO BELLO LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-06-22', 1720.00, 0.00, 1720.00, 'servicio-361-uD0me', 'in_process', NULL, NULL, NULL, '2026-06-22 15:07:08', '2026-06-29 21:27:06', NULL),
(362, 1, 'CANAZA MOTOR\'S PERU E.I.R.L.', 'CANAZA MOTOR\'S PERU E.I.R.L.', '20602621503', '995252403', NULL, 'CAL.ILO NRO. 275 URB. JOSE GALVEZ LIMA - LIMA - VILLA MARIA DEL TRIUNFO', '2026-06-22', 650.00, 0.00, 650.00, 'servicio-362-zWikU', 'completed', NULL, NULL, NULL, '2026-06-22 16:42:36', '2026-06-29 21:26:40', NULL),
(363, 1, 'ARIAS CHUQUILLANQUI JUAN CARLOS', 'ARIAS CHUQUILLANQUI JUAN CARLOS', '10448783222', NULL, NULL, 'LIMA', '2026-06-22', 2000.00, 0.00, 2000.00, 'servicio-363-mEJ4c', 'pending', NULL, NULL, NULL, '2026-06-22 17:15:28', '2026-06-22 17:15:28', NULL),
(364, 1, 'ARIAS CHUQUILLANQUI JUAN CARLOS', 'ARIAS CHUQUILLANQUI JUAN CARLOS', '10448783222', '971531324', NULL, 'LIMA', '2026-06-22', 2000.00, 0.00, 2000.00, 'servicio-364-0mWhs', 'denied', NULL, 'Confirmación', NULL, '2026-06-22 17:16:59', '2026-07-14 14:46:09', NULL),
(365, 1, 'METAL TOP E.I.R.L.', 'METAL TOP E.I.R.L.', '20608353837', '981329475', NULL, 'JR. LOS ROBLES NRO. 476 URB. CANTO BELLO LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-06-23', 920.00, 0.00, 920.00, 'servicio-365-f21Ad', 'in_process', NULL, 'Confirmación', NULL, '2026-06-23 14:11:20', '2026-06-29 21:27:19', NULL),
(366, 1, 'SISTEMAS ELECTRICOS Y TELECOMUNICACIONES S.A.C', 'SISTEMAS ELECTRICOS Y TELECOMUNICACIONES S.A.C', '20565287509', '994690246', NULL, 'CAL.VENTURA CALAMAQUI NRO. 181 URB. PANDO ET. DOS (ALTURA DEL TOTTUS DE LA MARINA) LIMA - LIMA - SAN MIGUEL', '2026-06-23', 600.00, 0.00, 600.00, 'servicio-366-zk3L5', 'pending', NULL, 'Confirmación', NULL, '2026-06-23 18:23:51', '2026-06-25 19:42:18', NULL),
(367, 1, 'SANCHEZ TAPIA EDVER', 'SANCHEZ TAPIA EDVER', '10407895555', '912063513', NULL, NULL, '2026-06-26', 650.00, 0.00, 650.00, 'servicio-367-SNIW2', 'denied', NULL, 'Confirmación', NULL, '2026-06-26 13:53:23', '2026-07-14 15:01:48', NULL),
(368, 1, 'TEXTIL INCAPIMA E.I.R.L.', 'TEXTIL INCAPIMA E.I.R.L.', '20612321885', NULL, NULL, 'CAL.INCA GARCILASO DE LA VEGA NRO. 445 URB. SALAMANCA DE MONTERRICO LIMA - LIMA - ATE', '2026-07-08', 750.00, 0.00, 750.00, 'servicio-368-X6MuH', 'pending', NULL, 'Confirmación', NULL, '2026-07-08 17:26:16', '2026-07-10 13:45:55', NULL),
(369, 1, 'TEXTIL INCAPIMA E.I.R.L.', 'TEXTIL INCAPIMA E.I.R.L.', '20612321885', '963309455', NULL, 'CAL.INCA GARCILASO DE LA VEGA NRO. 445 URB. SALAMANCA DE MONTERRICO LIMA - LIMA - ATE', '2026-07-08', 750.00, 0.00, 750.00, 'servicio-369-RvwRT', 'pending', NULL, 'Confirmación', NULL, '2026-07-08 17:26:50', '2026-07-10 13:45:08', NULL),
(370, 1, 'INVERSIONES PUESCAS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'INVERSIONES PUESCAS EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20608041321', '923130407', NULL, 'MZA. A LOTE. 9 A.H. NUEVA ESPERANZA (PARTE POSTERIOR DEL CEMENTERIO 2) PIURA - SECHURA - SECHURA', '2026-07-10', 650.00, 0.00, 650.00, 'servicio-370-7Qzqr', 'pending', NULL, 'Confirmación', NULL, '2026-07-10 18:02:02', '2026-08-12 14:26:16', NULL),
(371, 1, 'BIOLOGISTICA PERU S.A.C', 'BIOLOGISTICA PERU S.A.C', '20600572106', '954479864', NULL, 'AV. ALAMOS NRO. 520 URB. CANTO REY (ALTURA UNIVERSIDAD CESAR VALLEJO) LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-07-13', 850.00, 0.00, 850.00, 'servicio-371-y5ood', 'pending', NULL, 'Confirmación', NULL, '2026-07-13 15:14:09', '2026-08-12 14:44:34', NULL),
(372, 1, 'CONDO CCORIMNYA BRAULIO', 'CONDO CCORIMNYA BRAULIO', '10409379317', '949015887', NULL, 'CUSCO', '2026-07-13', 650.00, 0.00, 650.00, 'servicio-372-ICVeq', 'completed', NULL, 'Confirmación', NULL, '2026-07-13 16:28:55', '2026-08-12 13:30:58', NULL),
(373, 1, 'CHAVEZ MUÑOZ CARLOS ENRIQUE', 'CHAVEZ MUÑOZ CARLOS ENRIQUE', '10420825825', NULL, NULL, 'UTCUBAMBA', '2026-07-14', 250.00, 45.00, 295.00, 'servicio-373-f8Xe8', 'pending', NULL, NULL, NULL, '2026-07-14 00:45:19', '2026-07-14 00:45:19', NULL),
(374, 1, 'CHAVEZ MUÑOZ CARLOS ENRIQUE', 'CHAVEZ MUÑOZ CARLOS ENRIQUE', '10420825825', '941715623', NULL, 'UTCUBAMBA', '2026-07-14', 250.00, 45.00, 295.00, 'servicio-374-ITk3t', 'pending', NULL, 'Confirmación', NULL, '2026-07-14 00:46:02', '2026-07-23 20:06:51', NULL),
(375, 1, 'CABRERA MONCADA ABOGADOS & CONSULTORES S.A.C.', 'CABRERA MONCADA ABOGADOS & CONSULTORES S.A.C.', '20559660109', '982206704', NULL, NULL, '2026-07-18', 0.00, 0.00, 0.00, 'servicio-375-ctF94', 'confirmed', NULL, NULL, NULL, '2026-07-18 17:27:53', '2026-07-23 20:06:44', NULL),
(376, 1, 'ACUICULTURA AGRICULTURA Y GANADERIA PERU E.I.R.L.', 'ACUICULTURA AGRICULTURA Y GANADERIA PERU E.I.R.L.', '20601774535', '954447704', NULL, 'www.acuaganperu.com', '2026-07-22', 750.00, 0.00, 750.00, 'servicio-376-tzpzH', 'pending', NULL, NULL, NULL, '2026-07-22 17:49:52', '2026-07-22 17:49:52', NULL),
(377, 1, 'ACUICULTURA AGRICULTURA Y GANADERIA PERU E.I.R.L.', 'ACUICULTURA AGRICULTURA Y GANADERIA PERU E.I.R.L.', '20601774535', '954447704', NULL, 'www.acuaganperu.com', '2026-07-22', 750.00, 0.00, 750.00, 'servicio-377-Y1A67', 'calls', NULL, 'Confirmación', NULL, '2026-07-22 17:50:31', '2026-07-23 20:06:22', NULL),
(378, 1, 'INAQUA DISTRIBUCIONES S.A.C.', 'INAQUA DISTRIBUCIONES S.A.C.', '20611603950', '925859964', NULL, 'AV. COMERCIO NRO. H-9 DPTO. 402 RES. HUANCARO (PARQUE RESIDENCIAL HUANCARO) CUSCO - CUSCO - SANTIAGO', '2026-07-23', 850.00, 0.00, 850.00, 'servicio-378-FYeeM', 'pending', NULL, NULL, NULL, '2026-07-23 15:05:47', '2026-07-23 15:05:47', NULL),
(379, 1, 'EL GANADERO GENETICS E.I.R.L.', 'EL GANADERO GENETICS E.I.R.L.', '20604011397', '938263380', NULL, NULL, '2026-07-30', 850.00, 0.00, 850.00, 'servicio-379-HQkK0', 'pending', NULL, NULL, NULL, '2026-07-30 14:34:54', '2026-07-30 14:34:54', NULL),
(380, 1, 'SERVER LATINO BUSINESS SOLUTIONS S.R.L.', 'SERVER LATINO BUSINESS SOLUTIONS S.R.L.', '20531074514', '938263380', NULL, 'JR. MIGUEL ANCO MZA. CH LOTE. 27 URB. TUNGASUCA RESIDENCIAL LOS TUMIS (CERCA AL COLEGIO CIENTIFICO DEL NORTE) LIMA - LIMA - CARABAYLLO', '2026-07-31', 850.00, 0.00, 850.00, 'servicio-380-fCxbl', 'pending', NULL, NULL, NULL, '2026-07-31 17:32:58', '2026-07-31 17:32:58', NULL),
(381, 1, 'GRUPO EDUCATIVO TALLAN E.I.R.L.', 'GRUPO EDUCATIVO TALLAN E.I.R.L.', '20604477540', '950813402', NULL, 'PIURA', '2026-08-06', 1800.00, 0.00, 1800.00, 'servicio-381-UsXcS', 'pending', NULL, NULL, NULL, '2026-08-06 14:38:07', '2026-08-06 14:38:07', NULL),
(382, 1, 'SERINCON EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - SERINCON E.I.R.L.', 'SERINCON EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA - SERINCON E.I.R.L.', '20602044972', '921140071', NULL, 'CAL.21 DE JUNIO NRO. 454 URB. JOSE GALVEZ LIMA - LIMA - INDEPENDENCIA', '2026-08-06', 1000.00, 0.00, 1000.00, 'servicio-382-Dj11E', 'pending', NULL, 'Confirmación', NULL, '2026-08-06 16:35:34', '2026-08-11 13:03:29', NULL),
(383, 1, 'MOSOQ HUAYRA TRAVEL EIRL.', 'MOSOQ HUAYRA TRAVEL EIRL.', '20615552748', '984263781', NULL, 'WWW.MOSOQHUAYRATRAVEL.COM', '2026-08-10', 930.00, 0.00, 930.00, 'servicio-383-KCuJn', 'in_process', NULL, NULL, NULL, '2026-08-10 20:31:18', '2026-08-11 13:03:12', NULL),
(384, 1, 'QORI GOUDEN BRUG BV', 'QORI GOUDEN BRUG BV', NULL, '+31613870032', NULL, 'HOLANDA - PERÚ', '2026-08-10', 1100.00, 0.00, 1100.00, 'servicio-384-g0k33', 'pending', NULL, 'Confirmación', NULL, '2026-08-10 20:52:26', '2026-08-20 13:32:46', NULL),
(385, 1, 'OTINIANO PEREZ SHEILA EVELYN', 'OTINIANO PEREZ SHEILA EVELYN', '10729511493', '922259377', NULL, NULL, '2026-08-17', 650.00, 0.00, 650.00, 'servicio-385-wzT0E', 'pending', NULL, 'Confirmación', NULL, '2026-08-17 16:29:18', '2026-08-20 13:32:21', NULL),
(386, 1, 'VEGA QUISPE AMADOR', 'VEGA QUISPE AMADOR', '10296176155', '986625685', NULL, 'ALTO SELVA ALEGRE - AREQUIPA', '2026-08-20', 650.00, 0.00, 650.00, 'servicio-386-EqTTM', 'pending', NULL, NULL, NULL, '2026-08-20 14:15:19', '2026-08-20 14:15:19', NULL),
(387, 1, 'ROCOCHOS S.A.C.', 'ROCOCHOS S.A.C.', '20601757959', '998981538', NULL, 'MZA. C LOTE. 15 A.H. RODRIGO FRANCO (ALT LOCAL COMUNAL RODRIGO FRANCO) LIMA - LIMA - SANTIAGO DE SURCO', '2026-08-20', 650.00, 0.00, 650.00, 'servicio-387-tcX3p', 'pending', NULL, 'Confirmación', NULL, '2026-08-20 14:53:34', '2026-08-24 15:33:54', NULL),
(388, 1, 'MULTISERVICIOS GAELSA S.A.C.', 'MULTISERVICIOS GAELSA S.A.C.', '20612495484', '991082409', NULL, 'MZA. F2 LOTE. 20-2 ASC. ASOC.ALAMEDA DEL NORTE (ALT.KM 33.2 DE LA PANAM.NORTE) LIMA - LIMA - PUENTE PIEDRA', '2026-08-20', 650.00, 0.00, 650.00, 'servicio-388-Wfzrf', 'pending', NULL, 'Confirmación', NULL, '2026-08-20 16:02:08', '2026-08-21 13:25:34', NULL),
(389, 1, 'FECOLOGICAL S.A.C.', 'FECOLOGICAL S.A.C.', '20566506875', '964550252', NULL, 'JR. ANDROMEDA NRO. 2662 COO. LOS ANGELES (ALT.PARAD. 21 AV.PROCERES DE LA INDEPEN) LIMA - LIMA - SAN JUAN DE LURIGANCHO', '2026-08-20', 770.00, 0.00, 770.00, 'servicio-389-UKn01', 'pending', NULL, 'Confirmación', NULL, '2026-08-20 23:35:57', '2026-08-24 15:33:31', NULL),
(390, 1, 'CORPORACION PERUANAZO BCP E.I.R.L.', 'CORPORACION PERUANAZO BCP E.I.R.L.', '20610455311', '994888065', NULL, 'JR. PROLONG CANGALLO NRO. 1242 URB. MATUTE LIMA - LIMA - LA VICTORIA', '2026-08-20', 1200.00, 0.00, 1200.00, 'servicio-390-mfCAW', 'pending', NULL, 'Confirmación', NULL, '2026-08-20 23:57:12', '2026-08-24 15:32:55', NULL),
(391, 1, 'INVERSIONES Y GALERIA COMERCIAL LA ELEGANCIA E.I.R.L.- INVERSIONES ELEGANCIA E.I.R.L.', 'INVERSIONES Y GALERIA COMERCIAL LA ELEGANCIA E.I.R.L.- INVERSIONES ELEGANCIA E.I.R.L.', '20603844948', '951527428', NULL, 'AV. PANAMA MZA. P LOTE. 04 A.H. NUEVO PROGRESO (FTE AL MERCADO OLAYA COMPAÑIA DE BOMBERO) PROV. CONST. DEL CALLAO - PROV. CONST. DEL CALLAO - VENTANILLA', '2026-08-21', 750.00, 0.00, 750.00, 'servicio-391-MmbBQ', 'pending', NULL, 'Confirmación', NULL, '2026-08-21 13:19:04', '2026-08-22 15:11:07', NULL),
(392, 1, 'ALMA GROUP CUSCO SOCIEDAD ANONIMA CERRADA - AG CUSCO S.A.C.', 'ALMA GROUP CUSCO SOCIEDAD ANONIMA CERRADA - AG CUSCO S.A.C.', '20605065415', '992276833', NULL, 'MZA. H-3 LOTE. 1A APV. INGENIEROS LARAPA GRANDE (SEGUNDO PARQUE DE LARAPA) CUSCO - CUSCO - SAN SEBASTIAN', '2026-08-21', 1500.00, 0.00, 1500.00, 'servicio-392-XTg5Y', 'pending', NULL, 'Confirmación', NULL, '2026-08-21 14:14:07', '2026-08-24 15:31:25', NULL),
(393, 1, 'COLEGIO DE ABOGADOS DE HUANCAVELICA', 'COLEGIO DE ABOGADOS DE HUANCAVELICA', '20287834692', '996586959', NULL, 'www.colegiodeabogadoshuancavelica.com', '2026-08-22', 850.00, 0.00, 850.00, 'servicio-393-qNAaZ', 'in_process', NULL, NULL, NULL, '2026-08-22 13:42:37', '2026-08-24 15:31:09', NULL),
(394, 1, 'COLEGIO DE ABOGADOS DE HUANCAVELICA', 'COLEGIO DE ABOGADOS DE HUANCAVELICA', '20287834692', '996586959', NULL, 'www.colegiodeabogadoshuancavelica.com', '2026-08-22', 1100.00, 0.00, 1100.00, 'servicio-394-b0bvd', 'in_process', NULL, NULL, NULL, '2026-08-22 13:44:50', '2026-08-24 15:31:04', NULL),
(395, 1, 'INVERSIONES Y SERVICIOS GENERALES INSAC PERU S.A.C.', 'INVERSIONES Y SERVICIOS GENERALES INSAC PERU S.A.C.', '20610439170', '916145360', NULL, 'CAL.MANUEL UBALDE NRO. 1020 P.J. EL PORVENIR LA LIBERTAD - TRUJILLO - EL PORVENIR', '2026-08-22', 650.00, 0.00, 650.00, 'servicio-395-xlMyL', 'pending', NULL, 'Confirmación', NULL, '2026-08-22 16:35:57', '2026-08-24 15:30:43', NULL),
(396, 1, 'ROQASEG S.R.L.', 'ROQASEG S.R.L.', '20533317775', '947182528', NULL, 'https://roqaseg.com.pe/', '2026-08-22', 550.00, 0.00, 550.00, 'servicio-396-qAOFC', 'pending', NULL, 'Confirmación', NULL, '2026-08-22 17:06:49', '2026-08-24 15:28:31', NULL),
(397, 1, 'A & C HNOS INGENIEROS CONSTRUCTORES S.R.L.', 'A & C HNOS INGENIEROS CONSTRUCTORES S.R.L.', '20603438001', '964603555', NULL, 'JR. SAN SEBASTIAN MZA. E LOTE. 7 BAR. EMPRENDEDOR LA PRADERA ANCASH - HUARAZ - HUARAZ', '2026-08-25', 2800.00, 0.00, 2800.00, 'servicio-397-UMiUD', 'pending', NULL, NULL, NULL, '2026-08-25 15:23:41', '2026-08-25 15:23:41', NULL),
(398, 1, 'A & C HNOS INGENIEROS CONSTRUCTORES S.R.L.', 'A & C HNOS INGENIEROS CONSTRUCTORES S.R.L.', '20603438001', '964603555', NULL, 'JR. SAN SEBASTIAN MZA. E LOTE. 7 BAR. EMPRENDEDOR LA PRADERA ANCASH - HUARAZ - HUARAZ', '2026-08-25', 3200.00, 0.00, 3200.00, 'servicio-398-HMXg6', 'in_process', NULL, 'Confirmación', NULL, '2026-08-25 15:24:05', '2026-08-31 15:07:46', NULL),
(399, 1, 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', 'DEL SOLAR TRAVEL AGENCIA DE VIAJES E.I.R.L.', '20604154848', '912160827', 'viacomunicativa1@gmail.com', 'CAL.CAPIRONA NRO. 230 URB. FEDERICO VILLARREAL LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-08-26', 2500.00, 0.00, 2500.00, 'servicio-399-fDGOq', 'pending', NULL, 'Confirmación', NULL, '2026-08-26 00:40:38', '2026-08-31 15:07:53', NULL),
(400, 1, 'AIP AUTOMATIZACION INDUSTRIAL E.I.R.L.', 'AIP AUTOMATIZACION INDUSTRIAL E.I.R.L.', '20455544140', '947283907', NULL, 'AV. ARGENTINA MZA. K LOTE. 13 ASC. APTASA AREQUIPA - AREQUIPA - CERRO COLORADO', '2026-08-26', 850.00, 0.00, 850.00, 'servicio-400-1EGPR', 'pending', NULL, 'Confirmación', NULL, '2026-08-26 13:38:07', '2026-08-29 13:58:12', NULL),
(401, 1, 'TAHUANTINSUYO TOUR SOCIEDAD ANONIMA CERRADA', 'TAHUANTINSUYO TOUR SOCIEDAD ANONIMA CERRADA', '20559125726', '959843192', NULL, 'PJ. PORTAL DE SAN AGUSTIN NRO. 133 INT. B AREQUIPA - AREQUIPA - AREQUIPA', '2026-08-26', 1400.00, 0.00, 1400.00, 'servicio-401-lX2hA', 'pending', NULL, 'Confirmación', NULL, '2026-08-26 14:38:21', '2026-08-29 13:57:44', NULL),
(402, 1, 'fghfghfghfghfghfgh', 'fghfghfghfghfghfgh', 'fghgfhfghgf', 'fghgfhfghfg', 'fghfghfghfg@dfgdfgfdg', 'fghfghfghfgh', '2026-08-31', 500.00, 0.00, 500.00, 'servicio-402-CTNZ5', 'pending', NULL, NULL, NULL, '2026-08-31 04:33:59', '2026-08-31 15:06:41', '2026-08-31 15:06:41'),
(403, 1, 'QHAPAQ ADVENTURES E.I.R.L.', 'QHAPAQ ADVENTURES E.I.R.L.', '20607891941', '998666667', NULL, 'CAL.CAJAMARCA NRO. 243 PUNO (A LADO DE LA ESCUELA 7005) PUNO - PUNO - PUNO', '2026-08-31', 650.00, 0.00, 650.00, 'servicio-403-CAVyt', 'pending', NULL, NULL, NULL, '2026-08-31 16:34:57', '2026-08-31 16:34:57', NULL),
(404, 1, 'MV SOLUTIONS GRIFOS E.I.R.L. - MV SOLUTIONS G. R.I.R.L.', 'MV SOLUTIONS GRIFOS E.I.R.L. - MV SOLUTIONS G. R.I.R.L.', '20603220499', '966968142', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-404-btJGg', 'pending', NULL, NULL, NULL, '2026-08-31 16:37:31', '2026-08-31 16:37:31', NULL),
(405, 1, 'OPHTALMIC CENTER E.I.R.L.', 'OPHTALMIC CENTER E.I.R.L.', '20198145646', '996827080', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-405-WsJNf', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 16:50:57', '2026-09-08 14:07:55', NULL),
(406, 1, 'GRUPO VELOZZ SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', 'GRUPO VELOZZ SOCIEDAD COMERCIAL DE RESPONSABILIDAD LIMITADA', '20610870849', '992812284', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-406-MALCz', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 16:51:53', '2026-09-08 14:07:25', NULL),
(407, 1, 'CASTILLA VALDIVIA SARA', 'CASTILLA VALDIVIA SARA', '10413948971', '949251771', NULL, NULL, '2026-08-31', 750.00, 0.00, 750.00, 'servicio-407-K1Q9L', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 17:00:32', '2026-09-08 14:07:02', NULL),
(408, 1, 'SEMAYMAR E.I.R.L.', 'SEMAYMAR E.I.R.L.', '20558125609', '958941131', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-408-w1RFP', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 17:01:44', '2026-09-08 14:05:33', NULL),
(409, 1, 'PANAMERICAN TRADING S A', 'PANAMERICAN TRADING S A', '20101192947', '917769953', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-409-Ecaz9', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 17:02:43', '2026-09-08 14:05:13', NULL),
(410, 1, 'ISIA LARICO SONIA MARIZELA', 'ISIA LARICO SONIA MARIZELA', '10418210805', '926057941', NULL, NULL, '2026-08-31', 650.00, 0.00, 650.00, 'servicio-410-f5d3S', 'pending', NULL, 'Confirmación', NULL, '2026-08-31 17:07:05', '2026-09-08 14:04:18', NULL),
(411, 1, 'EL GANADERO GENETICS E.I.R.L.', 'EL GANADERO GENETICS E.I.R.L.', NULL, '938263380', NULL, NULL, '2026-09-01', 339.00, 0.00, 339.00, 'servicio-411-rFzgv', 'completed', NULL, NULL, NULL, '2026-09-01 21:55:43', '2026-09-08 14:04:11', NULL),
(412, 1, 'GRUPO FLORES SA', 'GRUPO FLORES SA', NULL, '946195069', NULL, NULL, '2026-09-03', 6500.00, 0.00, 6500.00, 'servicio-412-E90rg', 'pending', NULL, NULL, NULL, '2026-09-03 16:44:13', '2026-09-03 16:44:13', NULL),
(413, 1, 'ROBOCHIP', 'ROBOCHIP', NULL, '941887268', NULL, NULL, '2026-09-06', 600.00, 0.00, 600.00, 'servicio-413-mb8Og', 'in_process', NULL, NULL, NULL, '2026-09-06 22:21:30', '2026-09-08 14:04:02', NULL),
(414, 1, 'ASOCIACION DE CONCILIADORES Y ARBITROS DE LA PROVINCIA DE CHICLAYO - CHICLAYO CONCILIA', 'ASOCIACION DE CONCILIADORES Y ARBITROS DE LA PROVINCIA DE CHICLAYO - CHICLAYO CONCILIA', '20611702931', '936321458', NULL, 'CAL.PROLONGACION BOLOGNESI NRO. C-15 URB. LAS BRISAS LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-09-07', 1130.00, 0.00, 1130.00, 'servicio-414-MxsGn', 'in_process', NULL, NULL, NULL, '2026-09-07 16:08:00', '2026-09-12 14:48:34', NULL),
(415, 1, 'AUTOMATIZACION Y CONTROL EN LA TECNOLOGIA E.I.R.L.', 'AUTOMATIZACION Y CONTROL EN LA TECNOLOGIA E.I.R.L.', '20601096391', '991056333', NULL, '--AMAZONAS MZA. 69 LOTE. 31 LAS PALMERAS (A DOS CUADRA DE PLAZA) LA LIBERTAD - PACASMAYO - PACASMAYO', '2026-09-08', 600.00, 0.00, 600.00, 'servicio-415-ph6k2', 'in_process', NULL, 'Confirmación', NULL, '2026-09-08 18:21:55', '2026-09-22 14:33:37', NULL),
(416, 1, 'MOTEURS S.A.C.', 'MOTEURS S.A.C.', '20610419501', '999982622', NULL, 'https://moteursperu.com/', '2026-09-17', 1750.00, 0.00, 1750.00, 'servicio-416-ciBIZ', 'pending', NULL, 'Confirmación', NULL, '2026-09-17 15:35:49', '2026-09-21 14:34:57', NULL),
(417, 1, 'FABRICA MAQUINARIAS AGRICOLAS E.I.R.L', 'FABRICA MAQUINARIAS AGRICOLAS E.I.R.L', '20486093251', '964964249', NULL, 'JR. AREQUIPA NRO. 2868 (ALT. PARQUE INDUISTRIAL) JUNIN - HUANCAYO - EL TAMBO', '2026-09-18', 750.00, 0.00, 750.00, 'servicio-417-09Ppe', 'pending', NULL, 'Confirmación', NULL, '2026-09-18 13:41:47', '2026-09-21 14:34:53', NULL),
(418, 1, 'QORI ANDES', 'QORI ANDES', NULL, '942684051', NULL, NULL, '2026-09-19', 750.00, 0.00, 750.00, 'servicio-418-qdHvO', 'in_process', NULL, NULL, NULL, '2026-09-19 18:32:53', '2026-09-21 14:34:28', NULL),
(419, 1, 'OLARTE OCHOA JEAN PAUL', 'OLARTE OCHOA JEAN PAUL', '10402327877', '940186927', NULL, 'CUSCO', '2026-09-21', 650.00, 0.00, 650.00, 'servicio-419-aOWUg', 'denied', NULL, 'Confirmación', NULL, '2026-09-21 13:54:11', '2026-09-30 13:45:03', NULL),
(420, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-09-24', 200.00, 0.00, 200.00, 'servicio-420-VKstQ', 'pending', NULL, NULL, NULL, '2026-09-24 04:49:55', '2026-09-25 13:22:11', '2026-09-25 13:22:11'),
(421, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-09-24', 2540.00, 0.00, 2540.00, 'servicio-421-vbNQa', 'pending', NULL, NULL, NULL, '2026-09-24 23:25:16', '2026-09-25 13:22:15', '2026-09-25 13:22:15'),
(422, 1, 'LOPEZ SERVICIOS AMBIENTALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'LOPEZ SERVICIOS AMBIENTALES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20434806934', '957458086', NULL, 'MZA. M LOTE. 16 URB. MONTEBELLO AREQUIPA - AREQUIPA - CERRO COLORADO', '2026-09-25', 550.00, 0.00, 550.00, 'servicio-422-4OGzz', 'pending', NULL, 'Confirmación', NULL, '2026-09-25 16:52:17', '2026-09-30 15:17:56', NULL),
(423, 1, 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', '20615091589', NULL, NULL, 'CAL.MANUEL ARTEAGA NRO. 489 P.J. JOSÉ OLAYA LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-09-25', 650.00, 0.00, 650.00, 'servicio-423-mZcua', 'pending', NULL, 'Confirmación', NULL, '2026-09-25 19:39:12', '2026-09-30 15:18:14', NULL),
(424, 1, 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', '20615091589', '937019969', NULL, 'CAL.MANUEL ARTEAGA NRO. 489 P.J. JOSÉ OLAYA LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-09-25', 650.00, 0.00, 650.00, 'servicio-424-tQLVw', 'pending', NULL, NULL, NULL, '2026-09-25 19:39:29', '2026-09-28 15:17:38', '2026-09-28 15:17:38'),
(425, 1, 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', '20615091589', '937019969', NULL, 'CAL.MANUEL ARTEAGA NRO. 489 P.J. JOSÉ OLAYA LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-09-25', 1030.00, 0.00, 1030.00, 'servicio-425-S3TR6', 'pending', NULL, NULL, NULL, '2026-09-25 21:45:06', '2026-09-28 15:17:32', '2026-09-28 15:17:32'),
(426, 1, 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', 'EDIFICA SOLUCIONES INTEGRALES S.A.C.', '20615091589', '964548075', NULL, 'CAL.MANUEL ARTEAGA NRO. 489 P.J. JOSÉ OLAYA LAMBAYEQUE - CHICLAYO - CHICLAYO', '2026-09-25', 1030.00, 0.00, 1030.00, 'servicio-426-UuNix', 'pending', NULL, NULL, NULL, '2026-09-25 21:45:50', '2026-09-28 15:17:28', '2026-09-28 15:17:28'),
(427, 1, 'EMPRESA DE SERVICIOS AVENTURAS PERU E.I.R.L.', 'EMPRESA DE SERVICIOS AVENTURAS PERU E.I.R.L.', '206101339509', '940933073', NULL, 'CAR.S. N KM. 07 CAS. C.P. COYLLUR (PARADERO DE LINIA 15) ANCASH - HUARAZ - HUARAZ', '2026-09-29', 550.00, 0.00, 550.00, 'servicio-427-5ENfH', 'pending', NULL, 'Confirmación', NULL, '2026-09-29 17:36:26', '2026-09-30 15:18:26', NULL),
(428, 1, 'RUTAS AEREAS S.A.C.', 'RUTAS AEREAS S.A.C.', '20601546231', '976578916', NULL, 'AV. NICOLAS AYLLON NRO. 5304 INT. 379 (C.C 21 DE JULIO) LIMA - LIMA - ATE', '2026-09-30', 750.00, 0.00, 750.00, 'servicio-428-5PUgu', 'pending', NULL, 'Confirmación', NULL, '2026-09-30 14:27:53', '2026-09-30 15:18:44', NULL),
(429, 1, 'CORPORACION LAS INDUSTRIAS J & S DIAZ E.I.R.L.', 'CORPORACION LAS INDUSTRIAS J & S DIAZ E.I.R.L.', '20607962899', '980057385', NULL, 'JR. LIBERTAD NRO. SN URB. CENTRO DE HUARI (CENTRO DE HUARI) ANCASH - HUARI - HUARI', '2026-10-02', 650.00, 0.00, 650.00, 'servicio-429-JkEX2', 'pending', NULL, 'Confirmación', NULL, '2026-10-02 14:49:14', '2026-10-09 17:31:10', NULL),
(430, 1, 'ENERQUALIX PERU S.A.C.', 'ENERQUALIX PERU S.A.C.', '20616606230', '960 769 861', NULL, 'MZA. E LOTE. 15 URB. PARQUES DE LURIN LIMA - LIMA - LURIN', '2026-10-08', 750.00, 0.00, 750.00, 'servicio-430-UkaFp', 'pending', NULL, 'Confirmación', NULL, '2026-10-08 15:47:37', '2026-10-09 17:30:11', NULL),
(431, 1, 'MULTIRAYA FASHION HOUSE E.I.R.L.', 'MULTIRAYA FASHION HOUSE E.I.R.L.', '20615745643', '955 865 663', NULL, 'AV. EL MILAGRO MZA. 12 LOTE. 21 P.J. EL MILAGRO LA LIBERTAD - TRUJILLO - HUANCHACO', '2026-10-12', 849.98, 0.00, 849.98, 'servicio-431-DFclK', 'in_process', NULL, NULL, NULL, '2026-10-12 22:04:41', '2026-10-13 15:49:39', NULL),
(432, 1, 'JJC CONSULTORIA & CONSTRUCCION JR S.A.C.', 'JJC CONSULTORIA & CONSTRUCCION JR S.A.C.', '20600432894', '959 006 312', NULL, 'MZA. Q LOTE. 15 URB. NUEVO PERU (A 3 CDRAS DEL BADEN, CERCA PQ NUEVO PERU) AREQUIPA - AREQUIPA - PAUCARPATA', '2026-10-12', 1500.00, 0.00, 1500.00, 'servicio-432-Y1Kig', 'pending', NULL, 'Confirmación', NULL, '2026-10-12 22:28:26', '2026-10-13 15:49:44', NULL),
(433, 1, 'FACTORIA ACOSTA & GUERRA SERVICIOS GENERALES S.A.C. - FACTORIA A & G S.A.C.', 'FACTORIA ACOSTA & GUERRA SERVICIOS GENERALES S.A.C. - FACTORIA A & G S.A.C.', '20603863632', '+51 966 629 221', NULL, 'AV. GRAN CHIMU NRO. 604 P.J. LA ESPERANZA LA LIBERTAD - TRUJILLO - LA ESPERANZA', '2026-10-14', 600.00, 0.00, 600.00, 'servicio-433-YX7bh', 'pending', NULL, NULL, NULL, '2026-10-14 20:31:48', '2026-10-14 20:31:48', NULL),
(434, 1, 'AGRO INNOVACIÓN', 'AGRO INNOVACIÓN', NULL, '+51 997 272 128', NULL, NULL, '2026-10-14', 850.00, 0.00, 850.00, 'servicio-434-nNYZ0', 'pending', NULL, 'Confirmación', NULL, '2026-10-14 20:34:32', '2026-10-15 14:18:26', '2026-10-15 14:18:26'),
(435, 1, 'AGRO INNOVACIÓN', 'AGRO INNOVACIÓN', NULL, '+51 997 272 128', NULL, NULL, '2026-10-14', 850.00, 0.00, 850.00, 'servicio-435-nuvLN', 'pending', NULL, NULL, NULL, '2026-10-14 20:35:12', '2026-10-14 20:35:12', NULL),
(436, 1, 'NH MANIOBRAS & EQUIPOS PERU S.A.C.', 'NH MANIOBRAS & EQUIPOS PERU S.A.C.', '20608954148', '+51 965 873 104', NULL, 'AV. CHANCHAMAYO NRO. 1023 BAR. SAN JOSE CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-10-14', 350.00, 0.00, 350.00, 'servicio-436-Go6ci', 'pending', NULL, 'Confirmación', NULL, '2026-10-14 21:19:09', '2026-10-15 14:18:33', NULL),
(437, 1, 'CONSTRUCTORA APELO E.I.R.L.', 'CONSTRUCTORA APELO E.I.R.L.', '20607935816', '963982212', NULL, 'JR. 28 DE JULIO NRO. 374 HUANUCO HUANUCO - HUANUCO - HUANUCO', '2026-10-16', 700.00, 0.00, 700.00, 'servicio-437-QGr1N', 'pending', NULL, 'Confirmación', NULL, '2026-10-16 17:09:16', '2026-10-19 13:46:58', NULL),
(438, 1, 'CORPORACION CONFORT BEAL PERU SOCIEDAD ANONIMA CERRADA', 'CORPORACION CONFORT BEAL PERU SOCIEDAD ANONIMA CERRADA', '20608527746', '+51 951 553 590', NULL, 'JR. CAHUIDE NRO. 355 BAR. MANCO CAPAC PUNO - SAN ROMAN - JULIACA', '2026-10-16', 750.00, 0.00, 750.00, 'servicio-438-yYWhd', 'pending', NULL, 'Confirmación', NULL, '2026-10-16 17:29:05', '2026-10-19 13:46:14', NULL),
(439, 1, 'E & Z MOVILSS S.R.L.', 'E & Z MOVILSS S.R.L.', '20602836097', '932631165', NULL, 'JR. ASAMBLEA NRO. 143 CERCADO AYACUCHO - HUAMANGA - AYACUCHO', '2026-10-16', 849.97, 0.00, 849.97, 'servicio-439-EX2mL', 'pending', NULL, 'Confirmación', NULL, '2026-10-16 23:01:35', '2026-10-19 13:45:48', NULL),
(440, 1, 'INGEPROM S.A.C.', 'INGEPROM S.A.C.', '20521329751', '965454166', NULL, 'AV. ACAPULCO MZA. G LOTE. 12 COO. MANYLSA LIMA - LIMA - ATE', '2026-10-19', 549.93, 0.00, 549.93, 'servicio-440-XTC2Q', 'pending', NULL, NULL, NULL, '2026-10-19 16:37:43', '2026-10-19 16:37:43', NULL),
(441, 1, 'COMPAÑIA DE TELECOMUNICACIONES TELREDSAT SOCIEDAD ANONIMA CERRADA - TELREDSAT S.A.C.', 'COMPAÑIA DE TELECOMUNICACIONES TELREDSAT SOCIEDAD ANONIMA CERRADA - TELREDSAT S.A.C.', '20520524836', '985105907', NULL, 'NICOLAS AYLLON NRO. 2014 LOS AYLLUS LIMA - LIMA - ATE', '2026-10-19', 749.99, 0.00, 749.99, 'servicio-441-43Eju', 'pending', NULL, NULL, NULL, '2026-10-19 16:50:21', '2026-10-19 16:50:21', NULL),
(442, 1, 'EL GANADERO GENETICS E.I.R.L.', 'EL GANADERO GENETICS E.I.R.L.', '20604011397', '983263380', NULL, 'JR. MIGUEL ANCO MZA. CH LOTE. 27 URB. TUNGASUCA LIMA - LIMA - CARABAYLLO', '2026-10-20', 320.00, 0.00, 320.00, 'servicio-442-mwRpk', 'pending', NULL, NULL, NULL, '2026-10-20 17:44:13', '2026-10-20 17:44:13', NULL),
(443, 1, 'EL GANADERO GENETICS E.I.R.L.', 'EL GANADERO GENETICS E.I.R.L.', '20604011397', '938263380', NULL, 'JR. MIGUEL ANCO MZA. CH LOTE. 27 URB. TUNGASUCA LIMA - LIMA - CARABAYLLO', '2026-10-20', 320.00, 0.00, 320.00, 'servicio-443-9S1jr', 'pending', NULL, NULL, NULL, '2026-10-20 17:44:51', '2026-10-20 17:44:51', NULL),
(444, 1, 'fgsdg', 'fgsdg', 'dfgdfg', 'fdgdfg', 'dfgdf@dfgdfg', 'dgfdfg', '2026-10-20', 0.00, 0.00, 0.00, 'servicio-444-jyUyq', 'pending', NULL, NULL, NULL, '2026-10-20 18:07:48', '2026-10-26 13:06:55', '2026-10-26 13:06:55'),
(445, 1, 'ROCOCHOS S.A.C.', 'ROCOCHOS S.A.C.', 'ROCOCHOS S.A.C.', '998 981 538', NULL, 'MZA. C LOTE. 15 A.H. RODRIGO FRANCO (ALT LOCAL COMUNAL RODRIGO FRANCO) LIMA - LIMA - SANTIAGO DE SURCO', '2026-10-21', 1550.00, 0.00, 1550.00, 'servicio-445-8lv6L', 'pending', NULL, NULL, NULL, '2026-10-21 14:35:46', '2026-10-21 14:35:46', NULL),
(446, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-10-21', 540.00, 0.00, 540.00, 'servicio-446-tpv1G', 'pending', NULL, NULL, NULL, '2026-10-21 21:45:51', '2026-10-26 13:06:48', '2026-10-26 13:06:48'),
(447, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-10-21', 540.00, 0.00, 540.00, 'servicio-447-Y56bW', 'pending', NULL, NULL, NULL, '2026-10-21 21:46:13', '2026-10-26 13:06:42', '2026-10-26 13:06:42'),
(448, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-10-21', 8760.00, 0.00, 8760.00, 'servicio-448-XZdua', 'pending', NULL, NULL, NULL, '2026-10-21 21:55:47', '2026-10-26 13:06:37', '2026-10-26 13:06:37'),
(449, 1, 'A & R CENTRO DE CAPACITACION Y CONSULTORIA E.I.R.L.', 'A & R CENTRO DE CAPACITACION Y CONSULTORIA E.I.R.L.', '20601141770', '976574846', NULL, 'CAL.ATAHUALPA NRO. 440 PIURA - SECHURA - SECHURA', '2026-10-21', 850.00, 0.00, 850.00, 'servicio-449-wkOhp', 'pending', NULL, NULL, NULL, '2026-10-21 23:32:59', '2026-10-26 13:06:24', '2026-10-26 13:06:24'),
(450, 1, 'A & R CENTRO DE CAPACITACION Y CONSULTORIA E.I.R.L.', 'A & R CENTRO DE CAPACITACION Y CONSULTORIA E.I.R.L.', '20601141770', '976574846', NULL, 'CAL.ATAHUALPA NRO. 440 PIURA - SECHURA - SECHURA', '2026-10-21', 850.00, 0.00, 850.00, 'servicio-450-JENCJ', 'completed', NULL, 'Confirmación', NULL, '2026-10-21 23:33:27', '2026-10-26 13:06:16', NULL),
(451, 1, 'SHOES LION\'S CORPORATION S.A.', 'SHOES LION\'S CORPORATION S.A.', '20172837400', NULL, NULL, 'JR. MONTERREY NRO. 170 URB. CHACARILLA DEL ESTANQUE (TIENDA 53) LIMA - LIMA - SANTIAGO DE SURCO', '2026-10-22', 750.00, 0.00, 750.00, 'servicio-451-imHBS', 'pending', NULL, 'Confirmación', NULL, '2026-10-22 21:09:05', '2026-10-26 13:05:27', NULL),
(452, 1, 'BYOCLEAN INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', 'BYOCLEAN INVERSIONES EMPRESA INDIVIDUAL DE RESPONSABILIDAD LIMITADA', '20603133995', '984 957 125', NULL, 'AV. TULLUMAYO NRO. 545 (FRENTE A LIMACPAMPA GRANDE) CUSCO - CUSCO - CUSCO', '2026-10-22', 750.00, 0.00, 750.00, 'servicio-452-jp5BL', 'pending', NULL, 'Confirmación', NULL, '2026-10-22 22:15:32', '2026-10-26 13:04:11', NULL),
(453, 1, 'NARRO SERVICIOS GENERALES S.R.L.', 'NARRO SERVICIOS GENERALES S.R.L.', '20602596126', '+51 951 043 606', NULL, 'PRO.LOS ANDES NRO. 124 BAR. SAN MARTIN (CERCA A UNIMAQ) CAJAMARCA - CAJAMARCA - CAJAMARCA', '2026-10-23', 650.00, 0.00, 650.00, 'servicio-453-UdTi5', 'calls', NULL, 'Confirmación', NULL, '2026-10-23 13:51:28', '2026-10-28 17:10:08', NULL),
(454, 1, 'IDROGO GALVEZ IDELSO', 'IDROGO GALVEZ IDELSO', '10472248028', '943012346', NULL, NULL, '2026-10-23', 970.00, 0.00, 970.00, 'servicio-454-h94hv', 'pending', NULL, 'Confirmación', NULL, '2026-10-23 16:02:46', '2026-10-26 13:03:22', NULL),
(455, 1, 'MAYANGA MOGOLLON JHONN RONALD', 'MAYANGA MOGOLLON JHONN RONALD', '10430704449', '918477719', NULL, 'TUMBES', '2026-10-23', 649.99, 0.00, 649.99, 'servicio-455-aJYeU', 'pending', NULL, 'Confirmación', NULL, '2026-10-23 16:21:23', '2026-11-04 23:14:50', NULL),
(456, 1, 'MAYANGA MOGOLLON JHONN RONALD', 'MAYANGA MOGOLLON JHONN RONALD', '10430704449', '918477719', NULL, 'TUMBES', '2026-10-23', 649.99, 0.00, 649.99, 'servicio-456-dTRQW', 'pending', NULL, NULL, NULL, '2026-10-23 16:21:27', '2026-10-26 13:03:17', '2026-10-26 13:03:17'),
(457, 1, 'MAYANGA MOGOLLON JHONN RONALD', 'MAYANGA MOGOLLON JHONN RONALD', '10430704449', '918477719', NULL, 'TUMBES', '2026-10-23', 649.99, 0.00, 649.99, 'servicio-457-90G4f', 'pending', NULL, NULL, NULL, '2026-10-23 16:21:31', '2026-10-26 13:03:06', '2026-10-26 13:03:06'),
(458, 1, 'MAYANGA MOGOLLON JHONN RONALD', 'MAYANGA MOGOLLON JHONN RONALD', '10430704449', '918477719', NULL, 'TUMBES', '2026-10-23', 930.00, 0.00, 930.00, 'servicio-458-VRD9u', 'pending', NULL, 'Confirmación', NULL, '2026-10-23 16:22:13', '2026-10-26 13:03:12', '2026-10-26 13:03:12'),
(459, 1, 'INVERSIONES ATLANTIS GRAFF E.I.R.L.', 'INVERSIONES ATLANTIS GRAFF E.I.R.L.', '20486989131', '933137048', NULL, 'JR. AREQUIPA NRO. 227 HUANCAYO CERCADO (ENTRE CUZCO Y AYACUCHO) JUNIN - HUANCAYO - HUANCAYO', '2026-10-23', 750.00, 0.00, 750.00, 'servicio-459-dgtDm', 'denied', NULL, 'Confirmación', NULL, '2026-10-23 18:07:22', '2026-10-28 17:09:56', NULL),
(460, 1, 'DIGITAL TECHNOLOGY AND INNOVATION SOCIEDAD ANONIMA CERRADA', 'DIGITAL TECHNOLOGY AND INNOVATION SOCIEDAD ANONIMA CERRADA', '20605168036', '941984077', NULL, 'CAL.JOSE SUCRE MZA. G LOTE. 7 P.J. ERNESTO VILCHEZ ALARCON LAMBAYEQUE - FERREÑAFE - FERREÑAFE', '2026-10-26', 750.00, 0.00, 750.00, 'servicio-460-1PDlk', 'pending', NULL, NULL, NULL, '2026-10-26 21:07:18', '2026-10-28 17:09:42', '2026-10-28 17:09:42'),
(461, 1, 'DIGITAL TECHNOLOGY AND INNOVATION SOCIEDAD ANONIMA CERRADA', 'DIGITAL TECHNOLOGY AND INNOVATION SOCIEDAD ANONIMA CERRADA', '20605168036', '941984077', NULL, 'CAL.JOSE SUCRE MZA. G LOTE. 7 P.J. ERNESTO VILCHEZ ALARCON LAMBAYEQUE - FERREÑAFE - FERREÑAFE', '2026-10-26', 1030.00, 0.00, 1030.00, 'servicio-461-9DRtj', 'pending', NULL, 'Confirmación', NULL, '2026-10-26 21:07:53', '2026-10-28 17:08:49', NULL),
(462, 1, 'GRUPO ECONOMICO FLORES S.A.', 'GRUPO ECONOMICO FLORES S.A.', '20612289230', '+51 946 195 069', NULL, 'MZA. H LOTE. 3 URB. ALFONSO COBIAN (PISO 5) LIMA - LIMA - CHACLACAYO', '2026-10-27', 3470.00, 0.00, 3470.00, 'servicio-462-s1KDV', 'pending', NULL, 'Confirmación', NULL, '2026-10-27 22:05:48', '2026-11-04 23:12:52', NULL),
(463, 1, 'ELECTROBOMBAS SUMERGIBLES ESTACIONARIAS', 'ELECTROBOMBAS SUMERGIBLES ESTACIONARIAS', '20', '994689725', NULL, 'LIMA', '2026-10-27', 850.00, 0.00, 850.00, 'servicio-463-carlB', 'pending', NULL, NULL, NULL, '2026-10-27 23:27:59', '2026-10-27 23:27:59', NULL),
(464, 1, 'SUMINISTROS AUTOFAST S.A.C.', 'SUMINISTROS AUTOFAST S.A.C.', '20611849622', '+51 902 947 642', NULL, 'TRUJILLO', '2026-10-28', 1700.00, 0.00, 1700.00, 'servicio-464-ouUI4', 'pending', NULL, 'Confirmación', NULL, '2026-10-28 17:23:40', '2026-11-04 23:10:36', NULL),
(465, 1, 'NETGLOBAL HARDSOFT S.A.C.', 'NETGLOBAL HARDSOFT S.A.C.', '20615615073', '+51 988 994 669', NULL, 'JR. SANTO TORIBIO DE MOGROVEJO NRO. 216 URB. SAN DIEGO ET. UNO LIMA - LIMA - SAN MARTIN DE PORRES', '2026-10-30', 550.00, 0.00, 550.00, 'servicio-465-FCz5F', 'pending', NULL, 'Confirmación', NULL, '2026-10-30 17:47:55', '2026-11-04 23:12:05', NULL),
(466, 1, 'via comunicativa', 'via comunicativa', NULL, '936613758', 'vcimagenpublicidad@gmail.com', 'Tacna 629 - Chcilayo', '2026-11-02', 22.00, 0.00, 22.00, 'servicio-466-E6sCW', 'pending', NULL, NULL, NULL, '2026-11-02 15:49:55', '2026-11-04 23:10:19', '2026-11-04 23:10:19'),
(467, 1, 'ARQFORM SAC', 'ARQFORM SAC', '20515925229', '967768207', NULL, 'JR. SAENZ PEÑA NRO. 185 DPTO. 1106 LIMA - LIMA - MAGDALENA DEL MAR', '2026-11-02', 750.00, 0.00, 750.00, 'servicio-467-goKJg', 'pending', NULL, 'Confirmación', NULL, '2026-11-02 22:27:17', '2026-11-04 23:09:28', NULL),
(468, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-11-03', 0.00, 0.00, 0.00, 'servicio-468-xpHqj', 'pending', NULL, NULL, NULL, '2026-11-03 14:00:54', '2026-11-03 14:00:54', NULL),
(469, 1, 'CORPORACION DASHLIM E.I.R.L.', 'CORPORACION DASHLIM E.I.R.L.', '20610259767', '936282922', NULL, 'JR. MARISCAL LUIS JOSE DE ORBEGOSO NRO. 1254 URB. AZCONA LIMA - LIMA - BREÑA', '2026-11-03', 0.00, 0.00, 0.00, 'servicio-469-iNMDR', 'pending', NULL, NULL, NULL, '2026-11-03 20:16:50', '2026-11-04 23:09:18', '2026-11-04 23:09:18'),
(470, 1, 'CORPORACION DASHLIM E.I.R.L.', 'CORPORACION DASHLIM E.I.R.L.', '20610259767', '936282922', NULL, 'JR. MARISCAL LUIS JOSE DE ORBEGOSO NRO. 1254 URB. AZCONA LIMA - LIMA - BREÑA', '2026-11-03', 280.00, 0.00, 280.00, 'servicio-470-NgjLa', 'completed', NULL, NULL, NULL, '2026-11-03 20:18:04', '2026-11-04 23:09:12', NULL),
(471, 1, 'CORPORACION DASHLIM E.I.R.L.', 'CORPORACION DASHLIM E.I.R.L.', '20610259767', '+51 936 282 922', NULL, 'JR. MARISCAL LUIS JOSE DE ORBEGOSO NRO. 1254 URB. AZCONA LIMA - LIMA - BREÑA', '2026-11-03', 280.00, 0.00, 280.00, 'servicio-471-A5XGd', 'pending', NULL, NULL, NULL, '2026-11-03 22:21:07', '2026-11-03 22:21:07', NULL),
(472, 1, 'DEYVI OVIEDO', 'DEYVI OVIEDO', NULL, '956757344', NULL, 'AREQUIPA', '2026-11-05', 650.00, 0.00, 650.00, 'servicio-472-fW4CS', 'pending', NULL, 'Confirmación', NULL, '2026-11-05 20:14:48', '2026-11-07 14:35:47', NULL),
(473, 1, 'MACROSS INGENIERIA Y SERVICIOS S.A.C.', 'MACROSS INGENIERIA Y SERVICIOS S.A.C.', '20455169977', '934363424', NULL, 'AREQUIPA', '2026-11-05', 750.00, 0.00, 750.00, 'servicio-473-S0EXA', 'pending', NULL, NULL, NULL, '2026-11-05 22:11:03', '2026-11-05 22:11:03', NULL),
(474, 1, 'SEMPROTEC AGRICOLA S.A.C.', 'SEMPROTEC AGRICOLA S.A.C.', '20600873033', '998785651', NULL, 'CAL.BUENOS AIRES NRO. 148 INT. 101 LIMA - LIMA - MIRAFLORES', '2026-11-06', 750.00, 0.00, 750.00, 'servicio-474-SFqLQ', 'multiple_calls', NULL, NULL, NULL, '2026-11-06 13:52:35', '2026-11-06 16:09:37', NULL),
(475, 1, 'EGUSQUIZA OLIVAS HUGO ALEJANDRO', 'EGUSQUIZA OLIVAS HUGO ALEJANDRO', '10085561001', NULL, NULL, 'HOTEL SAN PEDRO', '2026-11-06', 750.00, 0.00, 750.00, 'servicio-475-DLVCH', 'pending', NULL, NULL, NULL, '2026-11-06 14:12:37', '2026-11-06 14:12:37', NULL),
(476, 1, 'EGUSQUIZA OLIVAS HUGO ALEJANDRO', 'EGUSQUIZA OLIVAS HUGO ALEJANDRO', '10085561001', '996118027', NULL, 'HOTEL SAN PEDRO', '2026-11-06', 750.00, 0.00, 750.00, 'servicio-476-rC8tl', 'pending', NULL, 'Confirmación', NULL, '2026-11-06 14:13:03', '2026-11-07 14:35:20', NULL),
(477, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-11-06', 55.00, 0.00, 55.00, 'servicio-477-QpF1b', 'pending', NULL, NULL, NULL, '2026-11-06 16:42:30', '2026-11-18 22:23:32', '2026-11-18 22:23:32'),
(478, 1, 'DASLAB E.I.R.L.', 'DASLAB E.I.R.L.', '20609606682', '+51 958 817 758', NULL, NULL, '2026-11-06', 1300.00, 0.00, 1300.00, 'servicio-478-XkzTE', 'pending', NULL, NULL, NULL, '2026-11-06 23:59:29', '2026-11-07 14:34:44', '2026-11-07 14:34:44'),
(479, 1, 'DAS', 'DAS', NULL, NULL, NULL, NULL, '2026-11-07', 0.00, 0.00, 0.00, 'servicio-479-IHAw2', 'pending', NULL, NULL, NULL, '2026-11-07 00:17:57', '2026-11-07 14:34:39', '2026-11-07 14:34:39'),
(480, 1, 'DAS', 'DAS', NULL, NULL, NULL, NULL, '2026-11-07', 0.00, 0.00, 0.00, 'servicio-480-tTLjT', 'pending', NULL, NULL, NULL, '2026-11-07 00:18:04', '2026-11-07 14:34:34', '2026-11-07 14:34:34');
INSERT INTO `quotations` (`id`, `user_id`, `client_name`, `client_company`, `client_ruc`, `client_phone`, `client_email`, `client_address`, `date`, `subtotal`, `igv`, `total`, `slug`, `status`, `response_date`, `follow_up_message`, `follow_up_note`, `created_at`, `updated_at`, `deleted_at`) VALUES
(481, 1, 'DASLAB E.I.R.L.', 'DASLAB E.I.R.L.', '20609606682', '+51 958 817 758', NULL, NULL, '2026-11-06', 1300.00, 0.00, 1300.00, 'servicio-481-GyGQG', 'pending', NULL, NULL, NULL, '2026-11-07 00:19:55', '2026-11-07 14:34:30', '2026-11-07 14:34:30'),
(482, 1, 'DASLAB E.I.R.L.', 'DASLAB E.I.R.L.', '20609606682', '+51 958 817 758', NULL, NULL, '2026-11-07', 1750.00, 0.00, 1750.00, 'servicio-482-WvxpH', 'pending', NULL, 'Confirmación', NULL, '2026-11-07 00:26:42', '2026-11-07 14:34:49', NULL),
(483, 1, 'BACO ARQUITECTOS', 'BACO ARQUITECTOS', NULL, '973611784', NULL, NULL, '2026-11-07', 1400.00, 0.00, 1400.00, 'servicio-483-pxg52', 'pending', NULL, 'Confirmación', NULL, '2026-11-07 18:07:11', '2026-11-18 22:15:43', NULL),
(484, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-11-08', 89880.00, 0.00, 89880.00, 'servicio-484-fUoUr', 'pending', NULL, NULL, NULL, '2026-11-08 15:45:44', '2026-11-18 22:11:53', '2026-11-18 22:11:53'),
(485, 1, 'INDUSTRIA ALIMENTARIA ARIAS DEL PERU S.A.C.', 'INDUSTRIA ALIMENTARIA ARIAS DEL PERU S.A.C.', '20547476671', '971531324', NULL, 'MZA. Ñ LOTE. 16 URB. ALAMEDA DE ATE 2DA ETAPA LIMA - LIMA - SANTA ANITA', '2026-11-10', 750.00, 0.00, 750.00, 'servicio-485-ks1Eh', 'pending', NULL, NULL, NULL, '2026-11-10 13:51:12', '2026-11-10 13:51:12', NULL),
(486, 1, 'PASTELERIA CHARLY\'S S.A.C.', 'PASTELERIA CHARLY\'S S.A.C.', '20612838675', '+51 996 454 016', NULL, 'CAL.SANTA ROSA NRO. 670 PUEBLO NUEVO CAJAMARCA - JAEN - JAEN', '2026-11-10', 750.00, 0.00, 750.00, 'servicio-486-jpWJv', 'in_process', NULL, NULL, NULL, '2026-11-10 15:47:35', '2026-11-18 22:11:44', NULL),
(487, 1, 'VIA COMUNICATIVA', 'VIA COMUNICATIVA', NULL, '912160827', 'viacomunicativa1@gmail.com', 'tACNA 629', '2026-11-10', 58650.00, 0.00, 58650.00, 'servicio-487-5J7bD', 'pending', NULL, NULL, NULL, '2026-11-10 17:49:44', '2026-11-10 17:49:44', NULL),
(488, 1, 'G&S COMEX S.A.C.', 'G&S COMEX S.A.C.', '20558253194', '958784863', NULL, 'CAL.JUAN BARCLEAY NRO. 259 URB. PARQUE INDUSTRIAL (MZ. J LOTE 3 SUB LOTE B-1) AREQUIPA - AREQUIPA - AREQUIPA', '2026-11-10', 2200.00, 0.00, 2200.00, 'servicio-488-EBD8x', 'in_process', NULL, 'Confirmación', NULL, '2026-11-10 19:53:18', '2026-11-18 22:11:39', NULL),
(489, 1, 'GUTIERREZ BACA NESTOR MICHEL', 'GUTIERREZ BACA NESTOR MICHEL', '10470694811', '+51 942 945 234', NULL, NULL, '2026-11-17', 320.00, 0.00, 320.00, 'servicio-489-XibQM', 'pending', NULL, 'Confirmación', NULL, '2026-11-17 16:04:47', '2026-11-18 20:49:05', NULL),
(490, 1, 'VC CASIMIRO & ASOCIADOS S.A.C', 'VC CASIMIRO & ASOCIADOS S.A.C', '20613594958', '950676499', NULL, 'CAL.CENTRO CASCO URBANO MZA. Ñ LOTE. 1C ANCASH - HUARMEY - HUARMEY', '2026-11-19', 650.00, 0.00, 650.00, 'servicio-490-2sUJ0', 'calls', NULL, 'Confirmación', NULL, '2026-11-19 14:01:41', '2026-11-24 21:33:12', NULL),
(491, 1, 'A & JJ INGENIEROS CONTRATISTAS GENERALES S.A.C.', 'A & JJ INGENIEROS CONTRATISTAS GENERALES S.A.C.', '20603793651', '938811926', NULL, 'CAL.CUZCO NRO. 30 C.P. RAMIRO PRIALE LAMBAYEQUE - CHICLAYO - JOSE LEONARDO ORTIZ', '2026-11-19', 700.00, 0.00, 700.00, 'servicio-491-RPCKz', 'pending', NULL, 'Confirmación', NULL, '2026-11-19 16:27:19', '2026-11-22 20:38:43', NULL),
(492, 1, 'CONTROL NEGOCIOS S.R.L.', 'CONTROL NEGOCIOS S.R.L.', '20612032107', '996963703', NULL, 'CAL.GARCILAZO DE LA VEGA NRO. 42 BAR. SAN ANDRES LA LIBERTAD - PACASMAYO - PACASMAYO', '2026-11-19', 700.00, 0.00, 700.00, 'servicio-492-A3GMY', 'pending', NULL, 'Confirmación', NULL, '2026-11-19 23:22:22', '2026-11-22 20:45:57', NULL),
(493, 1, 'Leumin Mancilla Benito', 'Leumin Mancilla Benito', '10427761083', '10427761083', NULL, NULL, '2026-11-20', 650.00, 0.00, 650.00, 'servicio-493-2qcEg', 'calls', NULL, 'Confirmación', NULL, '2026-11-20 15:18:11', '2026-12-02 15:25:35', NULL),
(494, 1, 'ZT SYNC S.A.C.', 'ZT SYNC S.A.C.', '20612894044', '912464980', NULL, 'AV. VILLON ALTO MZA. 175 LOTE. 3 URB. VILLON ALTO ANCASH - HUARAZ - HUARAZ', '2026-11-21', 600.00, 0.00, 600.00, 'servicio-494-0m7Eu', 'denied', NULL, 'Confirmación', NULL, '2026-11-21 22:36:59', '2026-11-24 21:33:58', '2026-11-24 21:33:58'),
(495, 1, '7K SAFETY S.A.C.', '7K SAFETY S.A.C.', '20612187500', NULL, NULL, 'AV. JAVIER PRADO ESTE NRO. 6841 URB. SANTA PATRICIA ET. DOS LIMA - LIMA - LA MOLINA', '2026-11-21', 750.00, 0.00, 750.00, 'servicio-495-9cvtE', 'pending', NULL, NULL, NULL, '2026-11-21 22:57:44', '2026-11-24 21:32:42', '2026-11-24 21:32:42'),
(496, 1, '7K SAFETY S.A.C.', '7K SAFETY S.A.C.', '20612187500', '970893035', NULL, 'AV. JAVIER PRADO ESTE NRO. 6841 URB. SANTA PATRICIA ET. DOS LIMA - LIMA - LA MOLINA', '2026-11-21', 750.00, 0.00, 750.00, 'servicio-496-8Muqy', 'denied', NULL, 'Confirmación', NULL, '2026-11-21 22:58:19', '2026-12-02 15:25:29', NULL),
(497, 1, 'DISTRIBUIDORA LILI PERU S.A.C.', 'DISTRIBUIDORA LILI PERU S.A.C.', '20600790561', '956388570', NULL, 'AV. BOLIVIA NRO. 848 INT. 208 URB. BREÑA LIMA - LIMA - BREÑA', '2026-11-23', 850.00, 0.00, 850.00, 'servicio-497-nKjVJ', 'calls', NULL, NULL, NULL, '2026-11-23 16:48:09', '2026-11-24 21:29:22', NULL),
(498, 1, 'OVIEDO CRUZ MARLENY', 'OVIEDO CRUZ MARLENY', '10402090869', '969466693', NULL, 'PIURA', '2026-11-23', 650.00, 0.00, 650.00, 'servicio-498-FbOmC', 'denied', NULL, NULL, NULL, '2026-11-23 21:24:32', '2026-11-24 21:30:44', NULL),
(499, 1, 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', 'AMAZON GIFT ALMA ARTESANAL PERUANA E.I.R.L.', '20614764032', '+51 996 424 765', NULL, 'JR. NAPO NRO. 258 URB. SERAFIN FILOMENO LORETO - MAYNAS - IQUITOS', '2026-11-24', 320.00, 0.00, 320.00, 'servicio-499-X3DnR', 'denied', NULL, NULL, NULL, '2026-11-24 15:53:55', '2026-12-02 00:53:06', NULL),
(500, 1, 'PEREZ PEÑALOZA ANGELA MARIA', 'PEREZ PEÑALOZA ANGELA MARIA', '10459925495', '951477018', NULL, 'HUANCAYO', '2026-11-24', 700.00, 0.00, 700.00, 'servicio-500-yiFAG', 'in_process', NULL, NULL, NULL, '2026-11-24 18:12:11', '2026-12-02 15:25:19', NULL),
(501, 1, 'PERUVIAN CAMINOS', 'PERUVIAN CAMINOS', NULL, '943307422', NULL, 'CUSCO', '2026-11-25', 320.00, 0.00, 320.00, 'servicio-501-Eqm0G', 'pending', NULL, NULL, NULL, '2026-11-25 19:02:00', '2026-12-02 00:52:57', '2026-12-02 00:52:57'),
(502, 1, 'PERUVIAN CAMINOS', 'PERUVIAN CAMINOS', NULL, '943307422', NULL, 'CUSCO', '2026-11-25', 320.00, 0.00, 320.00, 'servicio-502-D2S0G', 'pending', NULL, NULL, NULL, '2026-11-25 19:21:59', '2026-12-02 00:52:52', '2026-12-02 00:52:52'),
(503, 1, 'PERUVIAN CAMINOS', 'PERUVIAN CAMINOS', NULL, '943307422', NULL, 'CUSCO', '2026-11-25', 320.00, 0.00, 320.00, 'servicio-503-zHUf5', 'in_process', NULL, NULL, NULL, '2026-11-25 19:22:22', '2026-12-02 00:52:39', NULL),
(504, 1, 'CÉSAR SALDAÑA', 'CÉSAR SALDAÑA', NULL, '+51 945 153 007', NULL, 'LIMA', '2026-11-25', 850.00, 0.00, 850.00, 'servicio-504-6GT5c', 'pending', NULL, NULL, NULL, '2026-11-25 23:17:48', '2026-11-25 23:17:48', NULL),
(505, 1, 'INDUSTRIES MACHINERY SOCIEDAD ANONIMA CERRADA - INDUSMACHINERY S.A.C.', 'INDUSTRIES MACHINERY SOCIEDAD ANONIMA CERRADA - INDUSMACHINERY S.A.C.', '20605064451', '981325622', NULL, 'CAL.DIEGO FERRE NRO. 133 DPTO. 501 LIMA - LIMA - MIRAFLORES', '2026-11-26', 1350.00, 0.00, 1350.00, 'servicio-505-VsFfU', 'pending', NULL, NULL, NULL, '2026-11-26 15:55:47', '2026-11-26 15:55:47', NULL),
(506, 1, 'WASI MIEL', 'WASI MIEL', NULL, '993807242', NULL, NULL, '2026-11-27', 550.00, 0.00, 550.00, 'servicio-506-1i1Mi', 'completed', NULL, NULL, NULL, '2026-11-27 20:15:59', '2026-12-02 00:52:28', NULL),
(507, 1, 'DAZA MANDUJANO KAREM KARINA', 'DAZA MANDUJANO KAREM KARINA', '10460920511', '940939429', NULL, NULL, '2026-12-02', 320.00, 0.00, 320.00, 'servicio-507-o81nG', 'pending', NULL, 'Confirmación', NULL, '2026-12-02 15:11:57', '2026-12-03 13:37:54', NULL),
(508, 1, 'FABRICA DE RESISTENCIAS ELECTRICAS SAC', 'FABRICA DE RESISTENCIAS ELECTRICAS SAC', '20543146049', '987521046', NULL, NULL, '2026-12-02', 700.00, 0.00, 700.00, 'servicio-508-oK5TJ', 'calls', NULL, 'Confirmación', '15 de enero del 2027 LLAMAR', '2026-12-02 16:49:29', '2026-12-09 17:08:21', NULL),
(509, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-509-bClRP', 'pending', NULL, NULL, NULL, '2026-12-04 16:35:28', '2026-12-04 17:16:50', '2026-12-04 17:16:50'),
(510, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-510-xOCcf', 'pending', NULL, NULL, NULL, '2026-12-04 16:35:36', '2026-12-04 17:16:47', '2026-12-04 17:16:47'),
(511, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-511-dvoN2', 'pending', NULL, NULL, NULL, '2026-12-04 16:35:44', '2026-12-04 17:16:39', '2026-12-04 17:16:39'),
(512, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-512-wM65U', 'pending', NULL, NULL, NULL, '2026-12-04 16:35:50', '2026-12-04 17:16:44', '2026-12-04 17:16:44'),
(513, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-513-Z6kGI', 'pending', NULL, NULL, NULL, '2026-12-04 16:35:57', '2026-12-04 17:16:36', '2026-12-04 17:16:36'),
(514, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-514-aUcVj', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:04', '2026-12-04 17:16:33', '2026-12-04 17:16:33'),
(515, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-515-ZOWUL', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:14', '2026-12-04 17:16:30', '2026-12-04 17:16:30'),
(516, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-516-QJrx3', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:21', '2026-12-04 17:16:28', '2026-12-04 17:16:28'),
(517, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-517-YBmfw', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:29', '2026-12-04 17:16:25', '2026-12-04 17:16:25'),
(518, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-518-NHSs1', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:43', '2026-12-04 17:16:11', '2026-12-04 17:16:11'),
(519, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-519-sbjNQ', 'pending', NULL, NULL, NULL, '2026-12-04 16:36:59', '2026-12-04 17:16:08', '2026-12-04 17:16:08'),
(520, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-520-EzxQc', 'pending', NULL, NULL, NULL, '2026-12-04 16:37:06', '2026-12-04 17:16:06', '2026-12-04 17:16:06'),
(521, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-521-b1dZY', 'pending', NULL, NULL, NULL, '2026-12-04 16:43:59', '2026-12-04 17:16:04', '2026-12-04 17:16:04'),
(522, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-522-HASLi', 'pending', NULL, NULL, NULL, '2026-12-04 17:03:34', '2026-12-04 17:16:02', '2026-12-04 17:16:02'),
(523, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-523-Qe2XE', 'pending', NULL, NULL, NULL, '2026-12-04 17:14:18', '2026-12-04 17:15:59', '2026-12-04 17:15:59'),
(524, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-524-0apow', 'pending', NULL, NULL, NULL, '2026-12-04 17:20:32', '2026-12-07 14:11:06', '2026-12-07 14:11:06'),
(525, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-525-lnVav', 'pending', NULL, NULL, NULL, '2026-12-04 17:23:05', '2026-12-07 14:13:17', '2026-12-07 14:13:17'),
(526, 1, '1231', '1231', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-526-IP52e', 'pending', NULL, NULL, NULL, '2026-12-04 17:29:02', '2026-12-07 14:13:13', '2026-12-07 14:13:13'),
(527, 1, '132', '132', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-527-yM9xH', 'pending', NULL, NULL, NULL, '2026-12-04 17:30:02', '2026-12-07 14:13:08', '2026-12-07 14:13:08'),
(528, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-528-0WAho', 'pending', NULL, NULL, NULL, '2026-12-04 17:38:12', '2026-12-07 14:13:03', '2026-12-07 14:13:03'),
(529, 1, '1', '1', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-529-JTe1l', 'pending', NULL, NULL, NULL, '2026-12-04 17:38:56', '2026-12-07 14:12:58', '2026-12-07 14:12:58'),
(530, 1, '12', '12', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-530-P2jIZ', 'pending', NULL, NULL, NULL, '2026-12-04 17:41:38', '2026-12-07 14:12:54', '2026-12-07 14:12:54'),
(531, 1, '12', '12', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-531-JkQaF', 'pending', NULL, NULL, NULL, '2026-12-04 17:43:06', '2026-12-07 14:12:49', '2026-12-07 14:12:49'),
(532, 1, '12', '12', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-532-rN0Fp', 'pending', NULL, NULL, NULL, '2026-12-04 17:51:12', '2026-12-07 14:12:45', '2026-12-07 14:12:45'),
(533, 1, '123', '123', NULL, NULL, NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-533-2tNqj', 'pending', NULL, NULL, NULL, '2026-12-04 17:51:33', '2026-12-07 14:12:41', '2026-12-07 14:12:41'),
(534, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-534-sBebP', 'pending', NULL, NULL, NULL, '2026-12-04 22:40:39', '2026-12-07 14:12:04', '2026-12-07 14:12:04'),
(535, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-535-p6L2k', 'pending', NULL, NULL, NULL, '2026-12-04 22:40:55', '2026-12-07 14:12:00', '2026-12-07 14:12:00'),
(536, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-536-ktcUF', 'pending', NULL, NULL, NULL, '2026-12-04 22:41:06', '2026-12-07 14:11:56', '2026-12-07 14:11:56'),
(537, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-537-pCGxC', 'pending', NULL, NULL, NULL, '2026-12-04 22:41:22', '2026-12-07 14:11:50', '2026-12-07 14:11:50'),
(538, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-538-qtEgP', 'pending', NULL, NULL, NULL, '2026-12-04 22:41:34', '2026-12-07 14:11:47', '2026-12-07 14:11:47'),
(539, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-539-02Ki3', 'pending', NULL, NULL, NULL, '2026-12-04 22:41:47', '2026-12-07 14:11:13', '2026-12-07 14:11:13'),
(540, 1, 'dsfsdf', 'dsfsdf', '656165', '555635', NULL, NULL, '2026-12-04', 0.00, 0.00, 0.00, 'servicio-540-bodFI', 'pending', NULL, NULL, NULL, '2026-12-04 22:42:11', '2026-12-07 14:11:09', '2026-12-07 14:11:09'),
(541, 1, 'francisco fusther', 'francisco fusther', NULL, '+51 946 541 561', NULL, NULL, '2026-12-11', 0.00, 0.00, 0.00, 'servicio-541-Okcjs', 'pending', NULL, NULL, NULL, '2026-12-11 15:26:38', '2026-12-11 15:26:38', NULL),
(542, 1, 'LEONARDO OSORIO', 'LEONARDO OSORIO', '45801966', '963561235', NULL, 'HUÁNUCO', '2026-12-14', 2400.00, 0.00, 2400.00, 'servicio-542-ZoWuH', 'pending', NULL, NULL, NULL, '2026-12-14 15:07:38', '2026-12-14 15:07:38', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `quotation_attachments`
--

CREATE TABLE `quotation_attachments` (
  `id` bigint UNSIGNED NOT NULL,
  `quotation_id` bigint UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime_type` varchar(120) NOT NULL,
  `size` bigint UNSIGNED NOT NULL DEFAULT '0',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Volcado de datos para la tabla `quotation_attachments`
--

INSERT INTO `quotation_attachments` (`id`, `quotation_id`, `original_name`, `path`, `mime_type`, `size`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 526, 'SISTEMA DE GESTIÓN ERP.pdf', 'quotations/526/attachments/Wut02lgfDXxhARhd6Y1qqclLpRAdx90XeoZhcHrY.pdf', 'application/pdf', 2560555, 0, '2026-12-04 17:29:02', '2026-12-04 17:29:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` bigint UNSIGNED NOT NULL,
  `quotation_id` bigint UNSIGNED NOT NULL,
  `service_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `quotation_items`
--

INSERT INTO `quotation_items` (`id`, `quotation_id`, `service_name`, `quantity`, `price`, `total`, `created_at`, `updated_at`, `image_path`) VALUES
(63, 48, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-01-09 02:03:34', '2026-01-09 02:03:34', NULL),
(64, 48, 'EXTENSION .COM.PE', 1, 110.00, 110.00, '2026-01-09 02:03:34', '2026-01-09 02:03:34', NULL),
(68, 52, 'RESTRUCTURACION BASICA', 1, 650.00, 650.00, '2026-01-12 22:20:30', '2026-01-12 22:20:30', NULL),
(71, 55, 'WEB INFORMATIVA', 1, 680.00, 680.00, '2026-01-13 02:35:53', '2026-01-13 02:35:53', NULL),
(74, 58, 'RESTRUCTURACION E-COMMERCE', 1, 750.00, 750.00, '2026-01-14 20:16:51', '2026-01-14 20:16:51', NULL),
(75, 59, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-01-14 20:19:48', '2026-01-14 20:19:48', NULL),
(77, 61, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-01-15 19:50:22', '2026-01-15 19:50:22', NULL),
(78, 62, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-01-16 01:38:46', '2026-01-16 01:38:46', NULL),
(80, 64, 'WEB FUSION E-COMMERCE', 1, 4500.00, 4500.00, '2026-01-17 02:14:05', '2026-01-17 02:14:05', NULL),
(84, 68, 'WEB INFORMATIVA FUSION CON EXTENSION .COM.PE', 1, 750.00, 750.00, '2026-01-18 03:16:48', '2026-01-18 03:16:48', 'https://sistema.viacomunicativa.com/storage/service_images/web-informativa.png'),
(88, 71, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-19 23:54:55', '2026-01-19 23:54:55', NULL),
(91, 74, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-20 20:32:39', '2026-01-20 20:32:39', NULL),
(92, 74, 'REDES SOCIALES', 1, 150.00, 150.00, '2026-01-20 20:32:39', '2026-01-20 20:32:39', NULL),
(94, 76, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-21 00:52:54', '2026-01-21 00:52:54', NULL),
(95, 76, 'REDES SOCIALES - APERTURA', 1, 150.00, 150.00, '2026-01-21 00:52:54', '2026-01-21 00:52:54', NULL),
(96, 77, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-21 02:01:22', '2026-01-21 02:01:22', NULL),
(104, 83, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-23 02:54:24', '2026-01-23 02:54:24', NULL),
(105, 84, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-23 02:54:46', '2026-01-23 02:54:46', NULL),
(106, 85, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-01-23 04:19:28', '2026-01-23 04:19:28', NULL),
(107, 86, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-24 00:41:25', '2026-01-24 00:41:25', NULL),
(108, 87, 'REDES SOCIALES', 1, 420.00, 420.00, '2026-01-26 22:33:39', '2026-01-26 22:33:39', NULL),
(112, 91, 'WEB INFORMATIVA', 1, 1800.00, 1800.00, '2026-01-28 05:45:20', '2026-01-28 05:45:20', NULL),
(113, 91, '50% Adelanto de apertura.', 1, 0.00, 0.00, '2026-01-28 05:45:20', '2026-01-28 05:45:20', NULL),
(115, 93, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-28 19:38:42', '2026-01-28 19:38:42', NULL),
(119, 97, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-01-30 22:13:15', '2026-01-30 22:13:15', NULL),
(120, 98, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-01-30 22:49:24', '2026-01-30 22:49:24', NULL),
(122, 100, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-03 21:57:27', '2026-02-03 21:57:27', NULL),
(123, 101, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-03 21:58:09', '2026-02-03 21:58:09', NULL),
(124, 102, 'WEB E-COMMERCE', 1, 550.00, 550.00, '2026-02-03 21:58:19', '2026-02-03 21:58:19', NULL),
(125, 103, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-03 22:37:00', '2026-02-03 22:37:00', NULL),
(126, 104, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-04 03:41:55', '2026-02-04 03:41:55', NULL),
(127, 105, 'WEB INFORMATIVA', 1, 2300.00, 2300.00, '2026-02-04 03:54:17', '2026-02-04 03:54:17', NULL),
(128, 105, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-02-04 03:54:17', '2026-02-04 03:54:17', NULL),
(129, 105, 'POSICIONAMIENTO SEO', 1, 0.00, 0.00, '2026-02-04 03:54:17', '2026-02-04 03:54:17', NULL),
(130, 105, 'PLUGIN YOAST SEO', 1, 0.00, 0.00, '2026-02-04 03:54:17', '2026-02-04 03:54:17', NULL),
(131, 106, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-04 04:15:13', '2026-02-04 04:15:13', NULL),
(132, 107, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-04 04:43:20', '2026-02-04 04:43:20', NULL),
(133, 108, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-04 06:33:24', '2026-02-04 06:33:24', NULL),
(134, 109, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-04 20:18:21', '2026-02-04 20:18:21', NULL),
(136, 111, 'WEB AULA VIRTUAL', 1, 750.00, 750.00, '2026-02-05 20:59:05', '2026-02-05 20:59:05', NULL),
(137, 112, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-06 02:25:39', '2026-02-06 02:25:39', NULL),
(138, 113, 'RESTRUCTURACION E-COMMERCE', 1, 650.00, 650.00, '2026-02-06 02:53:47', '2026-02-06 02:53:47', NULL),
(139, 114, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-06 03:23:05', '2026-02-06 03:23:05', NULL),
(140, 114, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-06 03:23:05', '2026-02-06 03:23:05', NULL),
(141, 115, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-06 04:04:05', '2026-02-06 04:04:05', NULL),
(142, 115, 'PLUGIN YOAST SEO', 1, 100.00, 100.00, '2026-02-06 04:04:05', '2026-02-06 04:04:05', NULL),
(143, 115, 'LIBRO DE RECLAMACIONES', 1, 150.00, 150.00, '2026-02-06 04:04:05', '2026-02-06 04:04:05', NULL),
(146, 118, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-07 19:24:55', '2026-02-07 19:24:55', NULL),
(148, 120, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-07 19:25:53', '2026-02-07 19:25:53', NULL),
(152, 124, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-07 22:01:29', '2026-02-07 22:01:29', NULL),
(153, 125, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-08 01:02:36', '2026-02-08 01:02:36', NULL),
(154, 126, 'DOMINIO Y HOSTING (Almacenamiento SSD)', 1, 250.00, 250.00, '2026-02-10 04:55:30', '2026-02-10 04:55:30', NULL),
(155, 127, 'BRANDING - MANUAL  COMPLETO', 1, 700.00, 700.00, '2026-02-10 05:31:43', '2026-02-10 05:31:43', NULL),
(156, 127, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-10 05:31:43', '2026-02-10 05:31:43', NULL),
(157, 127, 'REDES SOCIALES', 1, 550.00, 550.00, '2026-02-10 05:31:43', '2026-02-10 05:31:43', NULL),
(158, 128, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-10 19:39:59', '2026-02-10 19:39:59', NULL),
(159, 129, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-10 19:48:59', '2026-02-10 19:48:59', NULL),
(160, 130, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-10 20:35:11', '2026-02-10 20:35:11', NULL),
(161, 131, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-10 20:35:21', '2026-02-10 20:35:21', NULL),
(162, 132, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-11 03:09:21', '2026-02-11 03:09:21', NULL),
(163, 133, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-11 04:16:08', '2026-02-11 04:16:08', NULL),
(164, 134, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-11 04:30:53', '2026-02-11 04:30:53', NULL),
(167, 136, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-12 02:59:56', '2026-02-12 02:59:56', NULL),
(168, 137, 'WEB AULA VIRTUAL', 1, 850.00, 850.00, '2026-02-13 06:12:37', '2026-02-13 06:12:37', NULL),
(169, 138, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-14 02:21:26', '2026-02-14 02:21:26', NULL),
(170, 139, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-14 20:10:03', '2026-02-14 20:10:03', NULL),
(171, 140, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-14 20:51:35', '2026-02-14 20:51:35', NULL),
(172, 140, 'REDES SOCIALES', 1, 200.00, 200.00, '2026-02-14 20:51:35', '2026-02-14 20:51:35', NULL),
(173, 141, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-16 19:05:48', '2026-02-16 19:05:48', NULL),
(174, 142, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-16 21:10:20', '2026-02-16 21:10:20', NULL),
(175, 143, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-17 03:11:39', '2026-02-17 03:11:39', NULL),
(176, 144, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-17 19:45:54', '2026-02-17 19:45:54', NULL),
(177, 145, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-17 20:46:12', '2026-02-17 20:46:12', NULL),
(178, 146, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-18 01:12:38', '2026-02-18 01:12:38', NULL),
(179, 148, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-18 20:52:33', '2026-02-18 20:52:33', NULL),
(180, 149, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-19 01:41:40', '2026-02-19 01:41:40', NULL),
(181, 150, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-19 05:20:04', '2026-02-19 05:20:04', NULL),
(182, 151, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-19 05:25:46', '2026-02-19 05:25:46', NULL),
(183, 152, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-19 05:57:40', '2026-02-19 05:57:40', NULL),
(184, 153, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-19 06:01:30', '2026-02-19 06:01:30', NULL),
(185, 154, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-19 06:08:54', '2026-02-19 06:08:54', NULL),
(186, 155, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-19 06:11:24', '2026-02-19 06:11:24', NULL),
(187, 156, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-19 19:18:17', '2026-02-19 19:18:17', NULL),
(188, 157, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-19 20:24:23', '2026-02-19 20:24:23', NULL),
(189, 158, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-20 02:11:19', '2026-02-20 02:11:19', NULL),
(190, 158, 'IDIOMAS (INGLES, FRANCES, PORTUGUES)', 1, 0.00, 0.00, '2026-02-20 02:11:19', '2026-02-20 02:11:19', NULL),
(191, 158, 'PASARELA DE PAGOS', 1, 0.00, 0.00, '2026-02-20 02:11:19', '2026-02-20 02:11:19', NULL),
(192, 159, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-20 03:51:10', '2026-02-20 03:51:10', NULL),
(193, 160, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-20 03:59:22', '2026-02-20 03:59:22', NULL),
(194, 161, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-02-20 21:02:36', '2026-02-20 21:02:36', NULL),
(195, 162, 'RESTRUCTURACION BASICA', 1, 850.00, 850.00, '2026-02-21 01:58:53', '2026-02-21 01:58:53', NULL),
(196, 162, 'BROCHURE', 1, 0.00, 0.00, '2026-02-21 01:58:53', '2026-02-21 01:58:53', NULL),
(197, 163, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-21 02:01:27', '2026-02-21 02:01:27', NULL),
(198, 164, 'RESTRUCTURACION BASICA', 1, 650.00, 650.00, '2026-02-21 02:03:34', '2026-02-21 02:03:34', NULL),
(199, 165, 'RESTRUCTURACION BASICA', 1, 650.00, 650.00, '2026-02-21 02:04:09', '2026-02-21 02:04:09', NULL),
(200, 166, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-21 02:05:51', '2026-02-21 02:05:51', NULL),
(201, 167, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-21 02:07:11', '2026-02-21 02:07:11', NULL),
(202, 168, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-21 02:08:48', '2026-02-21 02:08:48', NULL),
(203, 169, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-21 02:10:08', '2026-02-21 02:10:08', NULL),
(204, 170, 'WEB E-COMMERCE', 1, 4350.00, 4350.00, '2026-02-21 02:20:47', '2026-02-21 02:20:47', NULL),
(205, 170, 'SISTEMA DE VENTAS DE PASAJES - PAGOS', 1, 0.00, 0.00, '2026-02-21 02:20:47', '2026-02-21 02:20:47', NULL),
(206, 171, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-21 02:52:00', '2026-02-21 02:52:00', NULL),
(207, 172, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-22 01:23:09', '2026-02-22 01:23:09', NULL),
(208, 173, 'DA', 1, 0.00, 0.00, '2026-02-22 02:04:15', '2026-02-22 02:04:15', 'https://sistema.viacomunicativa.com/storage/service_images/1771707822_LIBRO DE RECLAMACIONES.jpg'),
(209, 174, 'PLUGINS', 1, 0.00, 0.00, '2026-02-22 04:39:13', '2026-02-22 04:39:13', NULL),
(210, 175, 'PLUGINS', 1, 2.00, 2.00, '2026-02-22 04:39:27', '2026-02-22 04:39:27', NULL),
(211, 176, 'LIBRO DE RECLAMACIONES', 1, 1.00, 1.00, '2026-02-22 04:42:22', '2026-02-22 04:42:22', NULL),
(212, 177, 'LIBRO DE RECLAMACIONES', 1, 180.00, 180.00, '2026-02-22 05:34:46', '2026-02-22 05:34:46', NULL),
(213, 178, 'LIBRO DE RECLAMACIONES', 1, 180.00, 180.00, '2026-02-22 05:39:26', '2026-02-22 05:39:26', NULL),
(215, 180, 'LIBRO DE RECLAMACIONES', 1, 180.00, 180.00, '2026-02-22 05:49:16', '2026-02-22 05:49:16', NULL),
(216, 181, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-02-22 05:57:23', '2026-02-22 05:57:23', NULL),
(217, 181, 'LIBRO DE RECLAMACIONES', 1, 210.00, 210.00, '2026-02-22 05:57:23', '2026-02-22 05:57:23', NULL),
(218, 182, 'RESTRUCTURACION E-COMMERCE', 1, 1500.00, 1500.00, '2026-02-23 03:57:44', '2026-02-23 03:57:44', NULL),
(219, 183, 'RESTRUCTURACION E-COMMERCE', 1, 1500.00, 1500.00, '2026-02-23 04:09:35', '2026-02-23 04:09:35', NULL),
(220, 183, 'PLUGINS', 1, 0.00, 0.00, '2026-02-23 04:09:35', '2026-02-23 04:09:35', NULL),
(221, 183, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-02-23 04:09:35', '2026-02-23 04:09:35', NULL),
(222, 184, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-23 19:16:26', '2026-02-23 19:16:26', NULL),
(223, 185, 'RESTRUCTURACION E-COMMERCE', 1, 650.00, 650.00, '2026-02-23 22:34:37', '2026-02-23 22:34:37', NULL),
(224, 185, 'PLUGINS', 1, 0.00, 0.00, '2026-02-23 22:34:37', '2026-02-23 22:34:37', NULL),
(225, 185, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-02-23 22:34:37', '2026-02-23 22:34:37', NULL),
(226, 186, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-02-24 01:06:30', '2026-02-24 01:06:30', NULL),
(227, 187, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-24 02:43:25', '2026-02-24 02:43:25', NULL),
(229, 189, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-24 03:31:30', '2026-02-24 03:31:30', NULL),
(230, 190, 'PAGINA WEB 1', 1, 180.00, 180.00, '2026-02-24 20:42:33', '2026-02-24 20:42:33', NULL),
(231, 190, 'HOSTING EMPRESARIAL', 1, 320.00, 320.00, '2026-02-24 20:42:33', '2026-02-24 20:42:33', NULL),
(232, 190, 'HOSTING CORPORATIVO', 1, 470.00, 470.00, '2026-02-24 20:42:33', '2026-02-24 20:42:33', NULL),
(233, 191, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-02-24 23:00:20', '2026-02-24 23:00:20', NULL),
(234, 191, 'BROCHURE', 1, 250.00, 250.00, '2026-02-24 23:00:20', '2026-02-24 23:00:20', NULL),
(235, 192, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-24 23:10:18', '2026-02-24 23:10:18', NULL),
(236, 193, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-02-24 23:18:46', '2026-02-24 23:18:46', NULL),
(237, 194, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-02-24 23:21:28', '2026-02-24 23:21:28', NULL),
(238, 195, 'PAGINA WEB 1', 1, 650.00, 650.00, '2026-02-24 23:36:19', '2026-02-24 23:36:19', NULL),
(239, 196, 'PLUGIN YOAST SEO', 1, 320.00, 320.00, '2026-02-27 00:18:57', '2026-02-27 00:18:57', NULL),
(241, 198, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-02-28 22:44:50', '2026-02-28 22:44:50', NULL),
(242, 199, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-05 17:11:51', '2026-03-05 17:11:51', NULL),
(243, 200, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-03-05 18:06:34', '2026-03-05 18:06:34', NULL),
(244, 200, 'VINCULACIÓN DE SISTEMA DE ACTURACIÓN', 1, 0.00, 0.00, '2026-03-05 18:06:34', '2026-03-05 18:06:34', NULL),
(245, 201, 'WEB E-COMMERCE', 1, 2100.00, 2100.00, '2026-03-05 18:08:16', '2026-03-05 18:08:16', NULL),
(246, 201, 'VINCULACIÓN DE SISTEMA DE ACTURACIÓN', 1, 0.00, 0.00, '2026-03-05 18:08:16', '2026-03-05 18:08:16', NULL),
(247, 201, 'SISTEMA DE VENTAS Y COTIZACIÓN', 1, 0.00, 0.00, '2026-03-05 18:08:16', '2026-03-05 18:08:16', NULL),
(248, 201, 'PASARELA DE PAGOS', 1, 0.00, 0.00, '2026-03-05 18:08:16', '2026-03-05 18:08:16', NULL),
(249, 202, 'WEB E-COMMERCE', 1, 2100.00, 2100.00, '2026-03-05 18:08:35', '2026-03-05 18:08:35', NULL),
(250, 202, 'VINCULACIÓN DE SISTEMA DE FACTURACIÓN', 1, 0.00, 0.00, '2026-03-05 18:08:35', '2026-03-05 18:08:35', NULL),
(251, 202, 'SISTEMA DE VENTAS Y COTIZACIÓN', 1, 0.00, 0.00, '2026-03-05 18:08:35', '2026-03-05 18:08:35', NULL),
(252, 202, 'PASARELA DE PAGOS', 1, 0.00, 0.00, '2026-03-05 18:08:35', '2026-03-05 18:08:35', NULL),
(253, 203, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-03-06 21:32:48', '2026-03-06 21:32:48', NULL),
(254, 203, 'REDES SOCIALES', 1, 450.00, 450.00, '2026-03-06 21:32:48', '2026-03-06 21:32:48', NULL),
(255, 203, 'PAQUETE PREMIUM RR.SS', 1, 850.00, 850.00, '2026-03-06 21:32:48', '2026-03-06 21:32:48', NULL),
(257, 205, 'RESTRUCTURACION BASICA', 1, 650.00, 650.00, '2026-03-09 14:47:51', '2026-03-09 14:47:51', NULL),
(259, 208, 'SISTEMA DE GESTION ERP - AGV', 1, 1.00, 1.00, '2026-03-09 16:20:06', '2026-03-09 16:20:06', NULL),
(264, 211, 'RESTRUCTURACION E-COMMERCE', 1, 600.00, 600.00, '2026-03-11 15:15:10', '2026-03-11 15:15:10', NULL),
(265, 212, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-03-11 17:32:53', '2026-03-11 17:32:53', NULL),
(266, 213, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-03-11 18:13:07', '2026-03-11 18:13:07', NULL),
(268, 215, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-11 22:44:20', '2026-03-11 22:44:20', NULL),
(280, 224, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-03-16 22:03:42', '2026-03-16 22:03:42', NULL),
(281, 225, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-17 17:14:13', '2026-03-17 17:14:13', NULL),
(282, 226, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-17 22:19:14', '2026-03-17 22:19:14', NULL),
(283, 227, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-17 22:21:03', '2026-03-17 22:21:03', NULL),
(284, 228, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-03-17 22:24:48', '2026-03-17 22:24:48', NULL),
(285, 229, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-03-17 23:39:36', '2026-03-17 23:39:36', NULL),
(286, 230, 'WEB E-COMMERCE', 1, 450.00, 450.00, '2026-03-18 01:18:34', '2026-03-18 01:18:34', NULL),
(287, 231, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-03-19 20:31:33', '2026-03-19 20:31:33', NULL),
(288, 232, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 15:27:36', '2026-03-23 15:27:36', NULL),
(289, 232, 'gostudio.com.pe (DOMINIO)', 1, 110.00, 110.00, '2026-03-23 15:27:36', '2026-03-23 15:27:36', NULL),
(290, 233, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 15:27:55', '2026-03-23 15:27:55', NULL),
(291, 233, 'gostudio.com.pe (DOMINIO)', 1, 110.00, 110.00, '2026-03-23 15:27:55', '2026-03-23 15:27:55', NULL),
(292, 234, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 17:00:17', '2026-03-23 17:00:17', NULL),
(293, 235, 'HOSTING EMPRESARIAL', 1, 0.00, 0.00, '2026-03-23 17:01:10', '2026-03-23 17:01:10', NULL),
(294, 236, 'RESTRUCTURACION BASICA', 1, 500.00, 500.00, '2026-03-23 17:22:13', '2026-03-23 17:22:13', NULL),
(295, 236, 'LIBRO DE RECLAMACIONES', 1, 200.00, 200.00, '2026-03-23 17:22:13', '2026-03-23 17:22:13', NULL),
(296, 236, 'RESTRUCTURACION E-COMMERCE', 1, 209.00, 209.00, '2026-03-23 17:22:13', '2026-03-23 17:22:13', NULL),
(297, 236, 'REDES SOCIALES', 1, 200.00, 200.00, '2026-03-23 17:22:13', '2026-03-23 17:22:13', NULL),
(298, 237, 'LIBRO DE RECLAMACIONES', 1, 277.00, 277.00, '2026-03-23 17:32:57', '2026-03-23 17:32:57', NULL),
(299, 237, 'RESTRUCTURACION E-COMMERCE', 1, 600.00, 600.00, '2026-03-23 17:32:57', '2026-03-23 17:32:57', NULL),
(300, 238, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 21:53:52', '2026-03-23 21:53:52', NULL),
(301, 239, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 23:00:20', '2026-03-23 23:00:20', NULL),
(303, 241, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-23 23:12:36', '2026-03-23 23:12:36', NULL),
(305, 243, 'WEB E-COMMERCE', 1, 1800.00, 1800.00, '2026-03-24 16:55:39', '2026-03-24 16:55:39', NULL),
(306, 243, 'CAPACITACIÓN - TUTORIALES', 1, 0.00, 0.00, '2026-03-24 16:55:40', '2026-03-24 16:55:40', NULL),
(307, 244, 'WEB AULA VIRTUAL', 1, 1200.00, 1200.00, '2026-03-24 20:27:25', '2026-03-24 20:27:25', NULL),
(308, 245, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-24 21:01:15', '2026-03-24 21:01:15', NULL),
(310, 247, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-03-25 14:32:42', '2026-03-25 14:32:42', NULL),
(311, 248, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-25 16:12:45', '2026-03-25 16:12:45', NULL),
(317, 254, 'SISTEMA DE GESTION ERP - AGV', 1, 2200.00, 2200.00, '2026-03-25 21:34:29', '2026-03-25 21:34:29', NULL),
(319, 256, 'RESTRUCTURACION BASICA', 1, 650.00, 650.00, '2026-03-27 15:40:43', '2026-03-27 15:40:43', NULL),
(320, 256, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-03-27 15:40:44', '2026-03-27 15:40:44', NULL),
(321, 257, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-03-30 14:43:48', '2026-03-30 14:43:48', NULL),
(322, 258, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-30 22:11:54', '2026-03-30 22:11:54', NULL),
(323, 259, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-03-31 15:12:01', '2026-03-31 15:12:01', NULL),
(324, 260, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-03-31 15:35:51', '2026-03-31 15:35:51', NULL),
(326, 262, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-04-02 20:18:22', '2026-04-02 20:18:22', NULL),
(328, 264, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-04-06 16:26:38', '2026-04-06 16:26:38', NULL),
(329, 265, 'REDES SOCIALES', 1, 550.00, 550.00, '2026-04-06 16:31:28', '2026-04-06 16:31:28', NULL),
(330, 266, 'WEB INFORMATIVA', 1, 600.00, 600.00, '2026-04-07 14:22:55', '2026-04-07 14:22:55', NULL),
(331, 267, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-07 16:06:30', '2026-04-07 16:06:30', NULL),
(332, 268, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-04-07 16:29:57', '2026-04-07 16:29:57', NULL),
(333, 269, 'RESTRUCTURACION E-COMMERCE', 1, 700.00, 700.00, '2026-04-07 16:32:36', '2026-04-07 16:32:36', NULL),
(334, 270, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-04-07 17:58:01', '2026-04-07 17:58:01', NULL),
(335, 271, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-07 20:27:56', '2026-04-07 20:27:56', NULL),
(336, 272, 'RESTRUCTURACION E-COMMERCE', 1, 700.00, 700.00, '2026-04-07 20:50:52', '2026-04-07 20:50:52', NULL),
(337, 273, 'RESTRUCTURACION E-COMMERCE', 1, 600.00, 600.00, '2026-04-07 23:01:34', '2026-04-07 23:01:34', NULL),
(338, 274, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-09 16:21:54', '2026-04-09 16:21:54', NULL),
(339, 275, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-09 16:39:55', '2026-04-09 16:39:55', NULL),
(340, 276, 'RESTRUCTURACION BASICA', 1, 600.00, 600.00, '2026-04-09 18:07:36', '2026-04-09 18:07:36', NULL),
(343, 279, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-04-10 14:42:29', '2026-04-10 14:42:29', NULL),
(344, 280, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-04-10 14:43:03', '2026-04-10 14:43:03', NULL),
(345, 281, 'RENOVACIÓN DE SERVICIO WEB', 1, 0.00, 0.00, '2026-04-10 17:14:50', '2026-04-10 17:14:50', NULL),
(346, 282, 'RENOVACIÓN DE SERVICIO WEB (Hosting - Dominio)', 1, 250.00, 250.00, '2026-04-10 17:15:10', '2026-04-10 17:15:10', NULL),
(347, 283, 'RENOVACIÓN DE SERVICIO WEB (Hosting - Dominio)', 1, 250.00, 250.00, '2026-04-10 17:17:57', '2026-04-10 17:17:57', NULL),
(348, 284, 'RENOVACIÓN DE SERVICIO WEB (Hosting - Dominio)', 1, 250.00, 250.00, '2026-04-10 17:18:15', '2026-04-10 17:18:15', NULL),
(350, 286, 'WEB E-COMMERCE', 1, 600.00, 600.00, '2026-04-11 17:58:11', '2026-04-11 17:58:11', NULL),
(351, 287, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-04-13 15:30:18', '2026-04-13 15:30:18', NULL),
(354, 290, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-04-14 13:49:11', '2026-04-14 13:49:11', NULL),
(355, 291, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-14 14:13:03', '2026-04-14 14:13:03', NULL),
(356, 292, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-14 14:13:09', '2026-04-14 14:13:09', NULL),
(358, 294, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-04-14 16:13:19', '2026-04-14 16:13:19', NULL),
(359, 295, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-15 14:31:22', '2026-04-15 14:31:22', NULL),
(360, 296, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-15 15:43:29', '2026-04-15 15:43:29', NULL),
(361, 297, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-04-15 17:23:08', '2026-04-15 17:23:08', NULL),
(362, 298, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-04-15 18:04:11', '2026-04-15 18:04:11', NULL),
(363, 298, 'REDES SOCIALES', 1, 850.00, 850.00, '2026-04-15 18:04:11', '2026-04-15 18:04:11', NULL),
(364, 299, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-15 22:58:59', '2026-04-15 22:58:59', NULL),
(365, 300, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-16 14:41:44', '2026-04-16 14:41:44', NULL),
(366, 301, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-16 14:57:28', '2026-04-16 14:57:28', NULL),
(367, 302, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-16 20:30:40', '2026-04-16 20:30:40', NULL),
(368, 303, 'BRANDING', 1, 850.00, 850.00, '2026-04-17 17:02:50', '2026-04-17 17:02:50', NULL),
(369, 304, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-04-24 22:20:01', '2026-04-24 22:20:01', NULL),
(370, 305, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-24 22:41:42', '2026-04-24 22:41:42', NULL),
(371, 306, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-27 14:40:10', '2026-04-27 14:40:10', NULL),
(372, 307, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-04-27 21:48:01', '2026-04-27 21:48:01', NULL),
(373, 308, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-27 23:02:29', '2026-04-27 23:02:29', NULL),
(374, 309, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-27 23:10:15', '2026-04-27 23:10:15', NULL),
(375, 309, 'RENOVACIÓN ANUAL', 1, 249.99, 249.99, '2026-04-27 23:10:15', '2026-04-27 23:10:15', NULL),
(376, 310, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-04-27 23:11:17', '2026-04-27 23:11:17', NULL),
(380, 312, 'WEB INFORMATIVA', 2, 650.00, 1300.00, '2026-05-04 15:42:14', '2026-05-04 15:42:14', NULL),
(381, 313, 'WEB INFORMATIVA', 2, 650.00, 1300.00, '2026-05-04 15:42:33', '2026-05-04 15:42:33', NULL),
(382, 314, 'REDES SOCIALES', 1, 850.00, 850.00, '2026-05-06 17:03:53', '2026-05-06 17:03:53', NULL),
(383, 315, 'RESTRUCTURACION E-COMMERCE', 1, 300.00, 300.00, '2026-05-08 21:29:35', '2026-05-08 21:29:35', NULL),
(384, 316, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-05-11 15:54:57', '2026-05-11 15:54:57', NULL),
(385, 317, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-05-11 15:55:19', '2026-05-11 15:55:19', NULL),
(386, 318, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-05-12 17:34:01', '2026-05-12 17:34:01', NULL),
(388, 320, 'WEB FUSION E-COMMERCE', 1, 650.00, 650.00, '2026-05-13 15:24:22', '2026-05-13 15:24:22', NULL),
(389, 321, 'WEB INFORMATIVA', 1, 0.00, 0.00, '2026-05-18 16:21:22', '2026-05-18 16:21:22', NULL),
(390, 321, 'WEB AULA VIRTUAL', 1, 0.00, 0.00, '2026-05-18 16:21:22', '2026-05-18 16:21:22', NULL),
(391, 321, 'WEB E-COMMERCE', 1, 2200.00, 2200.00, '2026-05-18 16:21:22', '2026-05-18 16:21:22', NULL),
(392, 322, 'SISTEMA EDUCATIVO -E-COMERCE - AULA VIRTUAL', 1, 2200.00, 2200.00, '2026-05-18 16:24:27', '2026-05-18 16:24:27', 'https://sistema.viacomunicativa.com/storage/service_images/E-COMERCE.png'),
(393, 322, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-05-18 16:24:27', '2026-05-18 16:24:27', NULL),
(394, 322, 'WEB AULA VIRTUAL', 1, 0.00, 0.00, '2026-05-18 16:24:27', '2026-05-18 16:24:27', NULL),
(395, 323, 'SISTEMA EDUCATIVO -E-COMERCE - AULA VIRTUAL', 1, 2200.00, 2200.00, '2026-05-18 16:24:46', '2026-05-18 16:24:46', 'https://sistema.viacomunicativa.com/storage/service_images/web-informativa.png'),
(396, 323, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-05-18 16:24:46', '2026-05-18 16:24:46', NULL),
(397, 323, 'WEB AULA VIRTUAL', 1, 0.00, 0.00, '2026-05-18 16:24:46', '2026-05-18 16:24:46', NULL),
(398, 324, 'WEB FUSION AULA VIRTUAL', 1, 0.00, 0.00, '2026-05-18 16:32:41', '2026-05-18 16:32:41', NULL),
(399, 325, 'SISTEMA EDUACTIVO- E-COMERCE-AULA VIRTUAL COTIZACION', 1, 2200.00, 2200.00, '2026-05-18 16:35:39', '2026-05-18 16:35:39', NULL),
(400, 326, 'RESTRUCTURACION E-COMMERCE', 1, 850.00, 850.00, '2026-05-19 14:47:35', '2026-05-19 14:47:35', NULL),
(401, 327, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-05-19 15:44:04', '2026-05-19 15:44:04', NULL),
(402, 328, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-20 13:21:36', '2026-05-20 13:21:36', NULL),
(403, 329, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-20 13:23:38', '2026-05-20 13:23:38', NULL),
(404, 330, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-20 13:26:46', '2026-05-20 13:26:46', NULL),
(405, 331, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-20 13:28:58', '2026-05-20 13:28:58', NULL),
(406, 332, 'WEB E-COMMERCE', 1, 740.00, 740.00, '2026-05-21 13:50:53', '2026-05-21 13:50:53', NULL),
(407, 332, 'DOMINIO.PE', 1, 110.00, 110.00, '2026-05-21 13:50:53', '2026-05-21 13:50:53', NULL),
(408, 333, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-05-21 17:57:52', '2026-05-21 17:57:52', NULL),
(409, 334, 'WEB E-COMMERCE', 1, 550.00, 550.00, '2026-05-21 18:10:36', '2026-05-21 18:10:36', NULL),
(410, 335, 'WEB FUSION E-COMMERCE', 1, 550.00, 550.00, '2026-05-21 18:10:55', '2026-05-21 18:10:55', NULL),
(411, 336, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-05-21 18:16:46', '2026-05-21 18:16:46', NULL),
(412, 337, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-05-21 18:16:57', '2026-05-21 18:16:57', NULL),
(413, 338, 'WEB E-COMMERCE', 1, 550.00, 550.00, '2026-05-21 18:17:14', '2026-05-21 18:17:14', NULL),
(414, 339, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-25 13:49:33', '2026-05-25 13:49:33', NULL),
(415, 340, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-05-25 14:22:52', '2026-05-25 14:22:52', NULL),
(416, 341, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-05-25 15:49:44', '2026-05-25 15:49:44', NULL),
(417, 342, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-05-30 16:19:43', '2026-05-30 16:19:43', NULL),
(418, 343, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-06-01 17:10:48', '2026-06-01 17:10:48', NULL),
(419, 344, 'WEB E-COMMERCE', 1, 550.00, 550.00, '2026-06-03 14:48:46', '2026-06-03 14:48:46', NULL),
(420, 345, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-06-03 16:18:37', '2026-06-03 16:18:37', NULL),
(421, 346, 'WEB INFORMATIVA', 1, 649.99, 649.99, '2026-06-03 17:59:01', '2026-06-03 17:59:01', NULL),
(422, 347, 'WEB INFORMATIVA', 1, 649.99, 649.99, '2026-06-03 17:59:26', '2026-06-03 17:59:26', NULL),
(423, 348, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-06-06 14:41:39', '2026-06-06 14:41:39', NULL),
(424, 348, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-06 14:41:39', '2026-06-06 14:41:39', NULL),
(425, 349, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-06-06 15:11:55', '2026-06-06 15:11:55', NULL),
(426, 349, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-06 15:11:55', '2026-06-06 15:11:55', NULL),
(427, 350, 'WEB E-COMMERCE', 1, 550.00, 550.00, '2026-06-10 00:23:33', '2026-06-10 00:23:33', NULL),
(428, 350, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-10 00:23:33', '2026-06-10 00:23:33', NULL),
(429, 351, 'DOMINIO Y HOSTING (Almacenamiento SSD)', 1, 250.00, 250.00, '2026-06-10 20:30:58', '2026-06-10 20:30:58', NULL),
(430, 352, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-06-11 23:49:40', '2026-06-11 23:49:40', NULL),
(431, 353, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-06-12 22:52:25', '2026-06-12 22:52:25', NULL),
(432, 353, 'LIBRO DE RECLAMACIONES', 1, 150.00, 150.00, '2026-06-12 22:52:25', '2026-06-12 22:52:25', NULL),
(433, 354, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-06-12 23:17:21', '2026-06-12 23:17:21', NULL),
(434, 355, 'PLUGINS', 1, 280.00, 280.00, '2026-06-16 15:14:38', '2026-06-16 15:14:38', NULL),
(435, 355, 'REDES SOCIALES', 1, 450.00, 450.00, '2026-06-16 15:14:39', '2026-06-16 15:14:39', NULL),
(436, 355, 'REDES SOCIALES', 1, 850.00, 850.00, '2026-06-16 15:14:39', '2026-06-16 15:14:39', NULL),
(437, 356, 'PLUGINS', 1, 220.00, 220.00, '2026-06-16 15:26:26', '2026-06-16 15:26:26', NULL),
(438, 356, 'SEGURIDAD WEB - DMJ', 1, 0.00, 0.00, '2026-06-16 15:26:26', '2026-06-16 15:26:26', NULL),
(439, 357, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-06-17 18:05:54', '2026-06-17 18:05:54', NULL),
(440, 357, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-17 18:05:54', '2026-06-17 18:05:54', NULL),
(441, 358, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-06-22 14:02:00', '2026-06-22 14:02:00', NULL),
(442, 359, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-06-22 14:37:32', '2026-06-22 14:37:32', NULL),
(443, 359, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-22 14:37:32', '2026-06-22 14:37:32', NULL),
(444, 359, 'PLUGINS', 1, 220.00, 220.00, '2026-06-22 14:37:32', '2026-06-22 14:37:32', NULL),
(445, 359, 'SISTEMA DE COTIZACIÓN', 1, 1500.00, 1500.00, '2026-06-22 14:37:32', '2026-06-22 14:37:32', NULL),
(446, 359, 'CHAT GPT - AGENTE', 1, 800.00, 800.00, '2026-06-22 14:37:32', '2026-06-22 14:37:32', NULL),
(447, 360, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-06-22 14:51:43', '2026-06-22 14:51:43', NULL),
(448, 360, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-22 14:51:43', '2026-06-22 14:51:43', NULL),
(449, 360, 'PLUGINS', 1, 220.00, 220.00, '2026-06-22 14:51:43', '2026-06-22 14:51:43', NULL),
(450, 360, 'CHAT GPT - AGENTE', 1, 800.00, 800.00, '2026-06-22 14:51:43', '2026-06-22 14:51:43', NULL),
(451, 361, 'WEB INFORMATIVA', 1, 700.00, 700.00, '2026-06-22 15:07:08', '2026-06-22 15:07:08', NULL),
(452, 361, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-22 15:07:08', '2026-06-22 15:07:08', NULL),
(453, 361, 'PLUGINS', 1, 220.00, 220.00, '2026-06-22 15:07:08', '2026-06-22 15:07:08', NULL),
(454, 361, 'CHAT GPT - AGENTE', 1, 800.00, 800.00, '2026-06-22 15:07:08', '2026-06-22 15:07:08', NULL),
(455, 361, 'PAGOS INCLUYEN IGV', 1, 0.00, 0.00, '2026-06-22 15:07:08', '2026-06-22 15:07:08', NULL),
(456, 362, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-06-22 16:42:36', '2026-06-22 16:42:36', NULL),
(457, 363, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-06-22 17:15:28', '2026-06-22 17:15:28', NULL),
(458, 363, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-06-22 17:15:28', '2026-06-22 17:15:28', NULL),
(459, 363, 'RESTRUCTURACION E-COMMERCE', 1, 600.00, 600.00, '2026-06-22 17:15:28', '2026-06-22 17:15:28', NULL),
(460, 364, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-06-22 17:16:59', '2026-06-22 17:16:59', NULL),
(461, 364, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-06-22 17:16:59', '2026-06-22 17:16:59', NULL),
(462, 364, 'RESTRUCTURACION E-COMMERCE', 1, 600.00, 600.00, '2026-06-22 17:16:59', '2026-06-22 17:16:59', NULL),
(463, 365, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-06-23 14:11:20', '2026-06-23 14:11:20', NULL),
(464, 365, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-06-23 14:11:20', '2026-06-23 14:11:20', NULL),
(465, 365, 'PLUGINS', 1, 220.00, 220.00, '2026-06-23 14:11:20', '2026-06-23 14:11:20', NULL),
(466, 365, 'PAGOS INCLUYEN IGV', 1, 0.00, 0.00, '2026-06-23 14:11:20', '2026-06-23 14:11:20', NULL),
(467, 366, 'WEB INFORMATIVA', 1, 600.00, 600.00, '2026-06-23 18:23:52', '2026-06-23 18:23:52', NULL),
(468, 367, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-06-26 13:53:23', '2026-06-26 13:53:23', NULL),
(469, 368, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-07-08 17:26:17', '2026-07-08 17:26:17', NULL),
(470, 369, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-07-08 17:26:50', '2026-07-08 17:26:50', NULL),
(471, 370, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-07-10 18:02:02', '2026-07-10 18:02:02', NULL),
(472, 370, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-10 18:02:02', '2026-07-10 18:02:02', NULL),
(473, 371, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-07-13 15:14:09', '2026-07-13 15:14:09', NULL),
(474, 371, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-13 15:14:10', '2026-07-13 15:14:10', NULL),
(475, 372, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-07-13 16:28:55', '2026-07-13 16:28:55', NULL),
(476, 373, 'HOSTING CORPORATIVO', 1, 250.00, 250.00, '2026-07-14 00:45:19', '2026-07-14 00:45:19', NULL),
(477, 374, 'HOSTING CORPORATIVO', 1, 250.00, 250.00, '2026-07-14 00:46:02', '2026-07-14 00:46:02', NULL),
(478, 375, 'REDES SOCIALES', 1, 0.00, 0.00, '2026-07-18 17:27:53', '2026-07-18 17:27:53', NULL),
(479, 376, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-07-22 17:49:52', '2026-07-22 17:49:52', NULL),
(480, 376, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-22 17:49:53', '2026-07-22 17:49:53', NULL),
(481, 377, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-07-22 17:50:31', '2026-07-22 17:50:31', NULL),
(482, 377, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-22 17:50:31', '2026-07-22 17:50:31', NULL),
(483, 378, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-07-23 15:05:47', '2026-07-23 15:05:47', NULL),
(484, 378, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-23 15:05:47', '2026-07-23 15:05:47', NULL),
(485, 379, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-07-30 14:34:55', '2026-07-30 14:34:55', NULL),
(486, 379, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-30 14:34:55', '2026-07-30 14:34:55', NULL),
(487, 380, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-07-31 17:32:58', '2026-07-31 17:32:58', NULL),
(488, 380, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-07-31 17:32:58', '2026-07-31 17:32:58', NULL),
(489, 381, 'WEB INFORMATIVA', 1, 1800.00, 1800.00, '2026-08-06 14:38:07', '2026-08-06 14:38:07', NULL),
(490, 381, 'WEB AULA VIRTUAL', 1, 0.00, 0.00, '2026-08-06 14:38:07', '2026-08-06 14:38:07', NULL),
(491, 382, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-06 16:35:34', '2026-08-06 16:35:34', NULL),
(492, 382, 'CAPACITACION MARKETING PROFESIONAL', 1, 350.00, 350.00, '2026-08-06 16:35:34', '2026-08-06 16:35:34', NULL),
(493, 383, 'WEB E-COMMERCE', 1, 600.00, 600.00, '2026-08-10 20:31:19', '2026-08-10 20:31:19', NULL),
(494, 383, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-08-10 20:31:19', '2026-08-10 20:31:19', NULL),
(495, 383, 'LIBRO DE RECLAMACIONES', 1, 150.00, 150.00, '2026-08-10 20:31:19', '2026-08-10 20:31:19', NULL),
(496, 383, 'PLUGINS', 1, 180.00, 180.00, '2026-08-10 20:31:19', '2026-08-10 20:31:19', NULL),
(497, 384, 'WEB E-COMMERCE', 1, 1100.00, 1100.00, '2026-08-10 20:52:26', '2026-08-10 20:52:26', NULL),
(498, 384, 'RESTRUCTURACION BASICA', 1, 0.00, 0.00, '2026-08-10 20:52:26', '2026-08-10 20:52:26', NULL),
(499, 384, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-08-10 20:52:26', '2026-08-10 20:52:26', NULL),
(500, 385, 'WEB E-COMMERCE', 1, 650.00, 650.00, '2026-08-17 16:29:18', '2026-08-17 16:29:18', NULL),
(501, 385, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-08-17 16:29:18', '2026-08-17 16:29:18', NULL),
(502, 386, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-20 14:15:19', '2026-08-20 14:15:19', NULL),
(503, 387, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-20 14:53:34', '2026-08-20 14:53:34', NULL),
(504, 388, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-20 16:02:08', '2026-08-20 16:02:08', NULL),
(505, 389, 'RESTRUCTURACION E-COMMERCE', 1, 650.00, 650.00, '2026-08-20 23:35:57', '2026-08-20 23:35:57', NULL),
(506, 389, 'PLUNGIN MULTILENGUAJE', 1, 120.00, 120.00, '2026-08-20 23:35:57', '2026-08-20 23:35:57', NULL),
(507, 390, 'WEB INFORMATIVA', 1, 1200.00, 1200.00, '2026-08-20 23:57:12', '2026-08-20 23:57:12', NULL),
(508, 391, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-08-21 13:19:04', '2026-08-21 13:19:04', NULL),
(509, 391, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-08-21 13:19:04', '2026-08-21 13:19:04', NULL),
(510, 392, 'WEB E-COMMERCE', 1, 1500.00, 1500.00, '2026-08-21 14:14:07', '2026-08-21 14:14:07', NULL),
(511, 392, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-08-21 14:14:07', '2026-08-21 14:14:07', NULL),
(512, 393, 'WEB INFORMATIVA', 1, 850.00, 850.00, '2026-08-22 13:42:37', '2026-08-22 13:42:37', NULL),
(513, 394, 'WEB INFORMATIVA', 1, 850.00, 850.00, '2026-08-22 13:44:50', '2026-08-22 13:44:50', NULL),
(514, 394, 'MANTENIMIENTO ANUAL', 1, 250.00, 250.00, '2026-08-22 13:44:50', '2026-08-22 13:44:50', NULL),
(515, 395, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-22 16:35:58', '2026-08-22 16:35:58', NULL),
(516, 396, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-08-22 17:06:49', '2026-08-22 17:06:49', NULL),
(517, 397, 'SISTEMA DE GESTION ERP - AGV', 1, 2800.00, 2800.00, '2026-08-25 15:23:41', '2026-08-25 15:23:41', NULL),
(518, 398, 'SISTEMA DE GESTION ERP - AGV', 1, 3200.00, 3200.00, '2026-08-25 15:24:05', '2026-08-25 15:24:05', NULL),
(519, 399, 'WEB FUSION E-COMMERCE', 1, 2500.00, 2500.00, '2026-08-26 00:40:38', '2026-08-26 00:40:38', NULL),
(520, 400, 'DESARROLLO DE MANUAL DE MARCA - VC', 1, 850.00, 850.00, '2026-08-26 13:38:07', '2026-08-26 13:38:07', NULL),
(521, 401, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-08-26 14:38:21', '2026-08-26 14:38:21', NULL),
(522, 401, 'RESTRUCTURACION E-COMMERCE', 1, 700.00, 700.00, '2026-08-26 14:38:21', '2026-08-26 14:38:21', NULL),
(524, 403, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 16:34:57', '2026-08-31 16:34:57', NULL),
(525, 404, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 16:37:31', '2026-08-31 16:37:31', NULL),
(526, 405, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 16:50:57', '2026-08-31 16:50:57', NULL),
(527, 406, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 16:51:53', '2026-08-31 16:51:53', NULL),
(528, 407, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-08-31 17:00:32', '2026-08-31 17:00:32', NULL),
(529, 408, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 17:01:44', '2026-08-31 17:01:44', NULL),
(530, 409, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 17:02:43', '2026-08-31 17:02:43', NULL),
(531, 410, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-08-31 17:07:05', '2026-08-31 17:07:05', NULL),
(532, 411, 'PLUGINS', 1, 0.00, 0.00, '2026-09-01 21:55:43', '2026-09-01 21:55:43', NULL),
(533, 411, 'PLUGIN E-COMMERCE MULTICATEGORIA', 1, 167.00, 167.00, '2026-09-01 21:55:43', '2026-09-01 21:55:43', NULL),
(534, 411, 'PLUGIN E-COMMERCE LATERAL DE DATOS', 1, 172.00, 172.00, '2026-09-01 21:55:43', '2026-09-01 21:55:43', NULL),
(535, 412, 'WEB E-COMMERCE', 10, 650.00, 6500.00, '2026-09-03 16:44:14', '2026-09-03 16:44:14', NULL),
(536, 412, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-09-03 16:44:14', '2026-09-03 16:44:14', NULL),
(537, 413, 'WEB E-COMMERCE', 1, 600.00, 600.00, '2026-09-06 22:21:30', '2026-09-06 22:21:30', NULL),
(538, 414, 'REDES SOCIALES', 1, 850.00, 850.00, '2026-09-07 16:08:00', '2026-09-07 16:08:00', NULL),
(539, 414, 'RENOVACIÓN DE SERVICIO', 1, 280.00, 280.00, '2026-09-07 16:08:00', '2026-09-07 16:08:00', NULL),
(540, 415, 'WEB E-COMMERCE', 1, 600.00, 600.00, '2026-09-08 18:21:55', '2026-09-08 18:21:55', NULL),
(541, 415, 'RESTRUCTURACION BASICA', 1, 0.00, 0.00, '2026-09-08 18:21:55', '2026-09-08 18:21:55', NULL),
(542, 416, 'WEB E-COMMERCE', 1, 1200.00, 1200.00, '2026-09-17 15:35:49', '2026-09-17 15:35:49', NULL),
(543, 416, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-09-17 15:35:49', '2026-09-17 15:35:49', NULL),
(544, 416, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-09-17 15:35:49', '2026-09-17 15:35:49', NULL),
(545, 417, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-09-18 13:41:47', '2026-09-18 13:41:47', NULL),
(546, 417, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-09-18 13:41:47', '2026-09-18 13:41:47', NULL),
(547, 418, 'BRANDING', 1, 750.00, 750.00, '2026-09-19 18:32:53', '2026-09-19 18:32:53', NULL),
(548, 419, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-09-21 13:54:11', '2026-09-21 13:54:11', NULL),
(551, 422, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-09-25 16:52:17', '2026-09-25 16:52:17', NULL),
(552, 423, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-09-25 19:39:12', '2026-09-25 19:39:12', NULL),
(558, 427, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-09-29 17:36:26', '2026-09-29 17:36:26', NULL),
(559, 428, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-09-30 14:27:54', '2026-09-30 14:27:54', NULL),
(560, 428, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-09-30 14:27:54', '2026-09-30 14:27:54', NULL),
(561, 429, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-10-02 14:49:14', '2026-10-02 14:49:14', NULL),
(562, 430, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-08 15:47:37', '2026-10-08 15:47:37', NULL),
(563, 430, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-08 15:47:37', '2026-10-08 15:47:37', NULL),
(564, 430, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-10-08 15:47:37', '2026-10-08 15:47:37', NULL),
(565, 431, 'WEB E-COMMERCE', 1, 849.98, 849.98, '2026-10-12 22:04:41', '2026-10-12 22:04:41', NULL),
(566, 431, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-12 22:04:41', '2026-10-12 22:04:41', NULL),
(567, 431, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-10-12 22:04:41', '2026-10-12 22:04:41', NULL),
(568, 432, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-10-12 22:28:26', '2026-10-12 22:28:26', NULL),
(569, 432, 'BRANDING', 1, 850.00, 850.00, '2026-10-12 22:28:26', '2026-10-12 22:28:26', NULL),
(570, 433, 'RESTRUCTURACION BASICA', 1, 600.00, 600.00, '2026-10-14 20:31:48', '2026-10-14 20:31:48', NULL),
(573, 435, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-10-14 20:35:12', '2026-10-14 20:35:12', NULL),
(574, 435, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-14 20:35:12', '2026-10-14 20:35:12', NULL),
(575, 436, 'WEB INFORMATIVA', 1, 350.00, 350.00, '2026-10-14 21:19:09', '2026-10-14 21:19:09', NULL),
(576, 436, 'MIGRACIÓN DE SERVICIO', 1, 0.00, 0.00, '2026-10-14 21:19:09', '2026-10-14 21:19:09', NULL),
(577, 437, 'WEB INFORMATIVA', 1, 700.00, 700.00, '2026-10-16 17:09:16', '2026-10-16 17:09:16', NULL),
(578, 438, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-16 17:29:05', '2026-10-16 17:29:05', NULL),
(579, 438, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-16 17:29:05', '2026-10-16 17:29:05', NULL),
(580, 439, 'WEB E-COMMERCE', 1, 849.97, 849.97, '2026-10-16 23:01:35', '2026-10-16 23:01:35', NULL),
(581, 439, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-16 23:01:35', '2026-10-16 23:01:35', NULL),
(582, 440, 'RESTRUCTURACION BASICA', 1, 549.93, 549.93, '2026-10-19 16:37:43', '2026-10-19 16:37:43', NULL),
(583, 440, 'SERVICIO WEB RESPONSIVE - INCLIYE IGV', 1, 0.00, 0.00, '2026-10-19 16:37:43', '2026-10-19 16:37:43', NULL),
(584, 441, 'RESTRUCTURACION BASICA', 1, 749.99, 749.99, '2026-10-19 16:50:21', '2026-10-19 16:50:21', NULL),
(585, 441, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-19 16:50:21', '2026-10-19 16:50:21', NULL),
(586, 441, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-10-19 16:50:21', '2026-10-19 16:50:21', NULL),
(587, 441, 'PLUGINS', 1, 0.00, 0.00, '2026-10-19 16:50:21', '2026-10-19 16:50:21', NULL),
(588, 442, 'PLUGINS', 1, 320.00, 320.00, '2026-10-20 17:44:13', '2026-10-20 17:44:13', NULL),
(589, 443, 'PLUGINS', 1, 320.00, 320.00, '2026-10-20 17:44:51', '2026-10-20 17:44:51', NULL),
(591, 445, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-10-21 14:35:46', '2026-10-21 14:35:46', NULL),
(592, 445, 'RESTRUCTURACION E-COMMERCE', 1, 700.00, 700.00, '2026-10-21 14:35:46', '2026-10-21 14:35:46', NULL),
(598, 450, 'WEB AULA VIRTUAL', 1, 850.00, 850.00, '2026-10-21 23:33:27', '2026-10-21 23:33:27', NULL),
(599, 450, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-10-21 23:33:27', '2026-10-21 23:33:27', NULL),
(600, 450, 'WEB INFORMATIVA', 1, 0.00, 0.00, '2026-10-21 23:33:27', '2026-10-21 23:33:27', NULL),
(601, 451, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-22 21:09:05', '2026-10-22 21:09:05', NULL),
(602, 451, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-22 21:09:05', '2026-10-22 21:09:05', NULL),
(603, 452, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-22 22:15:32', '2026-10-22 22:15:32', NULL),
(604, 452, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-22 22:15:32', '2026-10-22 22:15:32', NULL),
(605, 453, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-10-23 13:51:28', '2026-10-23 13:51:28', NULL),
(606, 454, 'WEB INFORMATIVA', 1, 850.00, 850.00, '2026-10-23 16:02:46', '2026-10-23 16:02:46', NULL),
(607, 454, 'TARJETAS CORPORATIVAS', 1, 120.00, 120.00, '2026-10-23 16:02:46', '2026-10-23 16:02:46', NULL),
(608, 455, 'WEB INFORMATIVA', 1, 649.99, 649.99, '2026-10-23 16:21:23', '2026-10-23 16:21:23', NULL),
(609, 455, 'PAGO ÚNICO DE SERVICIO', 1, 0.00, 0.00, '2026-10-23 16:21:23', '2026-10-23 16:21:23', NULL),
(617, 459, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-23 18:07:22', '2026-10-23 18:07:22', NULL),
(618, 459, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-23 18:07:22', '2026-10-23 18:07:22', NULL),
(620, 461, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-10-26 21:07:53', '2026-10-26 21:07:53', NULL),
(621, 461, 'MANTENIMIENTO ANUAL', 1, 280.00, 280.00, '2026-10-26 21:07:53', '2026-10-26 21:07:53', NULL),
(622, 462, 'IMPLEMENTACIÓN AGENTE IA - n8n - VPS', 1, 1800.00, 1800.00, '2026-10-27 22:05:48', '2026-10-27 22:05:48', NULL),
(623, 462, 'AGENTE CHAT GPT PRO x20', 1, 1670.00, 1670.00, '2026-10-27 22:05:48', '2026-10-27 22:05:48', NULL),
(624, 463, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-10-27 23:27:59', '2026-10-27 23:27:59', NULL),
(625, 463, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-27 23:27:59', '2026-10-27 23:27:59', NULL),
(626, 464, 'WEB E-COMMERCE', 1, 1700.00, 1700.00, '2026-10-28 17:23:40', '2026-10-28 17:23:40', NULL),
(627, 464, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-10-28 17:23:40', '2026-10-28 17:23:40', NULL),
(628, 465, 'RESTRUCTURACION BASICA', 1, 550.00, 550.00, '2026-10-30 17:47:55', '2026-10-30 17:47:55', NULL),
(630, 467, 'WEB INFORMATIVA', 1, 750.00, 750.00, '2026-11-02 22:27:17', '2026-11-02 22:27:17', NULL),
(631, 468, 'SISTEMA DE GESTION ERP - AGV', 1, 0.00, 0.00, '2026-11-03 14:00:54', '2026-11-03 14:00:54', NULL),
(633, 470, 'WEB INFORMATIVA', 1, 280.00, 280.00, '2026-11-03 20:18:05', '2026-11-03 20:18:05', NULL),
(634, 470, 'RENOVACIÓN DE SERVICIO DEL 07/02/2026 AL 07/02/2027', 1, 0.00, 0.00, '2026-11-03 20:18:05', '2026-11-03 20:18:05', NULL),
(635, 471, 'WEB INFORMATIVA', 1, 280.00, 280.00, '2026-11-03 22:21:07', '2026-11-03 22:21:07', NULL),
(636, 471, 'RENOVACIÓN DE SERVICIO DEL 07/02/2027 AL 07/02/2028', 1, 0.00, 0.00, '2026-11-03 22:21:07', '2026-11-03 22:21:07', NULL),
(637, 472, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-11-05 20:14:48', '2026-11-05 20:14:48', NULL),
(638, 473, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-05 22:11:03', '2026-11-05 22:11:03', NULL),
(639, 473, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-05 22:11:03', '2026-11-05 22:11:03', NULL),
(640, 474, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-06 13:52:35', '2026-11-06 13:52:35', NULL),
(641, 475, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-06 14:12:37', '2026-11-06 14:12:37', NULL),
(642, 475, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-06 14:12:37', '2026-11-06 14:12:37', NULL),
(643, 476, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-06 14:13:03', '2026-11-06 14:13:03', NULL),
(644, 476, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-06 14:13:03', '2026-11-06 14:13:03', NULL),
(652, 482, 'REDES SOCIALES', 1, 550.00, 550.00, '2026-11-07 00:26:42', '2026-11-07 00:26:42', NULL),
(653, 482, 'REDES SOCIALES', 1, 1200.00, 1200.00, '2026-11-07 00:26:42', '2026-11-07 00:26:42', NULL),
(654, 483, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-11-07 18:07:11', '2026-11-07 18:07:11', NULL),
(655, 483, 'REDES SOCIALES', 1, 750.00, 750.00, '2026-11-07 18:07:11', '2026-11-07 18:07:11', NULL),
(657, 485, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-10 13:51:12', '2026-11-10 13:51:12', NULL),
(658, 485, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-10 13:51:12', '2026-11-10 13:51:12', NULL),
(659, 486, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-10 15:47:35', '2026-11-10 15:47:35', NULL),
(660, 486, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-10 15:47:35', '2026-11-10 15:47:35', NULL),
(661, 487, 'WEB AULA VIRTUAL', 1, 58650.00, 58650.00, '2026-11-10 17:49:44', '2026-11-10 17:49:44', NULL);
INSERT INTO `quotation_items` (`id`, `quotation_id`, `service_name`, `quantity`, `price`, `total`, `created_at`, `updated_at`, `image_path`) VALUES
(662, 488, 'WEB E-COMMERCE', 1, 2200.00, 2200.00, '2026-11-10 19:53:19', '2026-11-10 19:53:19', NULL),
(663, 488, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-10 19:53:19', '2026-11-10 19:53:19', NULL),
(664, 488, 'LIBRO DE RECLAMACIONES', 1, 0.00, 0.00, '2026-11-10 19:53:19', '2026-11-10 19:53:19', NULL),
(665, 489, 'PLUGIN YOAST SEO', 1, 320.00, 320.00, '2026-11-17 16:04:47', '2026-11-17 16:04:47', NULL),
(666, 489, 'PLUGIN DE ESTADÍSTICA', 1, 0.00, 0.00, '2026-11-17 16:04:47', '2026-11-17 16:04:47', NULL),
(667, 489, 'PLUGIN DE OPTIMIZACIÓN', 1, 0.00, 0.00, '2026-11-17 16:04:47', '2026-11-17 16:04:47', NULL),
(668, 490, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-11-19 14:01:41', '2026-11-19 14:01:41', NULL),
(669, 491, 'WEB INFORMATIVA', 1, 700.00, 700.00, '2026-11-19 16:27:19', '2026-11-19 16:27:19', NULL),
(670, 492, 'WEB INFORMATIVA', 1, 700.00, 700.00, '2026-11-19 23:22:22', '2026-11-19 23:22:22', NULL),
(671, 493, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-11-20 15:18:11', '2026-11-20 15:18:11', NULL),
(675, 496, 'WEB E-COMMERCE', 1, 750.00, 750.00, '2026-11-21 22:58:19', '2026-11-21 22:58:19', NULL),
(676, 496, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-21 22:58:19', '2026-11-21 22:58:19', NULL),
(677, 497, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-11-23 16:48:09', '2026-11-23 16:48:09', NULL),
(678, 497, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-23 16:48:09', '2026-11-23 16:48:09', NULL),
(679, 498, 'WEB INFORMATIVA', 1, 650.00, 650.00, '2026-11-23 21:24:32', '2026-11-23 21:24:32', NULL),
(680, 499, 'PLUGIN YOAST SEO', 1, 320.00, 320.00, '2026-11-24 15:53:55', '2026-11-24 15:53:55', NULL),
(681, 499, 'ESTADÍSTICA - OP`TIMIZACIÓN', 1, 0.00, 0.00, '2026-11-24 15:53:55', '2026-11-24 15:53:55', NULL),
(682, 500, 'WEB INFORMATIVA', 1, 700.00, 700.00, '2026-11-24 18:12:11', '2026-11-24 18:12:11', NULL),
(686, 503, 'PLUGIN YOAST SEO', 1, 320.00, 320.00, '2026-11-25 19:22:22', '2026-11-25 19:22:22', NULL),
(687, 503, 'LICECIAS POR 3 AÑOS - CAPACITACIONES (Duración 2 meses)', 1, 0.00, 0.00, '2026-11-25 19:22:22', '2026-11-25 19:22:22', NULL),
(688, 504, 'WEB E-COMMERCE', 1, 850.00, 850.00, '2026-11-25 23:17:48', '2026-11-25 23:17:48', NULL),
(689, 504, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-25 23:17:48', '2026-11-25 23:17:48', NULL),
(690, 505, 'RESTRUCTURACION BASICA', 1, 1350.00, 1350.00, '2026-11-26 15:55:47', '2026-11-26 15:55:47', NULL),
(691, 505, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-11-26 15:55:47', '2026-11-26 15:55:47', NULL),
(692, 505, 'REESTRUCUTRACIONES WEBS (3 SERVICIOS) - CAPACITACIONES', 1, 0.00, 0.00, '2026-11-26 15:55:47', '2026-11-26 15:55:47', NULL),
(693, 506, 'RESTRUCTURACION E-COMMERCE', 1, 550.00, 550.00, '2026-11-27 20:15:59', '2026-11-27 20:15:59', NULL),
(694, 507, 'PLUGIN YOAST SEO', 1, 320.00, 320.00, '2026-12-02 15:11:57', '2026-12-02 15:11:57', NULL),
(695, 508, 'WEB E-COMMERCE', 1, 700.00, 700.00, '2026-12-02 16:49:29', '2026-12-02 16:49:29', NULL),
(696, 508, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-12-02 16:49:29', '2026-12-02 16:49:29', NULL),
(729, 541, 'WEB E-COMMERCE', 1, 0.00, 0.00, '2026-12-11 15:26:38', '2026-12-11 15:26:38', NULL),
(730, 541, 'RESTRUCTURACION E-COMMERCE', 1, 0.00, 0.00, '2026-12-11 15:26:38', '2026-12-11 15:26:38', NULL),
(731, 542, 'SISTEMA DE GESTION ERP', 1, 2400.00, 2400.00, '2026-12-14 15:07:38', '2026-12-14 15:07:38', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `service_images`
--

CREATE TABLE `service_images` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `service_images`
--

INSERT INTO `service_images` (`id`, `name`, `filename`, `path`, `is_active`, `order`, `created_at`, `updated_at`) VALUES
(1, 'Web Informativa', 'web-informativa.png', 'service_images/web-informativa.png', 1, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(2, 'Web E-Commerce', 'E-COMERCE.png', 'service_images/E-COMERCE.png', 1, 2, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(3, 'Aula Virtual', 'aula-virtual.png', 'service_images/aula-virtual.png', 1, 3, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(4, 'Posicionamiento SEO', 'posicionamiento-seo.png', 'service_images/posicionamiento-seo.png', 1, 4, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(5, 'Yoast SEO', 'yoast-seo.png', 'service_images/yoast-seo.png', 1, 5, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(6, 'Reestructuración', 'restructuracion.png', 'service_images/restructuracion.png', 1, 6, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(7, 'ANTIVIRUS', '1764976277_ANTIVIRUS.png', 'service_images/1764976277_ANTIVIRUS.png', 1, 7, '2025-12-06 04:11:17', '2025-12-06 04:11:17'),
(37, '1', '1775579383_0_1.png', 'service_images/1775579383_0_1.png', 1, 24, '2026-04-07 16:29:44', '2026-04-07 16:29:44'),
(38, '2', '1775579384_1_2.png', 'service_images/1775579384_1_2.png', 1, 25, '2026-04-07 16:29:44', '2026-04-07 16:29:44'),
(40, 'Sistema de Gestion ERP', '8f9be62d-164d-4317-84da-73babd0bfb46.pdf', 'service_images/8f9be62d-164d-4317-84da-73babd0bfb46.pdf', 1, 26, '2026-12-04 17:03:21', '2026-12-04 17:03:21'),
(41, 'PLUGINS SEO', 'f7fa3d4d-ff34-4d18-a5d2-b1a40185af7c.pdf', 'service_images/f7fa3d4d-ff34-4d18-a5d2-b1a40185af7c.pdf', 1, 27, '2026-12-04 23:49:31', '2026-12-04 23:49:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `service_mappings`
--

CREATE TABLE `service_mappings` (
  `id` bigint UNSIGNED NOT NULL,
  `service_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `service_image_id` bigint UNSIGNED NOT NULL,
  `order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `service_mappings`
--

INSERT INTO `service_mappings` (`id`, `service_name`, `service_image_id`, `order`, `created_at`, `updated_at`) VALUES
(1, 'WEB INFORMATIVA', 1, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(2, 'WEB FUSION E-COMMERCE', 1, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(3, 'WEB FUSION AULA VIRTUAL', 1, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(4, 'WEB E-COMMERCE', 2, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(5, 'WEB FUSION E-COMMERCE', 2, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(6, 'WEB AULA VIRTUAL', 3, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(7, 'WEB FUSION AULA VIRTUAL', 3, 1, '2025-12-06 02:45:18', '2025-12-06 02:45:18'),
(8, 'POSICIONAMIENTO SEO', 4, 1, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(9, 'PLUGIN YOAST SEO', 5, 1, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(10, 'RESTRUCTURACION BASICA', 6, 1, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(11, 'RESTRUCTURACION E-COMMERCE', 6, 1, '2025-12-06 02:45:19', '2025-12-06 02:45:19'),
(12, 'LICENCIA DE ANTIVIRUS', 7, 0, '2025-12-06 04:11:33', '2025-12-06 04:11:33'),
(19, 'LICENCIA DE ANTIVIRUS', 7, 1, '2026-01-08 00:28:46', '2026-01-08 00:28:46'),
(39, 'RESTRUCTURACION E-COMMERCE', 37, 1, '2026-04-07 16:29:44', '2026-04-07 16:29:44'),
(40, 'RESTRUCTURACION E-COMMERCE', 38, 2, '2026-04-07 16:29:44', '2026-04-07 16:29:44'),
(41, 'SISTEMA EDUACTIVO- E-COMERCE-AULA VIRTUAL COTIZACION', 1, 0, '2026-05-18 16:33:31', '2026-05-18 16:33:31'),
(42, 'SISTEMA EDUACTIVO- E-COMERCE-AULA VIRTUAL COTIZACION', 2, 1, '2026-05-18 16:34:13', '2026-05-18 16:34:13'),
(43, 'SISTEMA EDUACTIVO- E-COMERCE-AULA VIRTUAL COTIZACION', 3, 2, '2026-05-18 16:34:32', '2026-05-18 16:34:32'),
(44, 'SISTEMA DE GESTION ERP', 40, 0, '2026-12-04 17:03:21', '2026-12-04 17:03:21'),
(45, 'PLUGINS DE SEO Y POSICIONAMIENTO', 41, 0, '2026-12-04 23:49:31', '2026-12-04 23:49:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('M9597HsLvgeWc7LEoDTQratywtXaizgNwjnYDwQ8', 1, '38.250.151.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiNGFEM1FTaEVsOHdlbGdNcU9BT0hSZ3FERkdkM3RuRGhOZVZ3dGdJaCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjUwOiJodHRwczovL3Npc3RlbWEudmlhY29tdW5pY2F0aXZhLmNvbS9xdW90YXRpb25zLzE4OSI7czo1OiJyb3V0ZSI7czoxNToicXVvdGF0aW9ucy5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1772199191),
('N2r9pNG3ntDpld0iBRCPa0srws6YOihOAJ5WOVKe', 1, '38.250.151.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUVRMbTROSUxrUWpuSEVocVBLZEgzSmQydFVweUx0RmxmbkxVQTM5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDk6Imh0dHBzOi8vc2lzdGVtYS52aWFjb211bmljYXRpdmEuY29tL2FwaS9yZW1pbmRlcnMiO3M6NToicm91dGUiO3M6MTM6ImFwaS5yZW1pbmRlcnMiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1772205783),
('ocTFjmTDsCD97W9nzLo4maVmxt8Vs0WJPnnhyMLg', 1, '38.250.151.3', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiVXY0ZXpPN3ZvYU41VnhaTU9tY0JxQXRNc3JJNVp4VEVjS2tmS2RsMCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQ5OiJodHRwczovL3Npc3RlbWEudmlhY29tdW5pY2F0aXZhLmNvbS9hcGkvcmVtaW5kZXJzIjtzOjU6InJvdXRlIjtzOjEzOiJhcGkucmVtaW5kZXJzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1772206031);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'quotation_email_message', 'Hola [Nombre],\r\nAdjunto encontrarás la cotización solicitada para el servicio de [Servicio].\r\nQuedamos atentos a tus comentarios.\r\nSaludos,\r\nVia Comunicativa', '2025-12-06 02:02:35', '2025-12-18 19:40:47'),
(2, 'quotation_whatsapp_message', '¡Hola [Nombre]! 👋 \r\n\r\nTe comparto la cotización solicitada el [Fecha] para el servicio:\r\n✅ *[Servicio]*\r\n\r\nPuedes revisar todos los detalles y descargar el PDF oficial en este enlace:\r\n🔗 [Link]\r\n\r\nQuedamos atentos a cualquier duda que tengas para iniciar con el proyecto. 🚀\r\n\r\nSaludos cordiales,\r\n*VIA COMUNICATIVA*\r\nwww.viacomunicativa.com', '2025-12-06 02:02:35', '2026-03-25 14:36:12'),
(3, 'confirmation_email_message', 'Hola [Nombre],\r\n¿Pudiste revisar la cotización enviada el [Fecha]?\r\nEstamos atentos a tu respuesta del servicio y confirmación para su apertura.\r\nSaludos.', '2025-12-06 02:02:35', '2025-12-18 19:40:47'),
(4, 'confirmation_whatsapp_message', 'Hola [Nombre],\r\n¿Pudiste revisar la cotización enviada el [Fecha]?\r\nEstamos atentos a tu respuesta del servicio y confirmación para su apertura.\r\nQuedamos Atentos.', '2025-12-06 02:02:35', '2026-01-27 01:47:24'),
(5, 'service_email_message', 'Hola [Nombre],\r\nTe escribo para coordinar los detalles del servicio de [Servicio].\r\n¿Cuándo tendrías disponibilidad para una reunión?\r\nSaludos.', '2025-12-06 02:02:35', '2025-12-18 19:40:47'),
(6, 'service_whatsapp_message', 'Hola [Nombre], estaremos pendiente de la revisión de la cotización y la pronto respuesta para la apertura, recordarle que atendemos en los 3 turnos, mañana, tarde y noche, Estamos Atentos.', '2025-12-06 02:02:35', '2026-02-24 02:50:04'),
(7, 'access_email_message', 'Hola [Nombre],\r\nPara iniciar con el servicio, necesitamos que nos facilites los accesos correspondientes.\r\nQuedamos a la espera.\r\nSaludos.', '2025-12-06 02:02:35', '2025-12-18 19:40:47'),
(8, 'access_whatsapp_message', 'Hola [Nombre], estaremos pendiente de la revisión de la cotización y la pronto respuesta para la apertura, recordarle que atendemos en los 3 turnos, mañana, tarde y noche, Estamos Atentos.', '2025-12-06 02:02:35', '2026-02-24 02:48:11'),
(9, 'resend_email_message', 'Hola [Nombre],\r\nTe reenvío la cotización solicitada.\r\nCualquier duda quedo atento.\r\nSaludos.', '2025-12-06 02:02:35', '2025-12-18 19:40:47'),
(10, 'resend_whatsapp_message', 'Hola [Nombre], aquí tienes la cotización nuevamente.', '2025-12-06 02:02:35', '2025-12-06 02:02:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'admin@viacomunicativa.com', '2025-12-04 23:00:48', '$2y$12$wZlu8fNMkvY4n8pjR5oTb.I9axsrMjTyPH8H21tTxXaqJswyHgEeS', 'pinIk8zYrC4OlzEXK1E9B7m6MReM8ZBueN9EA2Ujl4wEXRnXyWzoriYNz63K', '2025-12-04 23:00:48', '2025-12-04 23:00:48'),
(2, 'asd', 'asd@cliente.local', NULL, '$2y$12$zEtjs0Y2oW3Z6ukGOpLkvOM/T62LEJqta6Zj8FSxMflvAYyuFE47e', NULL, '2025-12-05 00:39:35', '2025-12-05 00:39:35'),
(3, 'JOSE ANDRES', 'joseandres@cliente.local', NULL, '$2y$12$UGwlpmppzUfhX0KKbQUhnuUUisjsYbLOtHPLJfnnOORBT42ViOdVO', NULL, '2025-12-05 01:31:46', '2025-12-05 01:31:46'),
(4, 'lostcitytravels', 'lostcitytravels@cliente.local', NULL, '$2y$12$CW4B6EjENVBFUyY.mieR9.CQPHCZrXibxdFIZXh7LsXo8ja0SKCFq', NULL, '2025-12-09 01:39:05', '2025-12-09 01:39:05'),
(5, 'viajeslagowinaimarka', 'viajeslagowinaimarka@cliente.local', NULL, '$2y$12$a57VuyXAanyfYwKTbYK6HuLa3KQ1jxbbyiTbHz35hvRusKyEsvWHG', NULL, '2025-12-09 01:41:04', '2025-12-09 01:41:04'),
(6, 'webprovc', 'webprovc@cliente.local', NULL, '$2y$12$S5U3uymCLFNvINwZn6.0luMfg/W78YJRow6pTJ8htc8XH5ecVnoyC', NULL, '2025-12-10 22:32:23', '2025-12-10 22:32:23'),
(7, 'cola', 'cola@cliente.local', NULL, '$2y$12$/Q4qp60WMSsMGL7Hm98Pp.p6Z44VG84I6TlFtbnaiGaEJCN0AxKVq', NULL, '2025-12-10 22:33:20', '2025-12-10 22:33:20'),
(8, 'corp', 'corp@cliente.local', NULL, '$2y$12$UJ4iSk271eXbLLe/gLEd/.D2mU6HkUlU6vak8X1tB0AeqBagGMGZS', NULL, '2025-12-10 22:33:51', '2025-12-10 22:33:51'),
(9, 'asesoriacontablequesadaguevara', 'asesoriacontablequesadaguevara@cliente.local', NULL, '$2y$12$q3sNNr//vIGdibPFr.mTGePk4RHtgJJZTn33Ooc5jZ6B2BM5JamxO', NULL, '2025-12-10 22:35:24', '2025-12-10 22:35:24'),
(10, 'mundodesonrisaspiura', 'mundodesonrisaspiura@cliente.local', NULL, '$2y$12$8Tsa7tS1xu7eMXVKuKbcm.FfQeM23NOeR/QqTWH8tGwJKyQGwwkU.', NULL, '2025-12-10 22:36:05', '2025-12-10 22:36:05'),
(11, 'viacomunicativa', 'viacomunicativa@cliente.local', NULL, '$2y$12$npk2cH1qRcOxIc848B729OhAJNo42dWwbjjWPNxyygzJIbcDbIBg.', NULL, '2025-12-10 22:37:46', '2025-12-10 22:37:46'),
(12, 'cmsanmartindeporres', 'cmsanmartindeporres@cliente.local', NULL, '$2y$12$TqbxliNwDmZgt3VtcO0fYul26bnkFamTblINDGRJSTcS0fEGhxfgO', NULL, '2025-12-10 22:38:41', '2025-12-10 22:38:41'),
(13, 'asesoria-tesis.', 'asesoria-tesis.@cliente.local', NULL, '$2y$12$pJaU9feTDb2sjQs4z7u1YOuQP2ncmXDRur9xwq6TyKzkUHakRrncG', NULL, '2025-12-10 22:39:20', '2025-12-10 22:39:20'),
(14, 'hoteldgloria', 'hoteldgloria@cliente.local', NULL, '$2y$12$oAeDUDpJwMRQM/wqHWpy0.nzQYxbIHU7gUngZqiPv24iQGF8..XI.', NULL, '2025-12-10 22:39:53', '2025-12-10 22:39:53'),
(15, 'corporacioncimic', 'corporacioncimic@cliente.local', NULL, '$2y$12$xgDxKusiqVSNpKMuAJdN5Oh79w05pjmqxT3BDu4yvbowXo5B3ye3S', NULL, '2025-12-10 22:40:47', '2025-12-10 22:40:47'),
(16, 'ingesureirl', 'ingesureirl@cliente.local', NULL, '$2y$12$fxw15brDgGWPeP4BSSasb.A9uTnytsNERZ6stkh3P74BC70tESsiG', NULL, '2025-12-10 22:41:22', '2025-12-10 22:41:22'),
(17, 'alubiashospedaje', 'alubiashospedaje@cliente.local', NULL, '$2y$12$shftik18vLxUvn8nKIDaE.KpZdB7mc8.ezE9Y4keART5SPw5ywf6G', NULL, '2025-12-10 22:41:56', '2025-12-10 22:41:56'),
(18, 'obrascivilesyasfaltosperu', 'obrascivilesyasfaltosperu@cliente.local', NULL, '$2y$12$pXPu0gHxijiSti5MCCTBzuPRc1QkEVrE146vF4t1MOlHUoBV5/kia', NULL, '2025-12-10 22:42:49', '2025-12-10 22:42:49'),
(19, 'ormaingenieria', 'ormaingenieria@cliente.local', NULL, '$2y$12$h.EWTqmefSHWOFqX7X0qvuoHnmiWXmLDh8zLYm6Eqw9KnP.uy.Ewy', NULL, '2025-12-10 22:43:22', '2025-12-10 22:43:22'),
(20, 'peruvianpathsandadventures', 'peruvianpathsandadventures@cliente.local', NULL, '$2y$12$xX3btfMtkuLXOVx0.HuAqefMIS8rDEYOtAvTTHDd4jIv7AVj4Z0he', NULL, '2025-12-10 22:43:50', '2025-12-10 22:43:50'),
(21, 'dashlimcorp', 'dashlimcorp@cliente.local', NULL, '$2y$12$TLZ1l3BIHkiY2ootwUsMG.xivrZVUR8W4HrQf57dpTcBTbqR.uwDm', NULL, '2025-12-10 22:44:27', '2025-12-10 22:44:27'),
(22, 'clinicadentalamazonas', 'clinicadentalamazonas@cliente.local', NULL, '$2y$12$4nwDX45pheQzOCFfHC6G.uJGXygXsCbZ9VakoXb5RA6lvs.pwgTBy', NULL, '2025-12-10 22:45:02', '2025-12-10 22:45:02'),
(23, '321agenciadepublicidad', '321agenciadepublicidad@cliente.local', NULL, '$2y$12$uRg1HMKBKjrYVNmzfGK.Duk0Nzt1sNpwH/f/kYfRtj08qqUlNmhYy', NULL, '2025-12-10 22:45:32', '2025-12-10 22:45:32'),
(24, 'hotelmansiondorada', 'hotelmansiondorada@cliente.local', NULL, '$2y$12$5H9Wvtiuz2zoVPJqj46sSuTtFhICdmhjipCyFS.fe3Rwz6InTrgXG', NULL, '2025-12-10 22:46:10', '2025-12-10 22:46:10'),
(25, 'aliviocorporal', 'aliviocorporal@cliente.local', NULL, '$2y$12$znAdq5q8m6i5tb6osX6KRuBCZBV3GJYU1s70W.IfBAY1YhTmUq.ym', NULL, '2025-12-10 22:46:46', '2025-12-10 22:46:46'),
(26, 'consultorasac', 'consultorasac@cliente.local', NULL, '$2y$12$S8UBvFnjjaZzhD8JkEco5.mZMywgvuUvXj7DgIBFGEkiI1/A2JcdK', NULL, '2025-12-10 22:47:12', '2025-12-10 22:47:12'),
(27, 'lastorreshotelboutique', 'lastorreshotelboutique@cliente.local', NULL, '$2y$12$rSxgxASB6.gCb/LI3GOllOIk5q09JAwnxFgM1X86GkMQdDtB85Iqa', NULL, '2025-12-10 22:47:35', '2025-12-10 22:47:35'),
(28, 'hospedajeeloriente', 'hospedajeeloriente@cliente.local', NULL, '$2y$12$QkhKxLbTI5jF/dSAWKCDiu39t/UY2N2xMigUol2MXHm9CeCCjrr7y', NULL, '2025-12-10 22:48:18', '2025-12-10 22:48:18'),
(29, 'leohotelsanignaciocajamarca', 'leohotelsanignaciocajamarca@cliente.local', NULL, '$2y$12$SP6Xm74VUImgIqHQCc7PbuPJhoAY0Yn.xMjxFGO3ymO2CLTx72uFO', NULL, '2025-12-10 22:48:48', '2025-12-10 22:48:48'),
(30, 'construcciondepiscinascueto', 'construcciondepiscinascueto@cliente.local', NULL, '$2y$12$i.25.1W0aiPi9nJ2LrZNY.bAxo.0k3iBwnXnp3TiMoSutp3gP9EI6', NULL, '2025-12-10 22:50:28', '2025-12-10 22:50:28'),
(31, 'labanperu', 'labanperu@cliente.local', NULL, '$2y$12$CA6x12E0o1Bgh/uBsRBhG.14/ZOHpg48ijRgf73UUfRVtrjuDsA2u', NULL, '2025-12-10 22:52:01', '2025-12-10 22:52:01'),
(32, 'hotelcrisolmarpradera', 'hotelcrisolmarpradera@cliente.local', NULL, '$2y$12$6y3LXRWyR1RT/6Wlwz/hJOO6Bhd32ru4D05SxwZp/J7AlSPwSr8.G', NULL, '2025-12-10 22:53:15', '2025-12-10 22:53:15'),
(33, 'consultoriosdentistperu', 'consultoriosdentistperu@cliente.local', NULL, '$2y$12$C6xj2XvBqiwNYlIGfuaOEeqPGvGudSRrzi9ArWyE.pb69hyY92mIy', NULL, '2025-12-10 22:53:45', '2025-12-10 22:53:45'),
(34, 'gabelingenieros', 'gabelingenieros@cliente.local', NULL, '$2y$12$UgdK0oGbFLf1pF8chtjsVO0LM9WI8CoxNTQ.w.rktzg6UUx5fJkYy', NULL, '2025-12-10 22:54:14', '2025-12-10 22:54:14'),
(35, 'grupoastrasac', 'grupoastrasac@cliente.local', NULL, '$2y$12$k.8A1hraJsbO7kRPuv6lr.Den91AO7oufGeoVdLuJw8m24NyWQMk6', NULL, '2025-12-10 22:54:55', '2025-12-10 22:54:55'),
(36, 'uroskaypachalodge', 'uroskaypachalodge@cliente.local', NULL, '$2y$12$OvJy85HLXzfOeRBq41l4U.MeU6OWw8VtSYsK0MvMp2Mc60oZloUNy', NULL, '2025-12-10 22:55:37', '2025-12-10 22:55:37'),
(37, 'odontocentrotacna', 'odontocentrotacna@cliente.local', NULL, '$2y$12$RqGMfnwO3Z4WiEaIQG92X.JRZae2jfvY6EuR.0LpsOE8y3MEEqdqK', NULL, '2025-12-10 22:56:09', '2025-12-10 22:56:09'),
(38, 'statusindumentaria', 'statusindumentaria@cliente.local', NULL, '$2y$12$iqI9I1SFjz2iH618zE2feeDEpYBCSlw9P8glENHzUZKy28gPMbl3u', NULL, '2025-12-10 22:56:44', '2025-12-10 22:56:44'),
(39, 'roveltinmobiliaria', 'roveltinmobiliaria@cliente.local', NULL, '$2y$12$u6jEWufa/AVRUxkrrgNUeeEQJKKHfHWgcrKskPQBH9wJxqDiVHALq', NULL, '2025-12-10 22:57:11', '2025-12-10 22:57:11'),
(40, 'rapigrafsac', 'rapigrafsac@cliente.local', NULL, '$2y$12$.EGMMgMFMzNNNqYXHpHp2uCYCQZi0S3KsXotM0XNOQqng.E6PJvia', NULL, '2025-12-11 00:11:08', '2025-12-11 00:11:08'),
(41, 'perumegaideas', 'perumegaideas@cliente.local', NULL, '$2y$12$FqgngKgb8UG1PwLHgemhU.aCo8GOGiJGyEiJhR3AXGfgJl7jb46Nq', NULL, '2025-12-11 00:12:39', '2025-12-11 00:12:39'),
(42, 'hospedajesecretos', 'hospedajesecretos@cliente.local', NULL, '$2y$12$zmdtpWhqUqC/8x59uAJsjOl0lW9JJCj3CrtgW6yUzGmsMAYLT.RJG', NULL, '2025-12-11 00:13:18', '2025-12-11 00:13:18'),
(43, 'serviciosgeneraleshhyze', 'serviciosgeneraleshhyze@cliente.local', NULL, '$2y$12$v3S3.AeIwwJhQV83VfFN9edAK52rr7mqkJqxAag1o885QZ2js.vr.', NULL, '2025-12-11 00:14:12', '2025-12-11 00:14:12'),
(44, 'geinsa', 'geinsa@cliente.local', NULL, '$2y$12$vciHmSq8.CbRqSSd5SvfWetbPIkbiWN2.UhMbdAVnx6WXmPr3T6BW', NULL, '2025-12-11 00:16:50', '2025-12-11 00:16:50'),
(45, 'conkret', 'conkret@cliente.local', NULL, '$2y$12$4VAnxKFHhnrEKRhhUZdlBe4/Lj6UxZS4AxKXF3yJUoa0IQsY99D0G', NULL, '2025-12-11 00:19:14', '2025-12-11 00:19:14'),
(46, 'cesitahospedajeluya', 'cesitahospedajeluya@cliente.local', NULL, '$2y$12$10dh1Kw6oQrlSNuCQBSL5OmxkzP2pgAZBONb748FTVMIgbq6c9tpW', NULL, '2025-12-11 00:20:08', '2025-12-11 00:20:08'),
(47, 'centroodontologicoespecializadofatama', 'centroodontologicoespecializadofatama@cliente.local', NULL, '$2y$12$McPAhbDympGKrBVOyX5w9uahfw7hcaDPQn8kM87R0AC1eiQAbq8sK', NULL, '2025-12-11 00:21:21', '2025-12-11 00:21:21'),
(48, 'desertrabbittours', 'desertrabbittours@cliente.local', NULL, '$2y$12$NpBAwvLjG6KlZ9yrE9rdC.rguqww2h9ijZ17fRI50Pm7TIKIKCrv2', NULL, '2025-12-11 00:21:52', '2025-12-11 00:21:52'),
(49, 'asecontperu', 'asecontperu@cliente.local', NULL, '$2y$12$kdwc520lefxog3vH98AbHOKaNkAmSFOnSXB0ArO9KyWffEdu91SOi', NULL, '2025-12-11 00:22:24', '2025-12-11 00:22:24'),
(50, 'bimperumanagemen', 'bimperumanagemen@cliente.local', NULL, '$2y$12$64SjqUTX8XN0gEFaagWHN./.a9EijWiakraHqzo.CxwJ8d53CZlk.', NULL, '2025-12-11 00:22:51', '2025-12-11 00:22:51'),
(51, 'electrobriza', 'electrobriza@cliente.local', NULL, '$2y$12$F59NC7mwuyTrHdKnT6CVz.I6NjxJHqk3rAq0rqBkAIHi5GCJ8nE4G', NULL, '2025-12-11 00:23:18', '2025-12-11 00:23:18'),
(52, 'www.geomacperu.com', 'www.geomacperu.com@cliente.local', NULL, '$2y$12$OjeuIzSMb9Yydd/grdg66eSRB4ZMYFyV4bLjcC0im3ank4JlJpKO6', NULL, '2025-12-11 00:23:42', '2025-12-11 00:23:42'),
(53, 'www.seincont.com', 'www.seincont.com@cliente.local', NULL, '$2y$12$O/fJHV4/aLnng5Y6/pj4P.sW6HoQwlkOu0wNQDbOmH4EzNbYWG6Ly', NULL, '2025-12-11 00:24:06', '2025-12-11 00:24:06'),
(54, 'www.policlinicomariadelosangeles.com', 'www.policlinicomariadelosangeles.com@cliente.local', NULL, '$2y$12$yXPvQOpkZpwHjcjSU9TgKun8S.DNaeyYbXfCV/kClyceVrkB0jNzC', NULL, '2025-12-11 00:24:34', '2025-12-11 00:24:34'),
(55, 'www.ortizgroupconstructora.com', 'www.ortizgroupconstructora.com@cliente.local', NULL, '$2y$12$2Ims7yoSVKK6STilIFRAuu86pxqiTOsf8.390IQ2iJ86s.7DDkv5C', NULL, '2025-12-11 00:24:54', '2025-12-11 00:24:54'),
(56, 'www.guillermodelafe.com', 'www.guillermodelafe.com@cliente.local', NULL, '$2y$12$hIDpc6hOV7lgo4Y4IJppoexJuwDNiM2vAmUnkaPAEYZU4R.mNWJgu', NULL, '2025-12-11 00:25:07', '2025-12-11 00:25:07'),
(57, 'www.dentalentacna.cl', 'www.dentalentacna.cl@cliente.local', NULL, '$2y$12$CTHYF9g42up7ZRQ.2ouoduDDvTImo8OaBbSLIuQ8nkqeNxbYulLgO', NULL, '2025-12-11 00:25:24', '2025-12-11 00:25:24'),
(58, 'www.dentalsteticperu.com', 'www.dentalsteticperu.com@cliente.local', NULL, '$2y$12$u7VEL8HU.G7KQuyCgMIC6e4ji0ZDdP1Q34MX4RcQZYd5MCRDbP6di', NULL, '2025-12-11 00:25:40', '2025-12-11 00:25:40'),
(59, 'www.dentalmirandaperu.com', 'www.dentalmirandaperu.com@cliente.local', NULL, '$2y$12$bC5hb4bYlIhcMahwgUOQm.q85FM.B1o2/Zgt7J2Yxp.lPkXnkmLHW', NULL, '2025-12-11 00:25:56', '2025-12-11 00:25:56'),
(60, 'www.hostalimh.com', 'www.hostalimh.com@cliente.local', NULL, '$2y$12$Vwsyv3kRiRF5mRBN6qhAxenWFnRhKBHAoIKTatiNx5Vln/7SguoTK', NULL, '2025-12-11 00:26:08', '2025-12-11 00:26:08'),
(61, 'www.armanicomidaybebidas.com', 'www.armanicomidaybebidas.com@cliente.local', NULL, '$2y$12$QXl.uSCjbPMmXuub0g.gmOGHYKGaPn8WIlCfuKldoJEYpISzN/I0G', NULL, '2025-12-11 00:26:22', '2025-12-11 00:26:22'),
(62, 'www.pcsingenieria.com', 'www.pcsingenieria.com@cliente.local', NULL, '$2y$12$2hR0IvXSojb4yM2ZlHyYeujdxOrn94teBTDDdQD8wD3wrZWdzF0eO', NULL, '2025-12-11 00:27:04', '2025-12-11 00:27:04'),
(63, 'www.pcevolutech.com', 'www.pcevolutech.com@cliente.local', NULL, '$2y$12$tfQ8K0qgyZoYaqVhlmMiT.WK95ZdH/yrt28sFu4gAwZYmfdYWJFZK', NULL, '2025-12-11 00:30:02', '2025-12-11 00:30:02'),
(64, 'www.aforgettools.com', 'www.aforgettools.com@cliente.local', NULL, '$2y$12$mXRyCw4CFuoBOoxx9m9M0ePzCZ4LNbT1WXQ71dI.rcn79IJR5Jk8m', NULL, '2025-12-11 00:30:19', '2025-12-11 00:30:19'),
(65, 'www.grupoaleha.com', 'www.grupoaleha.com@cliente.local', NULL, '$2y$12$yM3Fc5cQMawfMN8cOIg/0eEqhJ3jAucgCRPtLIqvebma5ZaczNBBi', NULL, '2025-12-11 00:30:56', '2025-12-11 00:30:56'),
(66, 'www.inversionesdissart.com', 'www.inversionesdissart.com@cliente.local', NULL, '$2y$12$ZxucWrFPd8taCPwesCjaa.IgrhfzadjgtilSBKh8ct56Tu08MLKqS', NULL, '2025-12-11 00:31:22', '2025-12-11 00:31:22'),
(67, 'www.inversionestycheas.com', 'www.inversionestycheas.com@cliente.local', NULL, '$2y$12$9vVi0tKxT7uluEpH8hCRBuvFRFFy.y788fagt9chWSPsyWJuYd1/i', NULL, '2025-12-11 00:31:37', '2025-12-11 00:31:37'),
(68, 'www.inversionesynegocioslunabj.com', 'www.inversionesynegocioslunabj.com@cliente.local', NULL, '$2y$12$n2k3yjfHpFEM9r0v.R7/n.DE.SHP4ie0jMXBXoNc9AZbd1c.L7uOq', NULL, '2025-12-11 00:32:00', '2025-12-11 00:32:00'),
(69, 'www.mastertoolsvm.com', 'www.mastertoolsvm.com@cliente.local', NULL, '$2y$12$NJIIsCBv09.ZhXO8yUpQ1.4c5jD/l8AXZLFO1QV3ubseL1tFaeg8e', NULL, '2025-12-11 00:32:15', '2025-12-11 00:32:15'),
(70, 'www.serviciosgeneralesconcifast.com', 'www.serviciosgeneralesconcifast.com@cliente.local', NULL, '$2y$12$WtMsnk1LQHCMrLLExe7U5.6dqXlFoAgCb.dV/2ftC925jUgbdD9Gi', NULL, '2025-12-11 00:32:29', '2025-12-11 00:32:29'),
(71, 'www.solucioneseinversionesmaximun.com', 'www.solucioneseinversionesmaximun.com@cliente.local', NULL, '$2y$12$g2ECzQ4XSYyr7axBK/79nOWrMBju8NYeR9mJHd3pSyBuCHVtURhZm', NULL, '2025-12-11 00:33:04', '2025-12-11 00:33:04'),
(72, 'www.varietylandinversiones.com', 'www.varietylandinversiones.com@cliente.local', NULL, '$2y$12$ZkDMqCdfINS0Wjp9WJimduCiz5de65vyCNl20wChUieXPYgJIKvwy', NULL, '2025-12-11 00:33:20', '2025-12-11 00:33:20'),
(73, 'www.inversionesgeneralesgp.com', 'www.inversionesgeneralesgp.com@cliente.local', NULL, '$2y$12$NUXE8gDILJUDIVJCQkq45ecwM2L9GSe1jCvsMBRvvY91uQRHAMUKO', NULL, '2025-12-11 00:33:44', '2025-12-11 00:33:44'),
(74, 'www.solucioneseinversionesblal.com', 'www.solucioneseinversionesblal.com@cliente.local', NULL, '$2y$12$/WDOYygscm0209v4M27rAevkgRB2E9AFhFl3KSgH4gIuQHJNr1hGC', NULL, '2025-12-11 00:34:05', '2025-12-11 00:34:05'),
(75, 'www.infarlab.com', 'www.infarlab.com@cliente.local', NULL, '$2y$12$iNs9R90myRwNf9wkazPy8enXmVQoY4Pz58hrNQA70hSmY21eFPqOC', NULL, '2025-12-11 00:34:22', '2025-12-11 00:34:22'),
(76, 'www.aevumgrp.com', 'www.aevumgrp.com@cliente.local', NULL, '$2y$12$MaYPMfKq5.u0u2cQYf02ve8LC6effdahwNljUH5h.teyh0ZWdcNAO', NULL, '2025-12-11 00:34:35', '2025-12-11 00:34:35'),
(77, 'www.intelsisac.com', 'www.intelsisac.com@cliente.local', NULL, '$2y$12$Yd5aipcI/q4OM9RHORLTRui50S3W2PSiAi5DMguFvVzNoQtVdaR26', NULL, '2025-12-11 00:35:06', '2025-12-11 00:35:06'),
(78, 'www.geojavar.com', 'www.geojavar.com@cliente.local', NULL, '$2y$12$apZ3E.xJXa/kZAIAnFZW7O3FM/uoU74Hwvc2RvlNigGtuStVIuEoy', NULL, '2025-12-11 00:35:26', '2025-12-11 00:35:26'),
(79, 'www.proindustriamym.com', 'www.proindustriamym.com@cliente.local', NULL, '$2y$12$G.8YMq.pvHtcEaTBdCRff.2b/nrdKHJbrv0hPRNSoc53Nz8sfmdne', NULL, '2025-12-11 00:35:41', '2025-12-11 00:35:41'),
(80, 'www.psicoacepta.com', 'www.psicoacepta.com@cliente.local', NULL, '$2y$12$iM8TtJB.TL9I24fhMQ1UqezNUqmTUQ6z.0qaqHEfZKb2zqoGRcGNu', NULL, '2025-12-11 00:35:54', '2025-12-11 00:35:54'),
(81, 'www.hotelrhousecuscoperu.com', 'www.hotelrhousecuscoperu.com@cliente.local', NULL, '$2y$12$RXT3enTu71vK88/TCsA7Ge16fvG/iMvmbtEsHBtX.whJpj7vmWla6', NULL, '2025-12-11 00:36:05', '2025-12-11 00:36:05'),
(82, 'www.mitegui.com', 'www.mitegui.com@cliente.local', NULL, '$2y$12$RTYP8sP2Sj4sN.3nfto6OuiFMq2JZA987CwqXJGAA5b.zxAVbPhdW', NULL, '2025-12-11 00:36:18', '2025-12-11 00:36:18'),
(83, 'www.cipayala.com', 'www.cipayala.com@cliente.local', NULL, '$2y$12$nR1zRysQZXFmPJFfWSR7Zu6XwXk2vUWm2332JcsMhnsl776WRdUHy', NULL, '2025-12-11 00:36:42', '2025-12-11 00:36:42'),
(84, 'www.prondisperu.com', 'www.prondisperu.com@cliente.local', NULL, '$2y$12$9gTxyjUYMG.z1jYHjfr0h.rXqvuw68lkO5MPyk6CYJDdTA1e9.bb2', NULL, '2025-12-11 00:36:57', '2025-12-11 00:36:57'),
(85, 'www.perunaskatravel.com', 'www.perunaskatravel.com@cliente.local', NULL, '$2y$12$42bjkTxPpg3336K.vMYzB.kyQ4THmv7YPYtvsK3Mb5A.bfqr3GUwO', NULL, '2025-12-11 00:37:18', '2025-12-11 00:37:18'),
(86, 'www.alaskalavanderia.com', 'www.alaskalavanderia.com@cliente.local', NULL, '$2y$12$730KBoheXLL/chRQl067tOCWRhDGsJwmEvrsGVZrhZzOXLIsuIcg.', NULL, '2025-12-11 00:37:34', '2025-12-11 00:37:34'),
(87, 'www.clubdetirocusco.com', 'www.clubdetirocusco.com@cliente.local', NULL, '$2y$12$Gj59Ytg5XJaLqhS0nwAfcOHGIWyiPFYOCS3tnSIvJUfpopRt6gCyO', NULL, '2025-12-11 00:37:47', '2025-12-11 00:37:47'),
(88, 'www.virutourstravel.pe', 'www.virutourstravel.pe@cliente.local', NULL, '$2y$12$pRA0V/mJnQX9bL73MUTGN.Zwllo9hJrmy1HJ4KDflNo/E0KNldwju', NULL, '2025-12-11 00:38:15', '2025-12-11 00:38:15'),
(89, 'www.montelcon.com', 'www.montelcon.com@cliente.local', NULL, '$2y$12$rRspll4VRGVvDRD2mRtTuOT5fB14kIvylptw1VESVpRhYw1jsd/eC', NULL, '2025-12-11 00:38:25', '2025-12-11 00:38:25'),
(90, 'www.daslab.com.pe', 'www.daslab.com.pe@cliente.local', NULL, '$2y$12$3Mvt/kJ7chKbLu7IA.RgpOTTAq0YX9CEyXq4uM0JfSXUQpYEZ5Uwi', NULL, '2025-12-11 00:39:05', '2025-12-11 00:39:05'),
(91, 'www.peruviancaminos.com', 'www.peruviancaminos.com@cliente.local', NULL, '$2y$12$PQy0/drIrkmGPoH9kQNmEOY7xihC./G0PTrczQ5F4tSjLcEDv4UtK', NULL, '2025-12-11 00:39:17', '2025-12-11 00:39:17'),
(92, 'www.qorifoodss.com', 'www.qorifoodss.com@cliente.local', NULL, '$2y$12$dxqr7OxOn/Y7ov0cemetj.b.ZDVBp/1dAwOCeRLHbNZjmE.r3Ogo6', NULL, '2025-12-11 00:39:35', '2025-12-11 00:39:35'),
(93, 'www.tmarc.pe', 'www.tmarc.pe@cliente.local', NULL, '$2y$12$SFNZ6ECRN7mU3YtB5XNNx.vvsZerNKvgsMC9UY652OX2.EkE1zsVi', NULL, '2025-12-11 00:39:47', '2025-12-11 00:39:47'),
(94, 'www.toursenperu.com', 'www.toursenperu.com@cliente.local', NULL, '$2y$12$9997by2xuK/anCDAl8cT3OOAexutLCBeTSDQloeEinzitUkJDHe8i', NULL, '2025-12-11 00:40:03', '2025-12-11 00:40:03'),
(95, 'www.waykichaexplorecuscoperu.com', 'www.waykichaexplorecuscoperu.com@cliente.local', NULL, '$2y$12$ZYelG20/WF99.VZYVETpWezwDk/T5AW1CTAYyKZIEcji6cTkN6FFO', NULL, '2025-12-11 00:40:20', '2025-12-11 00:40:20'),
(96, 'www.ampconfecciones.com', 'www.ampconfecciones.com@cliente.local', NULL, '$2y$12$.IqLCCN3qGhfqJV540YWceLA0EJr7cS51MWcGGs529BFOVBq6JG2.', NULL, '2025-12-11 00:40:41', '2025-12-11 00:40:41'),
(97, 'www.belentravelagencyperu.com', 'www.belentravelagencyperu.com@cliente.local', NULL, '$2y$12$XdRv0KyZc/vRaLfBqGurPuX1GUo7x4a82XhKn8uJqQdGvMN5TKGgu', NULL, '2025-12-11 00:40:55', '2025-12-11 00:40:55'),
(98, 'www.consultoriapsicologicalondres.com', 'www.consultoriapsicologicalondres.com@cliente.local', NULL, '$2y$12$29wSpn1SWZeHnjq2lFEq4ufWFhMLsWFnpxnbAV7HEpKS8.T8vrVye', NULL, '2025-12-11 00:41:14', '2025-12-11 00:41:14'),
(99, 'www.nicmaperu.com', 'www.nicmaperu.com@cliente.local', NULL, '$2y$12$eVlr6AxnYEQDnbNOVwWgte1rR4hRPBqc6C68.2.x6ky7YKQYY8I..', NULL, '2025-12-11 00:41:39', '2025-12-11 00:41:39'),
(100, 'www.immsacperu.com', 'www.immsacperu.com@cliente.local', NULL, '$2y$12$L4tm51r8Y42vqY1TeAFoluRldwmR6R..lbShtgquSKASs8vbdO6Zi', NULL, '2025-12-11 00:41:55', '2025-12-11 00:41:55'),
(101, 'www.grupovienesyserviciosjj.com', 'www.grupovienesyserviciosjj.com@cliente.local', NULL, '$2y$12$BPirIzVOaRpyGFjWP.93Xuth2Vii6pIC.NxQpp2EV2eSO1QLqyeJS', NULL, '2025-12-11 00:42:12', '2025-12-11 00:42:12'),
(102, 'www.estructurascorrea.com', 'www.estructurascorrea.com@cliente.local', NULL, '$2y$12$k8eg0sK6gmuX3MUo0oINi.OSyo/3yQNQ/eHgMiZAcv10JoKq62IQC', NULL, '2025-12-11 00:43:58', '2025-12-11 00:43:58'),
(103, 'www.lsimportperu.com', 'www.lsimportperu.com@cliente.local', NULL, '$2y$12$l2KhhLuIEPGv3SvPnrHcyOLTiUIGjN8jpVkvqFJB2wE2Gee2OqLea', NULL, '2025-12-11 00:44:13', '2025-12-11 00:44:13'),
(104, 'www.japacheingenieros.com', 'www.japacheingenieros.com@cliente.local', NULL, '$2y$12$keT1oy6AiDbUcYBTJ1meMedH9hVhhvotHJXWxAbSerRRM/q5kPzKW', NULL, '2025-12-11 00:44:27', '2025-12-11 00:44:27'),
(105, 'www.corporacionariesglass.com', 'www.corporacionariesglass.com@cliente.local', NULL, '$2y$12$wmypWhkQBHI7OJG/QAbFf.SYooxfn5bG3L5c37Q8jEDolvt7rO/au', NULL, '2025-12-11 00:44:48', '2025-12-11 00:44:48'),
(106, 'www.h2ozani.com', 'www.h2ozani.com@cliente.local', NULL, '$2y$12$ZUgmzHsGrU6sYS8Uig4Hq.WmVIW.Vq6SjahIuSN58.Z3aEryf3ZCC', NULL, '2025-12-11 00:45:19', '2025-12-11 00:45:19'),
(107, 'www.centrodealtosestudiosdepsicologiaperu.com', 'www.centrodealtosestudiosdepsicologiaperu.com@cliente.local', NULL, '$2y$12$1iR1Q8I841xNwwDf1FTMYu.mlDUazdW.AH8yY9pUenxqofTKfxD1y', NULL, '2025-12-11 00:45:36', '2025-12-11 00:45:36'),
(108, 'www.gsaimport.com', 'www.gsaimport.com@cliente.local', NULL, '$2y$12$XJtseB9G9bVunuQby8f/F.wgVvlFxwCJcB/rUdQK7G2A2AfSghix6', NULL, '2025-12-11 00:45:55', '2025-12-11 00:45:55'),
(109, 'www.kydcorporacion.com', 'www.kydcorporacion.com@cliente.local', NULL, '$2y$12$dYf1rd03D5Uycy/UN62fou7Fwsb2fn0SVffY5Xk8GnvP2phOfnPpO', NULL, '2025-12-11 00:46:46', '2025-12-11 00:46:46'),
(110, 'www.jyssolucionestotales.com', 'www.jyssolucionestotales.com@cliente.local', NULL, '$2y$12$TZe8cgwGW7dgPYFM/F5u/OkD2a.U6bqXUxzJVV6DVU1ms8wtsf/JC', NULL, '2025-12-11 00:47:11', '2025-12-11 00:47:11'),
(111, 'www.elsorteodelasestrellas.com', 'www.elsorteodelasestrellas.com@cliente.local', NULL, '$2y$12$kmmgaqvmGqmDIFCxd/q2cuaZr7JsYqgmlO/AVfIhgBbjNarpBc6DS', NULL, '2025-12-11 00:47:26', '2025-12-11 00:47:26'),
(112, 'grouparesingenieros.com', 'grouparesingenieros.com@cliente.local', NULL, '$2y$12$i6NdavpuFnAv9rkXWAkzqO9jBrtKOWvPRBvSOuWB3RL6OUBdlB1.u', NULL, '2025-12-11 00:47:44', '2025-12-11 00:47:44'),
(113, 'bolsiplast', 'bolsiplast@cliente.local', NULL, '$2y$12$s40qz0Z3pSyY.mZpNUfARe7dBPwFFSgBTmhXSQ702IKPDXLWKHbDq', NULL, '2025-12-11 00:48:01', '2025-12-11 00:48:01'),
(114, 'consorciosipan', 'consorciosipan@cliente.local', NULL, '$2y$12$ye5uTbOmlUI8R8.7L7oQC.pgPBXrB2XJ3DTObC69ZpjSOk8a3KeaC', NULL, '2025-12-11 00:48:27', '2025-12-11 00:48:27'),
(115, 'ganaconlasestrellas', 'ganaconlasestrellas@cliente.local', NULL, '$2y$12$2c11TvlYbCC8e1rdXVyeR.d0UvFZDzS1ek3sHwZ6Tyhyic/0QNUkm', NULL, '2025-12-11 00:48:47', '2025-12-11 00:48:47'),
(116, 'zapatosygarabatos', 'zapatosygarabatos@cliente.local', NULL, '$2y$12$nv8uSMCtFSREjUSgQvh7nuv1K8Q2Z9x9FCK1nU9LGqddfqBsHAPXS', NULL, '2025-12-11 00:49:05', '2025-12-11 00:49:05'),
(117, 'insideceramico', 'insideceramico@cliente.local', NULL, '$2y$12$Jf735SjuZs4bug.5iUz9ieKF/1x6l4GqUgZhpR.abH8wykvxlQWPW', NULL, '2025-12-11 00:49:28', '2025-12-11 00:49:28'),
(118, 'textilesjhonandre', 'textilesjhonandre@cliente.local', NULL, '$2y$12$3sD4x28MNmgKj4KL6fL6webtB090DActYvgvAkYyKSrAk8YNa255m', NULL, '2025-12-11 00:49:45', '2025-12-11 00:49:45'),
(119, 'multipropositolosande', 'multipropositolosande@cliente.local', NULL, '$2y$12$4q0hdWErC84Re3HAeYoWfuP3AWWsAuwj8BC7b6GdXKDxxp1odU/lS', NULL, '2025-12-11 00:50:12', '2025-12-11 00:50:12'),
(120, 'ollantaytamboexplore', 'ollantaytamboexplore@cliente.local', NULL, '$2y$12$7hFnW1DaOARrDPPlQwMQyO3DzIQVIbr.4Z15vyW90hpAv64cRtnl2', NULL, '2025-12-11 00:50:31', '2025-12-11 00:50:31'),
(121, 'seinconteduca', 'seinconteduca@cliente.local', NULL, '$2y$12$DJXa/.4cO1lhR/HIcGFV8uBsjQKe7B7kU.8WZkCbSZ5MrTogm27Zq', NULL, '2025-12-11 00:50:50', '2025-12-11 00:50:50'),
(122, 'tecnoagromheridaperu', 'tecnoagromheridaperu@cliente.local', NULL, '$2y$12$VPBou/qMRmFIjb3P5A7FDuwbqndTIp7UBxjT/f8c8AERzz9Zr1Vuu', NULL, '2025-12-11 00:52:21', '2025-12-11 00:52:21'),
(123, 'tmarc', 'tmarc@cliente.local', NULL, '$2y$12$5mRl7j3gd2DVh5liYcc..eE7nTK3IKtfkHyElHiKQaKmSxw/9/YEq', NULL, '2025-12-11 00:53:19', '2025-12-11 00:53:19'),
(124, 'agrosurmaquinariaagricola', 'agrosurmaquinariaagricola@cliente.local', NULL, '$2y$12$4688DLUg3BwLIuoVBToLPOYlWYuxDCQ/a27GYWkt2mn9JzTPMEn0O', NULL, '2025-12-11 00:53:42', '2025-12-11 00:53:42'),
(125, 'copaingeniero', 'copaingeniero@cliente.local', NULL, '$2y$12$f7OWUsBiM5KN5iwXCzwGBelT6JkqTXmvJy3q7zK2V9Jn/mzKrnaFO', NULL, '2025-12-11 00:54:03', '2025-12-11 00:54:03'),
(126, 'graficorperu', 'graficorperu@cliente.local', NULL, '$2y$12$5fpH1tiGtuDFmAiFoarRYuWN2mGfW.BQQYEt/qhAp8B1UPYW454HK', NULL, '2025-12-11 00:54:17', '2025-12-11 00:54:17'),
(127, 'homeinnovats', 'homeinnovats@cliente.local', NULL, '$2y$12$tbdvEVRNiTG98jiUORCzluvsDmEmurAf6bk5B104eHVObo2wT.2lu', NULL, '2025-12-11 00:56:12', '2025-12-11 00:56:12'),
(128, 'indellsac.com', 'indellsac.com@cliente.local', NULL, '$2y$12$45rURcJ4MTLH4ZxuBCujLOs/mqYIKv6DLzY04XTQO/iUKeBp0Fgou', NULL, '2025-12-11 00:56:24', '2025-12-11 00:56:24'),
(129, '/maquidsa', '/maquidsa@cliente.local', NULL, '$2y$12$vSJqUkCFO34Sk8n657iFfO6QUU2KeQzHrVhmJty3mNE/Cmf6bLtDG', NULL, '2025-12-11 00:56:54', '2025-12-11 00:56:54'),
(130, 'smartcut', 'smartcut@cliente.local', NULL, '$2y$12$QeKLi8WXHiWmQIachyEehO0fPW/ooWUeTL1K1sfDmxq8vLkazLjB6', NULL, '2025-12-11 00:57:18', '2025-12-11 00:57:18'),
(131, 'taxiaeropuertodejauja.', 'taxiaeropuertodejauja.@cliente.local', NULL, '$2y$12$w/j2kj5xrC.uSd7jISrkHeE1S9/Gzy6Fhu604hYHyD7..UeOLNQdy', NULL, '2025-12-11 00:57:35', '2025-12-11 00:57:35'),
(132, 'yepari.com', 'yepari.com@cliente.local', NULL, '$2y$12$mENHPFtoflqVrzDuWNLNfeU2tXK9Rzb5oRSsgmDRvun4Wap6hSggm', NULL, '2025-12-11 00:57:46', '2025-12-11 00:57:46'),
(133, 'jemari.com', 'jemari.com@cliente.local', NULL, '$2y$12$cch6EvpUz8s9InT6hMUIgenrqnnyLLlS.flnTxAjGUEe71pvOGjgO', NULL, '2025-12-11 00:57:57', '2025-12-11 00:57:57'),
(134, 'indell.com.pe', 'indell.com.pe@cliente.local', NULL, '$2y$12$UK0xn0YT7B8QG7Tr679GbuXgwUP3VWgl2RSqizo3Gq0hDge2aSUay', NULL, '2025-12-11 00:58:41', '2025-12-11 00:58:41'),
(135, 'redcoreperu', 'redcoreperu@cliente.local', NULL, '$2y$12$Fm/qjV3Xlmc5t9PxnhLB.eQmZfARC175FesB1uY0SXWQVB0bkThVW', NULL, '2025-12-11 00:59:01', '2025-12-11 00:59:01'),
(136, 'Cliente Desconocido', 'clientedesconocido@cliente.local', NULL, '$2y$12$J9kZtWTb1OogRSZEgHp05.yxrId1N2.Vzx9uHcn/Yqq3XbGAnI4Mm', NULL, '2025-12-12 03:14:00', '2025-12-12 03:14:00'),
(137, 'Cliente ', 'cliente@cliente.local', NULL, '$2y$12$LN0Pj5Z23VrMoOUKDy7JteI1KFbpOthny8yRGKQV8gFS4ruvvDRJa', NULL, '2025-12-12 03:19:35', '2025-12-12 03:19:35'),
(138, 'Reynaldo Lau', 'reynaldolau@cliente.local', NULL, '$2y$12$04X2N/iv.jxBmRLbSfV/Cu2c2JafDbdnedmVLFUXmUB6Bx2lJuJ0e', NULL, '2025-12-12 03:19:35', '2025-12-12 03:19:35'),
(139, 'Gerardo Lopez Cotrina', 'gerardolopezcotrina@cliente.local', NULL, '$2y$12$nGPJobEJ74JmP2XpdOgLhe6FSfUAar.bxxA09ymeqb7U2zfM60TAC', NULL, '2025-12-12 03:19:36', '2025-12-12 03:19:36'),
(140, 'Carlos Augusto Merma Fuentes', 'carlosaugustomermafuentes@cliente.local', NULL, '$2y$12$HIomgx8u2QoViB0Mln.xYujhHEXmNQbMOH4z0BUCozuvQeYdKz7LS', NULL, '2025-12-12 03:19:37', '2025-12-12 03:19:37'),
(141, 'Gilberto Ruben Reyes Moros', 'gilbertorubenreyesmoros@cliente.local', NULL, '$2y$12$kmPVHglcjhuX6q3qWjWvAezOJoMsnrrqySvkzNPSGV8PfTVGxoa7q', NULL, '2025-12-12 03:19:38', '2025-12-12 03:19:38'),
(142, 'Ludwin ', 'ludwin@cliente.local', NULL, '$2y$12$R16KBk.z./5t1pyWvWueQ.LjBzN1.NwcqxUgMNQS2UboLv0fL5H5S', NULL, '2025-12-12 03:19:38', '2025-12-12 03:19:38'),
(143, 'Carlos Espinoza ', 'carlosespinoza@cliente.local', NULL, '$2y$12$T20MQtghdi8KUfi3pQIJ6uu/DdTy4ALiDcTJUC9jASRX8x8wP.9he', NULL, '2025-12-12 03:19:38', '2025-12-12 03:19:38'),
(144, 'Abel Arnaldo Ñañez Gallegos', 'abelarnaldoÑañezgallegos@cliente.local', NULL, '$2y$12$Ocq1UCYj8IfsBfLe/aOfS.RyRppFJkn4ndfK3ZkXRjpVYsDVp9VXu', NULL, '2025-12-12 03:19:39', '2025-12-12 03:19:39'),
(145, 'Esau Izquierdo Oblitas', 'esauizquierdooblitas@cliente.local', NULL, '$2y$12$86YfUYz2.D7wTXzz68iCHe3nDB7uci18zeuijrFKa45ly7VKKY2tm', NULL, '2025-12-12 03:19:39', '2025-12-12 03:19:39'),
(146, 'Dr. Oscar', 'dr.oscar@cliente.local', NULL, '$2y$12$KkCI5WJ24aknflTd0/B4VOnzkrYd7b1jOuhV5HhxVICMIzozvZVoq', NULL, '2025-12-12 03:19:40', '2025-12-12 03:19:40'),
(147, 'Lucía Campoverde', 'lucíacampoverde@cliente.local', NULL, '$2y$12$nAYBk2ngFzpx5o2XhNFxZ./WGSNjM.HlWmp9Tio6CS8bjVU2HV0vG', NULL, '2025-12-12 03:19:40', '2025-12-12 03:19:40'),
(148, 'Elsa Paco Mamani', 'elsapacomamani@cliente.local', NULL, '$2y$12$J3LkoVHI2zSXqGQFZE8a..oh/Cu.88szeZWfzUWTTaOEC.rJqBZy2', NULL, '2025-12-12 03:19:41', '2025-12-12 03:19:41'),
(149, 'Julio', 'julio@cliente.local', NULL, '$2y$12$FdMcx5shsNIY807M1EMcc.nToT4/vxcPKnY89AoK2/lQRw6YNxl4i', NULL, '2025-12-12 03:19:41', '2025-12-12 03:19:41'),
(150, 'Paiton Gomez', 'paitongomez@cliente.local', NULL, '$2y$12$2Pzc1fE5KVcpBu.8xvUX9uv5lNH88k.ZTXAMvPF/yfylYMvVh4mT6', NULL, '2025-12-12 03:19:41', '2025-12-12 03:19:41'),
(151, 'Hilda Noemi Marin Carlos Alvarado Marin', 'hildanoemimarincarlosalvaradomarin@cliente.local', NULL, '$2y$12$LRTTrhBAByyoTfKwjEUZBOtZwiI2yfznRlfObhXYpmDwKIGmiYG/K', NULL, '2025-12-12 03:19:42', '2025-12-12 03:19:42'),
(152, 'Julio Cesar Adrianzen Velasquez', 'juliocesaradrianzenvelasquez@cliente.local', NULL, '$2y$12$q2SrjH140KhvMsjKVIrZd.RR1BpLXGAkrZ1eKHnc5TPya430FbtiG', NULL, '2025-12-12 03:19:42', '2025-12-12 03:19:42'),
(153, 'Jhonatan Suarez ', 'jhonatansuarez@cliente.local', NULL, '$2y$12$Y4JyREYYROJQ5p9Fkb9QH.ChwcRvW1RQoLTibhWWmi9H/uaf3FADy', NULL, '2025-12-12 03:19:42', '2025-12-12 03:19:42'),
(154, 'Humberto Cueto Bendezu', 'humbertocuetobendezu@cliente.local', NULL, '$2y$12$mxpgQkpGJB3gDlM/O88cYuuSmPo2jjaH70U6REEnUsowqiu6/K.CW', NULL, '2025-12-12 03:19:43', '2025-12-12 03:19:43'),
(155, 'Roger Velazques', 'rogervelazques@cliente.local', NULL, '$2y$12$VC0dIxUKHoIFJFxM6j32v.m0WyDmxUi1fci9SY6h6jhwomA4ql/P.', NULL, '2025-12-12 03:19:43', '2025-12-12 03:19:43'),
(156, 'Cornelio Laban', 'corneliolaban@cliente.local', NULL, '$2y$12$LD9qtq4SGEvfoFBEGNPiouLCy22YyGxNYo822ebXzndJw6XVhe33C', NULL, '2025-12-12 03:19:43', '2025-12-12 03:19:43'),
(157, 'Ingrid Torres', 'ingridtorres@cliente.local', NULL, '$2y$12$cAzXyxwFQ7xr4pBlU9053./CH6qajZdeRWHiCvtgoP2WnDwX62//q', NULL, '2025-12-12 03:19:44', '2025-12-12 03:19:44'),
(158, 'Jesus Ayma', 'jesusayma@cliente.local', NULL, '$2y$12$2TCvXnKoEu7v7AwbW07w1uK4mTBfMdhXk4ASfCFz9Hob/r6ptHnyO', NULL, '2025-12-12 03:19:44', '2025-12-12 03:19:44'),
(159, 'Noemi', 'noemi@cliente.local', NULL, '$2y$12$EofiILg4tyRg7QN.7D19aOE6n5HK2DqtUJYyHV/vdKt15UgiFqhIq', NULL, '2025-12-12 03:19:44', '2025-12-12 03:19:44'),
(160, 'Marlene', 'marlene@cliente.local', NULL, '$2y$12$rdOxm1RQsXLA09IL83B0w.FuzUql/wWvwAx533uhBfd6drbr3TLAi', NULL, '2025-12-12 03:19:45', '2025-12-12 03:19:45'),
(161, 'Javier ', 'javier@cliente.local', NULL, '$2y$12$WQeaJ9H/o6ZXQGUmhwPXVO22H9f1T93KvypRBg/AM2bLFTkY9aRom', NULL, '2025-12-12 03:19:45', '2025-12-12 03:19:45'),
(162, 'Edwin Peche', 'edwinpeche@cliente.local', NULL, '$2y$12$sgson6dxkkdXGsPeytgAeO1yL4RsbMDk9GTWzN/4r/Pys.qgUKNSW', NULL, '2025-12-12 03:19:46', '2025-12-12 03:19:46'),
(163, 'Alybe Huaman', 'alybehuaman@cliente.local', NULL, '$2y$12$qtl2xkRr3IHVm0xMnHOAEOHBImySpg54iiqfWaYHj76AnzGbtdhrq', NULL, '2025-12-12 03:19:46', '2025-12-12 03:19:46'),
(164, 'Humberto Huaman', 'humbertohuaman@cliente.local', NULL, '$2y$12$7aZW6HXuR1q2ApRTlfIegue.p79YwT4OpEmIftxoAS1kWYRkV8gCC', NULL, '2025-12-12 03:19:46', '2025-12-12 03:19:46'),
(165, 'Sixto Zapata', 'sixtozapata@cliente.local', NULL, '$2y$12$B5vpE9gHppYP/KgaemtyfOBXlcyEQiFXc8CANazZndgRvJkJTOreG', NULL, '2025-12-12 03:19:47', '2025-12-12 03:19:47'),
(166, 'Joel Carbajal', 'joelcarbajal@cliente.local', NULL, '$2y$12$QN1Nto4osJy/verlLY6rG.pzrTEWG5X6JuInbXT4leIW3KDFzQs1y', NULL, '2025-12-12 03:19:47', '2025-12-12 03:19:47'),
(167, 'Jose Antonio Fatama Cordova', 'joseantoniofatamacordova@cliente.local', NULL, '$2y$12$36crwxIhb/FCmPYQ4ZwO7.SENiVNBYEMbmHPGiSUBQe6x1YzN9y0i', NULL, '2025-12-12 03:19:48', '2025-12-12 03:19:48'),
(168, 'Cesar Hernandez', 'cesarhernandez@cliente.local', NULL, '$2y$12$lpty1rNsHjdB9YfKYXKWQunlcLXt7UDBexRSlc2s352LBvSl1xw7S', NULL, '2025-12-12 03:19:48', '2025-12-12 03:19:48'),
(169, 'Nelson Rodriguez', 'nelsonrodriguez@cliente.local', NULL, '$2y$12$yV45XMeafeFx78h.3GU5x.FTNYI1gEssEcOMar4dAxJemWGMnmd8i', NULL, '2025-12-12 03:19:48', '2025-12-12 03:19:48'),
(170, 'Omar Gamboa', 'omargamboa@cliente.local', NULL, '$2y$12$GDH1q6RlqA638gfut0Iauu24ln3Fyi45KocsCxmU6CFA/P/tP.LYu', NULL, '2025-12-12 03:19:48', '2025-12-12 03:19:48'),
(171, 'Hernan Echevarria', 'hernanechevarria@cliente.local', NULL, '$2y$12$joFgjOjVelC2UDdJF45mP.WkTMPh9SmaTU./8LcPGE7NtYvB18vBO', NULL, '2025-12-12 03:19:49', '2025-12-12 03:19:49'),
(172, 'Fernando de la Cruz', 'fernandodelacruz@cliente.local', NULL, '$2y$12$pG7wmaLdtNl0M999ahjuXOkBh9IRK...J0EvXCnEIO0NTekkMq1e2', NULL, '2025-12-12 03:19:49', '2025-12-12 03:19:49'),
(173, 'Renzo', 'renzo@cliente.local', NULL, '$2y$12$gxeHFzu1CWAiaBJzypYsWuUz/1JeBABORo0IkIRibkRlc3hTKh8v2', NULL, '2025-12-12 03:19:49', '2025-12-12 03:19:49'),
(174, 'Marco Ortiz', 'marcoortiz@cliente.local', NULL, '$2y$12$3dhJ9Aa3jCImww.BkfnO7.pUmqeq/6c.p9qh0RsOby/HjHk2ZGssW', NULL, '2025-12-12 03:19:50', '2025-12-12 03:19:50'),
(175, 'Guillermo', 'guillermo@cliente.local', NULL, '$2y$12$CbWrjREwBmO4oZ9UsgJFlOJuqwoDh5KXJh9T.2z8X0lF5DrxuX5ee', NULL, '2025-12-12 03:19:50', '2025-12-12 03:19:50'),
(176, 'Dr. Ivan Caballero', 'dr.ivancaballero@cliente.local', NULL, '$2y$12$YmU/laJkLHnxZphm7/44jOB7sCl1EGhHivwxnRt5VpyuI3xTNOdQq', NULL, '2025-12-12 03:19:51', '2025-12-12 03:19:51'),
(177, 'Ivan Mendizabal', 'ivanmendizabal@cliente.local', NULL, '$2y$12$ricp8n3/mGVANGHSuLSLCe4y/.3JXS1je.JylK42iVpom9.DjqzXK', NULL, '2025-12-12 03:19:51', '2025-12-12 03:19:51'),
(178, 'Armando Cruz', 'armandocruz@cliente.local', NULL, '$2y$12$r3eelxiBUWaj.xWMDo4pxe9t4Sl.bsBI5cmDjEjibnl3/JHBHlBd.', NULL, '2025-12-12 03:19:51', '2025-12-12 03:19:51'),
(179, 'Cristhian', 'cristhian@cliente.local', NULL, '$2y$12$j8ueuY8HmcdGz1nTngpYiu8e0VBF/Sa9MB2BeIHXaWKuksUSRx.G.', NULL, '2025-12-12 03:19:52', '2025-12-12 03:19:52'),
(180, 'Cristian Ivan Angulo ', 'cristianivanangulo@cliente.local', NULL, '$2y$12$4GsdlETcfBsb3tcGBckTRegKbHeCL5q6/.kGvvTSAVG2qmstN1TxS', NULL, '2025-12-12 03:19:53', '2025-12-12 03:19:53'),
(181, 'Jim Maycol Muñoz', 'jimmaycolmuñoz@cliente.local', NULL, '$2y$12$k.f2fDq5heSM46ZGf5Y9K.an3OkVcXtTQJji97WjU1aAswzu237gW', NULL, '2025-12-12 03:19:55', '2025-12-12 03:19:55'),
(182, 'Jose Carlos', 'josecarlos@cliente.local', NULL, '$2y$12$PiWFmM0elYwlu2O0PbLr1OgzZqDTLqQvrdYUe8IbDMgdPYL2Tvjhu', NULL, '2025-12-12 03:19:56', '2025-12-12 03:19:56'),
(183, 'Victor Flores Perez', 'victorfloresperez@cliente.local', NULL, '$2y$12$ZHyhHujCktlWZLMX.lCMjO0.bBM3n02KcNiLJOy.h6ZtnjwER4O2a', NULL, '2025-12-12 03:19:56', '2025-12-12 03:19:56'),
(184, 'Gr. Jaime\nPedro Pablo Valencia', 'gr.jaime\npedropablovalencia@cliente.local', NULL, '$2y$12$CWQfi7pTbjzIa83aGd7ZouEmsje//BROwrC8ZvhQBKileCT4KUKPq', NULL, '2025-12-12 03:19:56', '2025-12-12 03:19:56'),
(185, 'Antonio Tovalino', 'antoniotovalino@cliente.local', NULL, '$2y$12$TKUDS7lLdA08mEe1iJMak.6V9Fl6tUXBwuaATWbSOF7fDn0FGH9tW', NULL, '2025-12-12 03:20:02', '2025-12-12 03:20:02'),
(186, 'Lorenzo', 'lorenzo@cliente.local', NULL, '$2y$12$GRXdW2zo85OgKn6KeMozDOiWX7CDl1Z2BTmBW./smLeyW8biYQJtu', NULL, '2025-12-12 03:20:02', '2025-12-12 03:20:02'),
(187, 'Luis Rangel', 'luisrangel@cliente.local', NULL, '$2y$12$AROXoRZCI4ESLyPv98eJ5eYylNC8GF8.I...E0DC2ufcbzMsPBc3C', NULL, '2025-12-12 03:20:03', '2025-12-12 03:20:03'),
(188, 'Flavio Velázquez Reyes', 'flaviovelázquezreyes@cliente.local', NULL, '$2y$12$xH18u7iMYYR66EyUgcqeEuwZHNL2ecNd5aL9XTAzK8DT0gzLlkGSq', NULL, '2025-12-12 03:20:04', '2025-12-12 03:20:04'),
(189, 'Dimas Achahui', 'dimasachahui@cliente.local', NULL, '$2y$12$VYkubomtLUxZx9gc9z6.ou/i.CzCm68dR1/Klq9hDVPsPtFJuc/FS', NULL, '2025-12-12 03:20:04', '2025-12-12 03:20:04'),
(190, 'kenyo', 'kenyo@cliente.local', NULL, '$2y$12$/u0THCEy5THYTHqRqJoZ3eCBrpiUVlDFK9zQ3ior8spbHxlIi.cTa', NULL, '2025-12-12 03:20:05', '2025-12-12 03:20:05'),
(191, 'Joshua Nuñez', 'joshuanuñez@cliente.local', NULL, '$2y$12$5QcBbqUis6Rw910HMb0i2uz9bDS3AlEUm0GenwmsBhbNwDEmeIiv.', NULL, '2025-12-12 03:20:05', '2025-12-12 03:20:05'),
(192, 'Usuario ', 'usuario@cliente.local', NULL, '$2y$12$DBMZkMHbUSc1UsbKjM2ehO0Yt3EhxDZwsPGKueiVb66K6aZJzdruC', NULL, '2025-12-12 03:20:13', '2025-12-12 03:20:13'),
(193, 'citohuancas@gmail.com', 'citohuancas@gmail.com@cliente.local', NULL, '$2y$12$.tJXOXDjXMrS8E7LIBmX2.ISeZOhSTrZIHRrwuvYDa3DmuMwBWBlW', NULL, '2026-01-22 05:02:36', '2026-01-22 05:02:36');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `custom_messages`
--
ALTER TABLE `custom_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `custom_messages_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `domains`
--
ALTER TABLE `domains`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domains_domain_name_unique` (`domain_name`),
  ADD KEY `domains_user_id_foreign` (`user_id`),
  ADD KEY `domains_status_index` (`status`),
  ADD KEY `domains_expiration_date_index` (`expiration_date`),
  ADD KEY `domains_client_name_index` (`client_name`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `flyer_templates`
--
ALTER TABLE `flyer_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `flyer_templates_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_user_id_status_index` (`user_id`,`status`),
  ADD KEY `messages_type_status_index` (`type`,`status`),
  ADD KEY `messages_scheduled_at_index` (`scheduled_at`),
  ADD KEY `messages_user_id_is_hidden_created_at_index` (`user_id`,`is_hidden`,`created_at`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notes_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `predefined_messages`
--
ALTER TABLE `predefined_messages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `predefined_messages_number_unique` (`number`),
  ADD KEY `predefined_messages_type_is_active_index` (`type`,`is_active`),
  ADD KEY `predefined_messages_usage_index` (`usage`);

--
-- Indices de la tabla `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quotations_slug_unique` (`slug`),
  ADD KEY `quotations_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `quotation_attachments`
--
ALTER TABLE `quotation_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_attachments_quotation_id_foreign` (`quotation_id`);

--
-- Indices de la tabla `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_items_quotation_id_foreign` (`quotation_id`);

--
-- Indices de la tabla `service_images`
--
ALTER TABLE `service_images`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `service_mappings`
--
ALTER TABLE `service_mappings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_mappings_service_image_id_foreign` (`service_image_id`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `custom_messages`
--
ALTER TABLE `custom_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `domains`
--
ALTER TABLE `domains`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=351;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `flyer_templates`
--
ALTER TABLE `flyer_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `notes`
--
ALTER TABLE `notes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `predefined_messages`
--
ALTER TABLE `predefined_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=543;

--
-- AUTO_INCREMENT de la tabla `quotation_attachments`
--
ALTER TABLE `quotation_attachments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=732;

--
-- AUTO_INCREMENT de la tabla `service_images`
--
ALTER TABLE `service_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de la tabla `service_mappings`
--
ALTER TABLE `service_mappings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT de la tabla `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=194;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `custom_messages`
--
ALTER TABLE `custom_messages`
  ADD CONSTRAINT `custom_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `domains`
--
ALTER TABLE `domains`
  ADD CONSTRAINT `domains_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `flyer_templates`
--
ALTER TABLE `flyer_templates`
  ADD CONSTRAINT `flyer_templates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notes`
--
ALTER TABLE `notes`
  ADD CONSTRAINT `notes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `quotation_attachments`
--
ALTER TABLE `quotation_attachments`
  ADD CONSTRAINT `quotation_attachments_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `service_mappings`
--
ALTER TABLE `service_mappings`
  ADD CONSTRAINT `service_mappings_service_image_id_foreign` FOREIGN KEY (`service_image_id`) REFERENCES `service_images` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
