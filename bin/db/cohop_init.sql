-- phpMyAdmin SQL Dump
-- version 4.8.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le :  jeu. 25 jan. 2024 à 15:17
-- Version du serveur :  5.7.23
-- Version de PHP :  7.1.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données :  `cohop`
--

-- --------------------------------------------------------

--
-- Structure de la table `acl_classes`
--

DROP TABLE IF EXISTS `acl_classes`;
CREATE TABLE IF NOT EXISTS `acl_classes` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `class_type` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_69DD750638A36066` (`class_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `acl_entries`
--

DROP TABLE IF EXISTS `acl_entries`;
CREATE TABLE IF NOT EXISTS `acl_entries` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `class_id` int(10) UNSIGNED NOT NULL,
  `object_identity_id` int(10) UNSIGNED DEFAULT NULL,
  `security_identity_id` int(10) UNSIGNED NOT NULL,
  `field_name` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  `ace_order` smallint(5) UNSIGNED NOT NULL,
  `mask` int(11) NOT NULL,
  `granting` tinyint(1) NOT NULL,
  `granting_strategy` varchar(30) COLLATE utf8_unicode_ci NOT NULL,
  `audit_success` tinyint(1) NOT NULL,
  `audit_failure` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_46C8B806EA000B103D9AB4A64DEF17BCE4289BF4` (`class_id`,`object_identity_id`,`field_name`,`ace_order`),
  KEY `IDX_46C8B806EA000B103D9AB4A6DF9183C9` (`class_id`,`object_identity_id`,`security_identity_id`),
  KEY `IDX_46C8B806EA000B10` (`class_id`),
  KEY `IDX_46C8B8063D9AB4A6` (`object_identity_id`),
  KEY `IDX_46C8B806DF9183C9` (`security_identity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `acl_object_identities`
--

DROP TABLE IF EXISTS `acl_object_identities`;
CREATE TABLE IF NOT EXISTS `acl_object_identities` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_object_identity_id` int(10) UNSIGNED DEFAULT NULL,
  `class_id` int(10) UNSIGNED NOT NULL,
  `object_identifier` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `entries_inheriting` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_9407E5494B12AD6EA000B10` (`object_identifier`,`class_id`),
  KEY `IDX_9407E54977FA751A` (`parent_object_identity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `acl_object_identity_ancestors`
--

DROP TABLE IF EXISTS `acl_object_identity_ancestors`;
CREATE TABLE IF NOT EXISTS `acl_object_identity_ancestors` (
  `object_identity_id` int(10) UNSIGNED NOT NULL,
  `ancestor_id` int(10) UNSIGNED NOT NULL,
  PRIMARY KEY (`object_identity_id`,`ancestor_id`),
  KEY `IDX_825DE2993D9AB4A6` (`object_identity_id`),
  KEY `IDX_825DE299C671CEA1` (`ancestor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `acl_security_identities`
--

DROP TABLE IF EXISTS `acl_security_identities`;
CREATE TABLE IF NOT EXISTS `acl_security_identities` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `identifier` varchar(200) COLLATE utf8_unicode_ci NOT NULL,
  `username` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_8835EE78772E836AF85E0677` (`identifier`,`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `app_menu`
--

DROP TABLE IF EXISTS `app_menu`;
CREATE TABLE IF NOT EXISTS `app_menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_menu`
--

INSERT INTO `app_menu` (`id`, `name`) VALUES
(1, 'Principal');


-- --------------------------------------------------------

--
-- Structure de la table `app_menu_page`
--

DROP TABLE IF EXISTS `app_menu_page`;
CREATE TABLE IF NOT EXISTS `app_menu_page` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu_id` int(11) NOT NULL,
  `page_id` int(11) NOT NULL,
  `position` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_742A195BCCD7E912` (`menu_id`),
  KEY `IDX_742A195BC4663E4` (`page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_menu_page`
--

INSERT INTO `app_menu_page` (`id`, `menu_id`, `page_id`, `position`) VALUES
(1, 1, 2, '1'),
(2, 1, 3, '2'),
(3, 1, 4, '4'),
(4, 1, 5, '5'),
(5, 1, 7, '6'),
(8, 1, 9, '3'),
(9, 1, 10, '7');



-- --------------------------------------------------------

--
-- Structure de la table `app_page`
--

DROP TABLE IF EXISTS `app_page`;
CREATE TABLE IF NOT EXISTS `app_page` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `class` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `seotitle` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `seodesc` varchar(300) COLLATE utf8_unicode_ci DEFAULT NULL,
  `seokeywords` varchar(300) COLLATE utf8_unicode_ci DEFAULT NULL,
  `headerImage` varchar(300) COLLATE utf8_unicode_ci DEFAULT NULL,
  `locked` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_page`
--

INSERT INTO `app_page` (`id`, `name`, `slug`, `class`, `seotitle`, `seodesc`, `seokeywords`, `headerImage`, `locked`) VALUES
(1, 'Default Contents', 'default', NULL, NULL, NULL, NULL, NULL, 1),
(2, 'ACCUEIL', 'accueil', NULL, NULL, NULL, NULL, NULL, 0),
(3, 'ACTUALITÉS', 'news', NULL, NULL, NULL, NULL, NULL, 0),
(4, 'NOS BIÈRES', 'produits', NULL, NULL, NULL, NULL, NULL, 0),
(5, 'NOUS', 'nous', NULL, NULL, NULL, NULL, NULL, 0),
(6, 'Galerie', 'galerie', NULL, NULL, NULL, NULL, NULL, 0),
(7, 'POINTS DE VENTE', 'vente', NULL, NULL, NULL, NULL, NULL, 0),
(8, 'Contact', 'contact', NULL, NULL, NULL, NULL, NULL, 0),
(9, 'EVÈNEMENTS', 'events', NULL, NULL, NULL, NULL, NULL, 0),
(10, 'SERVICES', 'services', NULL, NULL, NULL, NULL, NULL, 0),
(11, 'Actualité', 'actu', NULL, NULL, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Structure de la table `app_pages_rights`
--

DROP TABLE IF EXISTS `app_pages_rights`;
CREATE TABLE IF NOT EXISTS `app_pages_rights` (
  `page_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`page_id`,`group_id`),
  KEY `IDX_6E64B08DC4663E4` (`page_id`),
  KEY `IDX_6E64B08DFE54D947` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_pages_rights`
--

INSERT INTO `app_pages_rights` (`page_id`, `group_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1);


-- --------------------------------------------------------

--
-- Structure de la table `app_content`
--

DROP TABLE IF EXISTS `app_content`;
CREATE TABLE IF NOT EXISTS `app_content` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `locked` tinyint(1) NOT NULL,
  `class` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_content`
--

INSERT INTO `app_content` (`id`, `title`, `content`, `type`, `locked`, `class`) VALUES
(1, 'default_header', '<p>default_header</p>', 'Content', 1, ''),
(2, 'default_MenuPrincipal', '<p>Principal</p>', 'MainMenu', 1, ''),
(3, 'default_footer', 'SiteBundle:Footer:show', 'Controller', 1, NULL),
(4, 'accueil-Nous', '<h1>Une brasserie SCOP...</h1>', 'Content', 0, NULL),
(5, 'Presentation générale', '<h1>Qui sommes-nous?</h1>\r\n\r\n<p>La brasserie Co-Hop, blottie dans les contreforts pyr&eacute;n&eacute;ens, se trouve &agrave; Pailh&egrave;s au c&oelig;ur de la vall&eacute;e de la L&egrave;ze, &agrave; l&#39;entr&eacute;e Nord du parc naturel r&eacute;gional d&#39;Ari&egrave;ge.</p>\r\n\r\n<p>Nous quatre, amis d&#39;enfance, cr&eacute;ons des bi&egrave;res &eacute;quilibr&eacute;es aux caract&egrave;res singuliers. Le tout dans le respect des valeurs de Nature &amp; Progr&egrave;s pr&ocirc;nant l&#39;agriculture biologique. Et dans le respect des valeurs des SCOP (soci&eacute;t&eacute;s coop&eacute;ratives).</p>\r\n\r\n<p>Venez &agrave; la brasserie, nous serons ravis de vous faire visiter et de vous expliquer les principes du brassage.<br />\r\nVous y d&eacute;couvrirez nos bi&egrave;res du moment, avec des recettes qui &eacute;voluent au fil des saisons.</p>\r\n\r\n<p>Et vous pouvez compter sur nous pour vos f&ecirc;tes, &eacute;v&egrave;nements, s&eacute;minaires... Nous disposons d&#39;un bar mobile, de tireuses, frigos et f&ucirc;ts de 30 ou 20 litres.</p>', 'Content', 0, NULL),
(6, 'L\'histoire', '<p style=\"margin-left:40px\">&nbsp;</p>\r\n\r\n<h2 style=\"margin-left:40px\">Notre histoire</h2>\r\n\r\n<div>La brasserie Co-Hop, blottie dans les contreforts pyr&eacute;n&eacute;ens, se trouve &agrave; Pailh&egrave;s au c&oelig;ur de la vall&eacute;e de la L&egrave;ze, &agrave; l&#39;entr&eacute;e Nord du parc naturel r&eacute;gional d&#39;Ari&egrave;ge.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>Nous quatre, amis de toujours, avons imagin&eacute;, dessin&eacute; puis b&acirc;ti notre r&ecirc;ve. En 14 mois de travaux, la grange darr&eacute; loustal (derri&egrave;re la maison) devint notre fabrique &agrave; bi&egrave;re.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>A 35 ans rien ne nous pr&eacute;disposait &agrave; une telle reconversion si ce n&#39;est peut-&ecirc;tre nos origines belges et notre go&ucirc;t pour les bi&egrave;res de caract&egrave;re.</div>\r\n\r\n<div>Une &eacute;tincelle suffit &agrave; nous lancer, la simple question qu&#39;Alain nous lan&ccedil;a en hiver 2017: et si on faisait de la bi&egrave;re?</div>', 'Content', 0, NULL),
(7, 'Les valeurs...', '<p>&nbsp;</p>\r\n\r\n<h2 style=\"margin-left:40px\">Nos valeurs</h2>\r\n\r\n<div>La brasserie Co-Hop est aussi l&#39;expression de nos d&eacute;sirs de transition &eacute;conomique, sociale et solidaire.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>En choisissant la SCOP (soci&eacute;t&eacute; coop&eacute;rative) nous &oelig;uvrons pour une entreprise stable et democratique.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>La mention Nature &amp; Progr&egrave;s nous engage dans les valeurs de l&#39;agriculture biologique.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>Enfin, lieu d&#39;activit&eacute; rurale, la brasserie Co-Hop dispose d&#39;un th&eacute;&acirc;tre de verdure et de terrains pour les &eacute;v&egrave;nements.</div>', 'Content', 0, NULL),
(8, 'Les services...', '<p>&nbsp;</p>\r\n\r\n<h2 style=\"margin-left:40px\">Nos services</h2>\r\n\r\n<div>Nous vous accueillerons &agrave; la brasserie pour des d&eacute;gustations et de la vente &agrave; emporter, tous les jours de 9h &agrave; 18h.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>Venez &agrave; notre rencontre, nous serons ravis de vous faire visiter et vous expliquer les principes du brassage de bi&egrave;re.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>Vous d&eacute;couvrirez des recettes originales qui &eacute;voluent au fil des saisons.</div>\r\n\r\n<div>&nbsp;</div>\r\n\r\n<div>Pour vos f&ecirc;tes, mariages, s&eacute;minaires... nous proposons des f&ucirc;ts avec pr&ecirc;t des tireuses &agrave; bi&egrave;res.</div>', 'Content', 0, NULL),
(9, 'C> News', '<p>SiteBundle:News:list</p>', 'Controller', 1, NULL),
(10, 'Accueil-section-actualite', '<div>\r\n<hr />\r\n<h2>Nos derni&egrave;res infos</h2>\r\n</div>', 'Content', 0, 'section'),
(11, 'Accueil-section-biere', '<div>\r\n<hr />\r\n<h2>Voici de quoi vous rafraichir!</h2>\r\n<p>&nbsp;</p>\r\n</div>', 'Content', 0, NULL),
(12, 'C>New', 'SiteBundle:News:show', 'Controller', 0, 'page_info'),
(13, 'pagecontent_Actualités', '<h1>Actualit&eacute;s</h1>\r\n\r\n<p>&nbsp;</p>', 'Content', 0, 'page_info');

-- --------------------------------------------------------

--
-- Structure de la table `app_contents_rights`
--

DROP TABLE IF EXISTS `app_contents_rights`;
CREATE TABLE IF NOT EXISTS `app_contents_rights` (
  `content_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`content_id`,`group_id`),
  KEY `IDX_D358BDA384A0A3ED` (`content_id`),
  KEY `IDX_D358BDA3FE54D947` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_contents_rights`
--

INSERT INTO `app_contents_rights` (`content_id`, `group_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1);

-- --------------------------------------------------------

--
-- Structure de la table `app_page_content`
--

DROP TABLE IF EXISTS `app_page_content`;
CREATE TABLE IF NOT EXISTS `app_page_content` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) NOT NULL,
  `content_id` int(11) NOT NULL,
  `position` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_C62BC1BDC4663E4` (`page_id`),
  KEY `IDX_C62BC1BD84A0A3ED` (`content_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `app_page_content`
--

INSERT INTO `app_page_content` (`id`, `page_id`, `content_id`, `position`) VALUES
(2, 1, 2, 'Menu'),
(3, 1, 3, 'Footer'),
(4, 2, 4, '1'),
(5, 5, 6, '1'),
(6, 5, 7, '2'),
(7, 5, 8, '3'),
(8, 3, 9, '2'),
(9, 2, 9, '3b #typeArticle.name=News;nbbypage=3'),
(10, 2, 10, '3a'),
(11, 2, 11, '2a'),
(12, 11, 12, '1 MAIN'),
(13, 3, 13, '1');

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

DROP TABLE IF EXISTS `article`;
CREATE TABLE IF NOT EXISTS `article` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` int(11) DEFAULT NULL,
  `li_types_articles` int(11) NOT NULL,
  `resource_rights` int(11) DEFAULT NULL,
  `linkprev_id` int(11) DEFAULT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `photo_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `photo_size` int(11) DEFAULT NULL,
  `content` longtext COLLATE utf8_unicode_ci NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `publishedat` datetime DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL,
  `toReview` tinyint(1) NOT NULL,
  `seodesc` varchar(300) COLLATE utf8_unicode_ci DEFAULT NULL,
  `seokeywords` varchar(300) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_23A0E662B36786B` (`title`),
  KEY `IDX_23A0E66CF60E67C` (`owner`),
  KEY `IDX_23A0E66B038C595` (`li_types_articles`),
  KEY `IDX_23A0E66C99C3BF9` (`resource_rights`),
  KEY `IDX_23A0E66299F1BCC` (`linkprev_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`id`, `owner`, `li_types_articles`, `resource_rights`, `linkprev_id`, `title`, `slug`, `photo_name`, `photo_size`, `content`, `updated_at`, `publishedat`, `isActive`, `toReview`, `seodesc`, `seokeywords`) VALUES
(1, NULL, 1, 1, NULL, 'Actualité1', 'actualite1', '60c23abc017e3_Ambrée Caramiel-min.jpg', 885849, '<p>Nous sommes lab&eacute;lis&eacute; Nature&amp;Progr&egrave;s!</p>', '2021-06-10 16:15:56', '2021-06-09 00:00:00', 1, 0, '', ''),
(2, NULL, 1, 1, NULL, 'Actu2', 'actu2', '6113d7dfb0f5b_logo.jpg', 59689, '<p>New LOGO base</p>', '2021-08-11 13:59:59', '2021-08-11 00:00:00', 1, 0, '', '');

-- --------------------------------------------------------

--
-- Structure de la table `carousel`
--

DROP TABLE IF EXISTS `carousel`;
CREATE TABLE IF NOT EXISTS `carousel` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `carousel` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8_unicode_ci,
  `image_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `image_size` int(11) NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `comment`
--

DROP TABLE IF EXISTS `comment`;
CREATE TABLE IF NOT EXISTS `comment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `article` int(11) DEFAULT NULL,
  `owner` int(11) DEFAULT NULL,
  `authorname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8_unicode_ci NOT NULL,
  `publishedat` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_9474526C23A0E66` (`article`),
  KEY `IDX_9474526CCF60E67C` (`owner`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `db_log`
--

DROP TABLE IF EXISTS `db_log`;
CREATE TABLE IF NOT EXISTS `db_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `userid` int(11) DEFAULT NULL,
  `env` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `username` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `action` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `entityname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `entityid` int(11) DEFAULT NULL,
  `propertyname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `oldvalue` longtext COLLATE utf8_unicode_ci,
  `newvalue` longtext COLLATE utf8_unicode_ci,
  `status` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_224566E1F132696E` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=734 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;


-- --------------------------------------------------------

--
-- Structure de la table `db_log_correspondence`
--

DROP TABLE IF EXISTS `db_log_correspondence`;
CREATE TABLE IF NOT EXISTS `db_log_correspondence` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `env` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `entityname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `entityiddistant` int(11) DEFAULT NULL,
  `entityidlocal` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;



-- --------------------------------------------------------

--
-- Structure de la table `fichier_pdf`
--

DROP TABLE IF EXISTS `fichier_pdf`;
CREATE TABLE IF NOT EXISTS `fichier_pdf` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `article` int(11) DEFAULT NULL,
  `file_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `file_size` int(11) NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_3F2EFD5823A0E66` (`article`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `fos_user_group`
--

DROP TABLE IF EXISTS `fos_user_group`;
CREATE TABLE IF NOT EXISTS `fos_user_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(180) COLLATE utf8_unicode_ci NOT NULL,
  `roles` longtext COLLATE utf8_unicode_ci NOT NULL COMMENT '(DC2Type:array)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_583D1F3E5E237E06` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `fos_user_group`
--

INSERT INTO `fos_user_group` (`id`, `name`, `roles`) VALUES
(1, 'All', 'a:1:{i:0;s:9:\"ROLE_USER\";}');

-- --------------------------------------------------------

--
-- Structure de la table `fos_user_user`
--

DROP TABLE IF EXISTS `fos_user_user`;
CREATE TABLE IF NOT EXISTS `fos_user_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(180) COLLATE utf8_unicode_ci NOT NULL,
  `username_canonical` varchar(180) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(180) COLLATE utf8_unicode_ci NOT NULL,
  `email_canonical` varchar(180) COLLATE utf8_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL,
  `salt` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `confirmation_token` varchar(180) COLLATE utf8_unicode_ci DEFAULT NULL,
  `password_requested_at` datetime DEFAULT NULL,
  `roles` longtext COLLATE utf8_unicode_ci NOT NULL COMMENT '(DC2Type:array)',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `date_of_birth` datetime DEFAULT NULL,
  `firstname` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `lastname` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `website` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `biography` varchar(1000) COLLATE utf8_unicode_ci DEFAULT NULL,
  `gender` varchar(1) COLLATE utf8_unicode_ci DEFAULT NULL,
  `locale` varchar(15) COLLATE utf8_unicode_ci DEFAULT NULL,
  `timezone` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `phone` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `facebook_uid` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `facebook_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `facebook_data` longtext COLLATE utf8_unicode_ci COMMENT '(DC2Type:json)',
  `twitter_uid` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `twitter_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `twitter_data` longtext COLLATE utf8_unicode_ci COMMENT '(DC2Type:json)',
  `gplus_uid` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `gplus_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `gplus_data` longtext COLLATE utf8_unicode_ci COMMENT '(DC2Type:json)',
  `token` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `two_step_code` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_size` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_C560D76192FC23A8` (`username_canonical`),
  UNIQUE KEY `UNIQ_C560D761A0D96FBF` (`email_canonical`),
  UNIQUE KEY `UNIQ_C560D761C05FB297` (`confirmation_token`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `fos_user_user`
--

INSERT INTO `fos_user_user` (`id`, `username`, `username_canonical`, `email`, `email_canonical`, `enabled`, `salt`, `password`, `last_login`, `confirmation_token`, `password_requested_at`, `roles`, `created_at`, `updated_at`, `date_of_birth`, `firstname`, `lastname`, `website`, `biography`, `gender`, `locale`, `timezone`, `phone`, `facebook_uid`, `facebook_name`, `facebook_data`, `twitter_uid`, `twitter_name`, `twitter_data`, `gplus_uid`, `gplus_name`, `gplus_data`, `token`, `two_step_code`, `image_name`, `image_size`) VALUES
(1, 'admin', 'admin', 'louis.watrin@gmail.com', 'louis.watrin@gmail.com', 1, 'MXskV3qwQKLgVtFQwoWNGKMe1.oUdLtId70dyk9v/Fk', 's9G/Z4TCRAaLuji1HoVIxtYIxsvsiPymQTvPrlOH0ddu5MnlUQlb2CviuXUlbKctZ+G3d5N1JPs/ZAfUAo3GLw==', '2024-01-24 14:17:39', NULL, NULL, 'a:1:{i:0;s:16:\"ROLE_SUPER_ADMIN\";}', '2021-04-08 13:35:50', '2024-01-24 14:17:40', NULL, NULL, NULL, NULL, NULL, 'u', NULL, NULL, NULL, NULL, NULL, 'null', NULL, NULL, 'null', NULL, NULL, 'null', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `fos_user_user_group`
--

DROP TABLE IF EXISTS `fos_user_user_group`;
CREATE TABLE IF NOT EXISTS `fos_user_user_group` (
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`user_id`,`group_id`),
  KEY `IDX_B3C77447A76ED395` (`user_id`),
  KEY `IDX_B3C77447FE54D947` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `f_fieldtype`
--

DROP TABLE IF EXISTS `f_fieldtype`;
CREATE TABLE IF NOT EXISTS `f_fieldtype` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `base_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `component` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `f_fieldtype`
--

INSERT INTO `f_fieldtype` (`id`, `name`, `base_type`, `component`) VALUES
(1, 'Text', 'string', 'text'),
(2, 'Boolean', 'boolean', 'boolean'),
(3, 'Email', 'string', 'email'),
(4, 'Year', 'integer', 'year'),
(5, 'Textarea', 'string', 'textarea'),
(6, 'Nombre', 'integer', 'number'),
(7, 'Lien', 'url', 'link'),
(8, 'Date', 'datetime', 'datetime'),
(9, 'Editeur de texte', 'string', 'TextEditor'),
(10, 'Select simple', 'object', 'select_simple'),
(11, 'RadioList', 'object', 'radio'),
(12, 'Select [multiple]', 'object[]', 'select_multiple'),
(13, 'CheckList', 'object[]', 'checklist'),
(14, 'Inactif', 'string', 'inactif'),
(15, 'Rights', 'Entity[]', 'Rights'),
(16, 'ImageArray', 'Entity[]', 'ImageArray'),
(17, 'FileArray', 'Entity[]', 'FileArray'),
(18, 'FileUpload', 'file', 'file'),
(19, 'Image', 'image', 'image');

-- --------------------------------------------------------
--
-- Structure de la table `f_field`
--

DROP TABLE IF EXISTS `f_field`;
CREATE TABLE IF NOT EXISTS `f_field` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `fieldtype_id` int(11) DEFAULT NULL,
  `property` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `listname` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `placeholder` varchar(512) COLLATE utf8_unicode_ci DEFAULT NULL,
  `mandatory` tinyint(1) DEFAULT NULL,
  `info` varchar(1024) COLLATE utf8_unicode_ci DEFAULT NULL,
  `limitnb` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_1505AEC6163BE712` (`fieldtype_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `f_field`
--

INSERT INTO `f_field` (`id`, `fieldtype_id`, `property`, `listname`, `label`, `placeholder`, `mandatory`, `info`, `limitnb`) VALUES
(4, 1, 'title', NULL, 'Titre', NULL, 1, NULL, NULL),
(5, 10, 'author', 'ApplicationSonataUserBundle:User.username#enabled=true', 'Auteur', NULL, 0, NULL, NULL),
(6, 19, 'photoFile', NULL, 'Illustration Article', NULL, 0, NULL, NULL),
(7, 9, 'content', NULL, 'Contenu', NULL, 0, NULL, NULL),
(8, 2, 'isActive', NULL, 'Visible', NULL, 0, NULL, NULL),
(9, 11, 'typeArticle', 'Liste=types_articles', 'Catégorie', NULL, 1, NULL, NULL),
(10, 6, 'price', NULL, 'Prix', NULL, 0, NULL, NULL),
(11, 2, 'hasNoStock', NULL, 'Plus en stock', NULL, 0, NULL, NULL),
(12, 1, 'name', NULL, 'Nom', NULL, 1, NULL, NULL),
(13, 9, 'description', NULL, 'Description', NULL, 0, NULL, NULL),
(14, 6, 'priority', NULL, 'Ordre', NULL, 0, NULL, NULL),
(15, 13, 'categories', 'Liste=category_product', 'Catégorie', NULL, 0, NULL, NULL),
(16, 2, 'promote', NULL, 'Promotion', NULL, 0, NULL, NULL),
(17, 19, 'imageFile', NULL, 'Image Principale', NULL, 1, NULL, NULL);

-- --------------------------------------------------------


--
-- Structure de la table `f_form`
--

DROP TABLE IF EXISTS `f_form`;
CREATE TABLE IF NOT EXISTS `f_form` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `entity` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `f_form`
--

INSERT INTO `f_form` (`id`, `name`, `title`, `entity`) VALUES
(1, 'article', 'Formulaire Article', 'SiteBundle\\Entity\\Article'),
(2, 'beer', 'Formulaire Biere', 'SiteBundle\\Entity\\Product');

-- --------------------------------------------------------

--
-- Structure de la table `f_formfield`
--

DROP TABLE IF EXISTS `f_formfield`;
CREATE TABLE IF NOT EXISTS `f_formfield` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `form_id` int(11) DEFAULT NULL,
  `field_id` int(11) NOT NULL,
  `mandatory` tinyint(1) DEFAULT NULL,
  `position` int(11) NOT NULL,
  `info` varchar(1024) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_EF0115A85FF69B7D` (`form_id`),
  KEY `IDX_EF0115A8443707B0` (`field_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `f_formfield`
--

INSERT INTO `f_formfield` (`id`, `form_id`, `field_id`, `mandatory`, `position`, `info`) VALUES
(1, 1, 4, 1, 1, NULL),
(2, 1, 6, 0, 2, NULL),
(3, 1, 7, 1, 3, NULL),
(4, 1, 5, 0, 4, NULL),
(5, 1, 9, 1, 5, NULL),
(6, 2, 12, 1, 1, NULL),
(7, 2, 10, 0, 3, NULL),
(8, 2, 13, 1, 4, NULL),
(9, 2, 14, 0, 5, NULL),
(10, 2, 11, 0, 6, NULL),
(11, 2, 15, 0, 7, NULL),
(12, 2, 16, 0, 8, NULL),
(13, 2, 17, 1, 2, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `f_formfieldrights`
--

DROP TABLE IF EXISTS `f_formfieldrights`;
CREATE TABLE IF NOT EXISTS `f_formfieldrights` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `formfield_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `mode` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_462DAA8A11386F6` (`formfield_id`),
  KEY `IDX_462DAA8AFE54D947` (`group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `geom`
--

DROP TABLE IF EXISTS `geom`;
CREATE TABLE IF NOT EXISTS `geom` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `SHAPE` geometry NOT NULL COMMENT '(DC2Type:geometry)',
  `nom` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `type` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `g_list`
--

DROP TABLE IF EXISTS `g_list`;
CREATE TABLE IF NOT EXISTS `g_list` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `locked` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `g_list`
--

INSERT INTO `g_list` (`id`, `name`, `title`, `locked`) VALUES
(1, 'types_articles', 'Catégorie', 0),
(2, 'category_product', 'Catégorie de produit', 0);

-- --------------------------------------------------------

--
-- Structure de la table `g_listitem`
--

DROP TABLE IF EXISTS `g_listitem`;
CREATE TABLE IF NOT EXISTS `g_listitem` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parent_id` int(11) DEFAULT NULL,
  `list_id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `description` varchar(1024) COLLATE utf8_unicode_ci DEFAULT NULL,
  `elem_order` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_5B8B8678727ACA70` (`parent_id`),
  KEY `IDX_5B8B86783DAE168B` (`list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `g_listitem`
--

INSERT INTO `g_listitem` (`id`, `parent_id`, `list_id`, `name`, `icon`, `description`, `elem_order`) VALUES
(1, NULL, 1, 'News', NULL, NULL, 1),
(2, NULL, 2, 'Bière', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Structure de la table `lien`
--

DROP TABLE IF EXISTS `lien`;
CREATE TABLE IF NOT EXISTS `lien` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `info` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `image_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_size` int(11) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `media__gallery`
--

DROP TABLE IF EXISTS `media__gallery`;
CREATE TABLE IF NOT EXISTS `media__gallery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `context` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
  `default_format` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL,
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `media__gallery`
--

INSERT INTO `media__gallery` (`id`, `name`, `context`, `default_format`, `enabled`, `updated_at`, `created_at`) VALUES
(1, 'PRINCIPALE', 'default', 'reference', 1, '2021-06-10 14:50:35', '2021-06-10 14:50:35');

-- --------------------------------------------------------

--
-- Structure de la table `media__gallery_media`
--

DROP TABLE IF EXISTS `media__gallery_media`;
CREATE TABLE IF NOT EXISTS `media__gallery_media` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gallery_id` int(11) DEFAULT NULL,
  `media_id` int(11) DEFAULT NULL,
  `position` int(11) NOT NULL,
  `enabled` tinyint(1) NOT NULL,
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_80D4C5414E7AF8F` (`gallery_id`),
  KEY `IDX_80D4C541EA9FDD75` (`media_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `media__gallery_media`
--

INSERT INTO `media__gallery_media` (`id`, `gallery_id`, `media_id`, `position`, `enabled`, `updated_at`, `created_at`) VALUES
(1, 1, 6, 1, 0, '2021-06-10 14:55:28', '2021-06-10 14:50:35'),
(2, 1, 7, 2, 0, '2021-06-10 14:55:28', '2021-06-10 14:55:28');

-- --------------------------------------------------------

--
-- Structure de la table `media__media`
--

DROP TABLE IF EXISTS `media__media`;
CREATE TABLE IF NOT EXISTS `media__media` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `enabled` tinyint(1) NOT NULL,
  `provider_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `provider_status` int(11) NOT NULL,
  `provider_reference` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `provider_metadata` longtext COLLATE utf8_unicode_ci COMMENT '(DC2Type:json)',
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `length` decimal(10,0) DEFAULT NULL,
  `content_type` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `content_size` int(11) DEFAULT NULL,
  `copyright` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `author_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `context` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `cdn_is_flushable` tinyint(1) DEFAULT NULL,
  `cdn_flush_identifier` varchar(64) COLLATE utf8_unicode_ci DEFAULT NULL,
  `cdn_flush_at` datetime DEFAULT NULL,
  `cdn_status` int(11) DEFAULT NULL,
  `updated_at` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `media__media`
--

INSERT INTO `media__media` (`id`, `name`, `description`, `enabled`, `provider_name`, `provider_status`, `provider_reference`, `provider_metadata`, `width`, `height`, `length`, `content_type`, `content_size`, `copyright`, `author_name`, `context`, `cdn_is_flushable`, `cdn_flush_identifier`, `cdn_flush_at`, `cdn_status`, `updated_at`, `created_at`) VALUES
(2, 'Banner_CO-HOP_vert2.png', NULL, 0, 'sonata.media.provider.image', 1, 'f84a3593c6a6591a913b2712ce31929375dd1ad0.png', '{\"filename\":\"Banner_CO-HOP_vert2.png\"}', 3083, 1129, NULL, 'image/png', 666240, NULL, NULL, 'my-context', NULL, NULL, NULL, NULL, '2021-05-10 16:41:36', '2021-05-10 16:41:36'),
(3, 'NatureEtProgres.png', NULL, 0, 'sonata.media.provider.image', 1, '5e9349d0ddb13111b1a519271b4934231de8b2a0.png', '{\"filename\":\"NatureEtProgres.png\"}', 59, 81, NULL, 'image/png', 7783, NULL, NULL, 'my-context', NULL, NULL, NULL, NULL, '2021-05-10 16:44:35', '2021-05-10 16:44:35'),
(4, 'bio-white.png', NULL, 0, 'sonata.media.provider.image', 1, 'ede76f9cca9af12199de2e950072610ddbd15457.png', '{\"filename\":\"bio-white.png\"}', 157, 159, NULL, 'image/png', 11598, NULL, NULL, 'my-context', NULL, NULL, NULL, NULL, '2021-05-10 16:44:52', '2021-05-10 16:44:52'),
(5, 'LOGO_SCOP-1024x610.png', NULL, 0, 'sonata.media.provider.image', 1, '326b2a9c84e950f9e9fbcdab7755235849871eff.png', '{\"filename\":\"LOGO_SCOP-1024x610.png\"}', 1024, 610, NULL, 'image/png', 56143, NULL, NULL, 'my-context', NULL, NULL, NULL, NULL, '2021-05-10 16:45:06', '2021-05-10 16:45:06'),
(6, 'Lager.JPG', NULL, 0, 'sonata.media.provider.image', 1, '63a1fbc4c4d688a501464ad1beddb2a9676dca2b.jpeg', '{\"filename\":\"Lager.JPG\"}', 1774, 2951, NULL, 'image/jpeg', 911235, NULL, NULL, 'default', NULL, NULL, NULL, NULL, '2021-06-10 14:49:28', '2021-06-10 14:49:28'),
(7, 'Caramiel.jpg', NULL, 0, 'sonata.media.provider.image', 1, '7f983f24720ff431e84df05f798c16f27eb1d25a.jpeg', '{\"filename\":\"Caramiel.jpg\"}', 2181, 2954, NULL, 'image/jpeg', 1099766, NULL, NULL, 'default', NULL, NULL, NULL, NULL, '2021-06-10 14:55:11', '2021-06-10 14:55:11'),
(8, 'ambree 75-min.JPG', NULL, 0, 'sonata.media.provider.image', 1, 'db93fc29db7d9692078847eb6a26fa093cc457f9.jpeg', '{\"filename\":\"ambree 75-min.JPG\"}', 3072, 4608, NULL, 'image/jpeg', 794556, NULL, NULL, 'my-context', NULL, NULL, NULL, NULL, '2021-06-10 16:18:17', '2021-06-10 16:18:17');

-- --------------------------------------------------------

--
-- Structure de la table `product`
--

DROP TABLE IF EXISTS `product`;
CREATE TABLE IF NOT EXISTS `product` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `price` double DEFAULT NULL,
  `description` longtext COLLATE utf8_unicode_ci NOT NULL,
  `unit` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `step` int(11) NOT NULL,
  `image_name` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_name2` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_name3` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `image_name4` varchar(255) COLLATE utf8_unicode_ci DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `promote` tinyint(1) NOT NULL,
  `has_no_stock` tinyint(1) NOT NULL,
  `priority` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `product`
--

INSERT INTO `product` (`id`, `name`, `price`, `description`, `unit`, `step`, `image_name`, `image_name2`, `image_name3`, `image_name4`, `updated_at`, `promote`, `has_no_stock`, `priority`) VALUES
(2, 'Biere1', NULL, '<p>DESC</p>', 'bouteille', 1, '60c21cd3ad241_LOGO_SCOP-1024x610.png', NULL, NULL, NULL, '2021-06-10 14:47:14', 0, 0, NULL),
(3, 'Ambrune 33cl', 0, '<p>Biere ambr&eacute;e en bouteille de 33cl.</p>\r\n\r\n<p>4,5&deg; d&#39;alcool.</p>\r\n\r\n<p><u>Ingr&eacute;dients</u>: Eau, bonne humeur, et un peu de sueur.</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>Le houblon choisit est azoidnzoain donne sa l&eacute;g&egrave;re amertume accompagn&eacute; d&#39;un l&#39;ar&ocirc;me de noisette</p>\r\n\r\n<p>La couleur est donn&eacute;e par une grande proportion de malt torifi&eacute; &agrave; 80%</p>\r\n\r\n<p><img alt=\"\" src=\"/uploads/media/my-context/0001/01/db93fc29db7d9692078847eb6a26fa093cc457f9.jpeg\" style=\"width:50%\" /></p>\r\n\r\n<p>Produit d&eacute;conseill&eacute; aux frelons.</p>', 'bouteille', 1, '60c222b3e15c9_Ambrune.jpg', NULL, NULL, NULL, '2021-06-10 16:19:51', 1, 0, 0);

-- --------------------------------------------------------

--
-- Structure de la table `product_g_list_item`
--

DROP TABLE IF EXISTS `product_g_list_item`;
CREATE TABLE IF NOT EXISTS `product_g_list_item` (
  `product_id` int(11) NOT NULL,
  `g_list_item_id` int(11) NOT NULL,
  PRIMARY KEY (`product_id`,`g_list_item_id`),
  KEY `IDX_4A849FD44584665A` (`product_id`),
  KEY `IDX_4A849FD4A3A4F756` (`g_list_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Déchargement des données de la table `product_g_list_item`
--

INSERT INTO `product_g_list_item` (`product_id`, `g_list_item_id`) VALUES
(2, 2);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article` ADD FULLTEXT KEY `fulltext_article_title` (`title`);
ALTER TABLE `article` ADD FULLTEXT KEY `fulltext_article_content` (`content`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `acl_entries`
--
ALTER TABLE `acl_entries`
  ADD CONSTRAINT `FK_46C8B8063D9AB4A6` FOREIGN KEY (`object_identity_id`) REFERENCES `acl_object_identities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_46C8B806DF9183C9` FOREIGN KEY (`security_identity_id`) REFERENCES `acl_security_identities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_46C8B806EA000B10` FOREIGN KEY (`class_id`) REFERENCES `acl_classes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `acl_object_identities`
--
ALTER TABLE `acl_object_identities`
  ADD CONSTRAINT `FK_9407E54977FA751A` FOREIGN KEY (`parent_object_identity_id`) REFERENCES `acl_object_identities` (`id`);

--
-- Contraintes pour la table `acl_object_identity_ancestors`
--
ALTER TABLE `acl_object_identity_ancestors`
  ADD CONSTRAINT `FK_825DE2993D9AB4A6` FOREIGN KEY (`object_identity_id`) REFERENCES `acl_object_identities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_825DE299C671CEA1` FOREIGN KEY (`ancestor_id`) REFERENCES `acl_object_identities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `app_contents_rights`
--
ALTER TABLE `app_contents_rights`
  ADD CONSTRAINT `FK_D358BDA384A0A3ED` FOREIGN KEY (`content_id`) REFERENCES `app_content` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_D358BDA3FE54D947` FOREIGN KEY (`group_id`) REFERENCES `fos_user_group` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `app_menu_page`
--
ALTER TABLE `app_menu_page`
  ADD CONSTRAINT `FK_742A195BC4663E4` FOREIGN KEY (`page_id`) REFERENCES `app_page` (`id`),
  ADD CONSTRAINT `FK_742A195BCCD7E912` FOREIGN KEY (`menu_id`) REFERENCES `app_menu` (`id`);

--
-- Contraintes pour la table `app_pages_rights`
--
ALTER TABLE `app_pages_rights`
  ADD CONSTRAINT `FK_6E64B08DC4663E4` FOREIGN KEY (`page_id`) REFERENCES `app_page` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_6E64B08DFE54D947` FOREIGN KEY (`group_id`) REFERENCES `fos_user_group` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `app_page_content`
--
ALTER TABLE `app_page_content`
  ADD CONSTRAINT `FK_C62BC1BD84A0A3ED` FOREIGN KEY (`content_id`) REFERENCES `app_content` (`id`),
  ADD CONSTRAINT `FK_C62BC1BDC4663E4` FOREIGN KEY (`page_id`) REFERENCES `app_page` (`id`);

--
-- Contraintes pour la table `article`
--
ALTER TABLE `article`
  ADD CONSTRAINT `FK_23A0E66299F1BCC` FOREIGN KEY (`linkprev_id`) REFERENCES `article` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `FK_23A0E66B038C595` FOREIGN KEY (`li_types_articles`) REFERENCES `g_listitem` (`id`),
  ADD CONSTRAINT `FK_23A0E66C99C3BF9` FOREIGN KEY (`resource_rights`) REFERENCES `fos_user_group` (`id`),
  ADD CONSTRAINT `FK_23A0E66CF60E67C` FOREIGN KEY (`owner`) REFERENCES `fos_user_user` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `FK_9474526C23A0E66` FOREIGN KEY (`article`) REFERENCES `article` (`id`),
  ADD CONSTRAINT `FK_9474526CCF60E67C` FOREIGN KEY (`owner`) REFERENCES `fos_user_user` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `db_log`
--
ALTER TABLE `db_log`
  ADD CONSTRAINT `FK_224566E1F132696E` FOREIGN KEY (`userid`) REFERENCES `fos_user_user` (`id`);

--
-- Contraintes pour la table `fichier_pdf`
--
ALTER TABLE `fichier_pdf`
  ADD CONSTRAINT `FK_3F2EFD5823A0E66` FOREIGN KEY (`article`) REFERENCES `article` (`id`);

--
-- Contraintes pour la table `fos_user_user_group`
--
ALTER TABLE `fos_user_user_group`
  ADD CONSTRAINT `FK_B3C77447A76ED395` FOREIGN KEY (`user_id`) REFERENCES `fos_user_user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_B3C77447FE54D947` FOREIGN KEY (`group_id`) REFERENCES `fos_user_group` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `f_field`
--
ALTER TABLE `f_field`
  ADD CONSTRAINT `FK_1505AEC6163BE712` FOREIGN KEY (`fieldtype_id`) REFERENCES `f_fieldtype` (`id`);

--
-- Contraintes pour la table `f_formfield`
--
ALTER TABLE `f_formfield`
  ADD CONSTRAINT `FK_EF0115A8443707B0` FOREIGN KEY (`field_id`) REFERENCES `f_field` (`id`),
  ADD CONSTRAINT `FK_EF0115A85FF69B7D` FOREIGN KEY (`form_id`) REFERENCES `f_form` (`id`);

--
-- Contraintes pour la table `f_formfieldrights`
--
ALTER TABLE `f_formfieldrights`
  ADD CONSTRAINT `FK_462DAA8A11386F6` FOREIGN KEY (`formfield_id`) REFERENCES `f_formfield` (`id`),
  ADD CONSTRAINT `FK_462DAA8AFE54D947` FOREIGN KEY (`group_id`) REFERENCES `fos_user_group` (`id`);

--
-- Contraintes pour la table `g_listitem`
--
ALTER TABLE `g_listitem`
  ADD CONSTRAINT `FK_5B8B86783DAE168B` FOREIGN KEY (`list_id`) REFERENCES `g_list` (`id`),
  ADD CONSTRAINT `FK_5B8B8678727ACA70` FOREIGN KEY (`parent_id`) REFERENCES `g_listitem` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `media__gallery_media`
--
ALTER TABLE `media__gallery_media`
  ADD CONSTRAINT `FK_80D4C5414E7AF8F` FOREIGN KEY (`gallery_id`) REFERENCES `media__gallery` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_80D4C541EA9FDD75` FOREIGN KEY (`media_id`) REFERENCES `media__media` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `product_g_list_item`
--
ALTER TABLE `product_g_list_item`
  ADD CONSTRAINT `FK_4A849FD44584665A` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_4A849FD4A3A4F756` FOREIGN KEY (`g_list_item_id`) REFERENCES `g_listitem` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
