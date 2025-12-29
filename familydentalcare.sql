-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 29, 2025 at 11:43 AM
-- Server version: 10.4.16-MariaDB
-- PHP Version: 7.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `familydentalcare`
--

-- --------------------------------------------------------

--
-- Table structure for table `wp_commentmeta`
--

CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `comment_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_comments`
--

CREATE TABLE `wp_comments` (
  `comment_ID` bigint(20) UNSIGNED NOT NULL,
  `comment_post_ID` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `comment_author` tinytext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int(11) NOT NULL DEFAULT 0,
  `comment_approved` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_comments`
--

INSERT INTO `wp_comments` (`comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'A WordPress Commenter', 'wapuu@wordpress.example', 'https://wordpress.org/', '', '2025-11-17 07:14:27', '2025-11-17 07:14:27', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.', 0, '1', '', 'comment', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_links`
--

CREATE TABLE `wp_links` (
  `link_id` bigint(20) UNSIGNED NOT NULL,
  `link_url` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint(20) UNSIGNED NOT NULL DEFAULT 1,
  `link_rating` int(11) NOT NULL DEFAULT 0,
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_options`
--

CREATE TABLE `wp_options` (
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `option_name` varchar(191) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_options`
--

INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:10:{i:1767006867;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1767035672;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1767039267;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1767041067;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1767042867;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1767078867;a:2:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1767078872;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1767078876;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1767597547;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}', 'on'),
(2, 'siteurl', 'http://192.168.0.18/FamilyDentalCare', 'on'),
(3, 'home', 'http://192.168.0.18/FamilyDentalCare', 'on'),
(4, 'blogname', 'Dental Care', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '0', 'on'),
(7, 'admin_email', 'tanzilnagingar.glsica15@gmail.com', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'F j, Y', 'on'),
(25, 'time_format', 'g:i a', 'on'),
(26, 'links_updated_date_format', 'F j, Y g:i a', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:92:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:39:\"index.php?&page_id=10&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:3:{i:0;s:34:\"advanced-custom-fields-pro/acf.php\";i:1;s:33:\"classic-editor/classic-editor.php\";i:2;s:36:\"contact-form-7/wp-contact-form-7.php\";}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '0', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', '', 'off'),
(41, 'template', 'familydentalcare', 'on'),
(42, 'stylesheet', 'familydentalcare', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '60421', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(49, 'upload_path', '', 'on'),
(50, 'blog_public', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'page', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(56, 'upload_url_path', '', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:0:{}', 'on'),
(78, 'widget_text', 'a:0:{}', 'on'),
(79, 'widget_rss', 'a:0:{}', 'on'),
(80, 'uninstall_plugins', 'a:0:{}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '0', 'on'),
(83, 'page_on_front', '10', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '0', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1778915667', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'initial_db_version', '60421', 'on'),
(102, 'wp_user_roles', 'a:5:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:61:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}}', 'on'),
(103, 'fresh_site', '0', 'off'),
(104, 'user_count', '1', 'off'),
(105, 'widget_block', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(106, 'sidebars_widgets', 'a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:0:{}s:13:\"array_version\";i:3;}', 'auto'),
(107, 'widget_pages', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(108, 'widget_calendar', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(109, 'widget_archives', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(110, 'widget_media_audio', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(111, 'widget_media_image', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(112, 'widget_media_gallery', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(113, 'widget_media_video', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(114, 'widget_meta', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(115, 'widget_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(116, 'widget_recent-posts', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(117, 'widget_recent-comments', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(118, 'widget_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(119, 'widget_nav_menu', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(120, 'widget_custom_html', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(121, '_transient_wp_core_block_css_files', 'a:2:{s:7:\"version\";s:5:\"6.8.3\";s:5:\"files\";a:536:{i:0;s:19:\"archives/editor.css\";i:1;s:23:\"archives/editor.min.css\";i:2;s:23:\"archives/editor-rtl.css\";i:3;s:27:\"archives/editor-rtl.min.css\";i:4;s:18:\"archives/style.css\";i:5;s:22:\"archives/style.min.css\";i:6;s:22:\"archives/style-rtl.css\";i:7;s:26:\"archives/style-rtl.min.css\";i:8;s:16:\"audio/editor.css\";i:9;s:20:\"audio/editor.min.css\";i:10;s:20:\"audio/editor-rtl.css\";i:11;s:24:\"audio/editor-rtl.min.css\";i:12;s:15:\"audio/style.css\";i:13;s:19:\"audio/style.min.css\";i:14;s:19:\"audio/style-rtl.css\";i:15;s:23:\"audio/style-rtl.min.css\";i:16;s:15:\"audio/theme.css\";i:17;s:19:\"audio/theme.min.css\";i:18;s:19:\"audio/theme-rtl.css\";i:19;s:23:\"audio/theme-rtl.min.css\";i:20;s:17:\"avatar/editor.css\";i:21;s:21:\"avatar/editor.min.css\";i:22;s:21:\"avatar/editor-rtl.css\";i:23;s:25:\"avatar/editor-rtl.min.css\";i:24;s:16:\"avatar/style.css\";i:25;s:20:\"avatar/style.min.css\";i:26;s:20:\"avatar/style-rtl.css\";i:27;s:24:\"avatar/style-rtl.min.css\";i:28;s:17:\"button/editor.css\";i:29;s:21:\"button/editor.min.css\";i:30;s:21:\"button/editor-rtl.css\";i:31;s:25:\"button/editor-rtl.min.css\";i:32;s:18:\"buttons/editor.css\";i:33;s:22:\"buttons/editor.min.css\";i:34;s:22:\"buttons/editor-rtl.css\";i:35;s:26:\"buttons/editor-rtl.min.css\";i:36;s:17:\"buttons/style.css\";i:37;s:21:\"buttons/style.min.css\";i:38;s:21:\"buttons/style-rtl.css\";i:39;s:25:\"buttons/style-rtl.min.css\";i:40;s:16:\"button/style.css\";i:41;s:20:\"button/style.min.css\";i:42;s:20:\"button/style-rtl.css\";i:43;s:24:\"button/style-rtl.min.css\";i:44;s:18:\"calendar/style.css\";i:45;s:22:\"calendar/style.min.css\";i:46;s:22:\"calendar/style-rtl.css\";i:47;s:26:\"calendar/style-rtl.min.css\";i:48;s:21:\"categories/editor.css\";i:49;s:25:\"categories/editor.min.css\";i:50;s:25:\"categories/editor-rtl.css\";i:51;s:29:\"categories/editor-rtl.min.css\";i:52;s:20:\"categories/style.css\";i:53;s:24:\"categories/style.min.css\";i:54;s:24:\"categories/style-rtl.css\";i:55;s:28:\"categories/style-rtl.min.css\";i:56;s:15:\"code/editor.css\";i:57;s:19:\"code/editor.min.css\";i:58;s:19:\"code/editor-rtl.css\";i:59;s:23:\"code/editor-rtl.min.css\";i:60;s:14:\"code/style.css\";i:61;s:18:\"code/style.min.css\";i:62;s:18:\"code/style-rtl.css\";i:63;s:22:\"code/style-rtl.min.css\";i:64;s:14:\"code/theme.css\";i:65;s:18:\"code/theme.min.css\";i:66;s:18:\"code/theme-rtl.css\";i:67;s:22:\"code/theme-rtl.min.css\";i:68;s:18:\"columns/editor.css\";i:69;s:22:\"columns/editor.min.css\";i:70;s:22:\"columns/editor-rtl.css\";i:71;s:26:\"columns/editor-rtl.min.css\";i:72;s:17:\"columns/style.css\";i:73;s:21:\"columns/style.min.css\";i:74;s:21:\"columns/style-rtl.css\";i:75;s:25:\"columns/style-rtl.min.css\";i:76;s:29:\"comment-author-name/style.css\";i:77;s:33:\"comment-author-name/style.min.css\";i:78;s:33:\"comment-author-name/style-rtl.css\";i:79;s:37:\"comment-author-name/style-rtl.min.css\";i:80;s:25:\"comment-content/style.css\";i:81;s:29:\"comment-content/style.min.css\";i:82;s:29:\"comment-content/style-rtl.css\";i:83;s:33:\"comment-content/style-rtl.min.css\";i:84;s:22:\"comment-date/style.css\";i:85;s:26:\"comment-date/style.min.css\";i:86;s:26:\"comment-date/style-rtl.css\";i:87;s:30:\"comment-date/style-rtl.min.css\";i:88;s:27:\"comment-edit-link/style.css\";i:89;s:31:\"comment-edit-link/style.min.css\";i:90;s:31:\"comment-edit-link/style-rtl.css\";i:91;s:35:\"comment-edit-link/style-rtl.min.css\";i:92;s:28:\"comment-reply-link/style.css\";i:93;s:32:\"comment-reply-link/style.min.css\";i:94;s:32:\"comment-reply-link/style-rtl.css\";i:95;s:36:\"comment-reply-link/style-rtl.min.css\";i:96;s:19:\"comments/editor.css\";i:97;s:23:\"comments/editor.min.css\";i:98;s:23:\"comments/editor-rtl.css\";i:99;s:27:\"comments/editor-rtl.min.css\";i:100;s:30:\"comments-pagination/editor.css\";i:101;s:34:\"comments-pagination/editor.min.css\";i:102;s:34:\"comments-pagination/editor-rtl.css\";i:103;s:38:\"comments-pagination/editor-rtl.min.css\";i:104;s:38:\"comments-pagination-numbers/editor.css\";i:105;s:42:\"comments-pagination-numbers/editor.min.css\";i:106;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:107;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:108;s:29:\"comments-pagination/style.css\";i:109;s:33:\"comments-pagination/style.min.css\";i:110;s:33:\"comments-pagination/style-rtl.css\";i:111;s:37:\"comments-pagination/style-rtl.min.css\";i:112;s:18:\"comments/style.css\";i:113;s:22:\"comments/style.min.css\";i:114;s:22:\"comments/style-rtl.css\";i:115;s:26:\"comments/style-rtl.min.css\";i:116;s:25:\"comments-title/editor.css\";i:117;s:29:\"comments-title/editor.min.css\";i:118;s:29:\"comments-title/editor-rtl.css\";i:119;s:33:\"comments-title/editor-rtl.min.css\";i:120;s:26:\"comment-template/style.css\";i:121;s:30:\"comment-template/style.min.css\";i:122;s:30:\"comment-template/style-rtl.css\";i:123;s:34:\"comment-template/style-rtl.min.css\";i:124;s:16:\"cover/editor.css\";i:125;s:20:\"cover/editor.min.css\";i:126;s:20:\"cover/editor-rtl.css\";i:127;s:24:\"cover/editor-rtl.min.css\";i:128;s:15:\"cover/style.css\";i:129;s:19:\"cover/style.min.css\";i:130;s:19:\"cover/style-rtl.css\";i:131;s:23:\"cover/style-rtl.min.css\";i:132;s:18:\"details/editor.css\";i:133;s:22:\"details/editor.min.css\";i:134;s:22:\"details/editor-rtl.css\";i:135;s:26:\"details/editor-rtl.min.css\";i:136;s:17:\"details/style.css\";i:137;s:21:\"details/style.min.css\";i:138;s:21:\"details/style-rtl.css\";i:139;s:25:\"details/style-rtl.min.css\";i:140;s:16:\"embed/editor.css\";i:141;s:20:\"embed/editor.min.css\";i:142;s:20:\"embed/editor-rtl.css\";i:143;s:24:\"embed/editor-rtl.min.css\";i:144;s:15:\"embed/style.css\";i:145;s:19:\"embed/style.min.css\";i:146;s:19:\"embed/style-rtl.css\";i:147;s:23:\"embed/style-rtl.min.css\";i:148;s:15:\"embed/theme.css\";i:149;s:19:\"embed/theme.min.css\";i:150;s:19:\"embed/theme-rtl.css\";i:151;s:23:\"embed/theme-rtl.min.css\";i:152;s:15:\"file/editor.css\";i:153;s:19:\"file/editor.min.css\";i:154;s:19:\"file/editor-rtl.css\";i:155;s:23:\"file/editor-rtl.min.css\";i:156;s:14:\"file/style.css\";i:157;s:18:\"file/style.min.css\";i:158;s:18:\"file/style-rtl.css\";i:159;s:22:\"file/style-rtl.min.css\";i:160;s:19:\"footnotes/style.css\";i:161;s:23:\"footnotes/style.min.css\";i:162;s:23:\"footnotes/style-rtl.css\";i:163;s:27:\"footnotes/style-rtl.min.css\";i:164;s:19:\"freeform/editor.css\";i:165;s:23:\"freeform/editor.min.css\";i:166;s:23:\"freeform/editor-rtl.css\";i:167;s:27:\"freeform/editor-rtl.min.css\";i:168;s:18:\"gallery/editor.css\";i:169;s:22:\"gallery/editor.min.css\";i:170;s:22:\"gallery/editor-rtl.css\";i:171;s:26:\"gallery/editor-rtl.min.css\";i:172;s:17:\"gallery/style.css\";i:173;s:21:\"gallery/style.min.css\";i:174;s:21:\"gallery/style-rtl.css\";i:175;s:25:\"gallery/style-rtl.min.css\";i:176;s:17:\"gallery/theme.css\";i:177;s:21:\"gallery/theme.min.css\";i:178;s:21:\"gallery/theme-rtl.css\";i:179;s:25:\"gallery/theme-rtl.min.css\";i:180;s:16:\"group/editor.css\";i:181;s:20:\"group/editor.min.css\";i:182;s:20:\"group/editor-rtl.css\";i:183;s:24:\"group/editor-rtl.min.css\";i:184;s:15:\"group/style.css\";i:185;s:19:\"group/style.min.css\";i:186;s:19:\"group/style-rtl.css\";i:187;s:23:\"group/style-rtl.min.css\";i:188;s:15:\"group/theme.css\";i:189;s:19:\"group/theme.min.css\";i:190;s:19:\"group/theme-rtl.css\";i:191;s:23:\"group/theme-rtl.min.css\";i:192;s:17:\"heading/style.css\";i:193;s:21:\"heading/style.min.css\";i:194;s:21:\"heading/style-rtl.css\";i:195;s:25:\"heading/style-rtl.min.css\";i:196;s:15:\"html/editor.css\";i:197;s:19:\"html/editor.min.css\";i:198;s:19:\"html/editor-rtl.css\";i:199;s:23:\"html/editor-rtl.min.css\";i:200;s:16:\"image/editor.css\";i:201;s:20:\"image/editor.min.css\";i:202;s:20:\"image/editor-rtl.css\";i:203;s:24:\"image/editor-rtl.min.css\";i:204;s:15:\"image/style.css\";i:205;s:19:\"image/style.min.css\";i:206;s:19:\"image/style-rtl.css\";i:207;s:23:\"image/style-rtl.min.css\";i:208;s:15:\"image/theme.css\";i:209;s:19:\"image/theme.min.css\";i:210;s:19:\"image/theme-rtl.css\";i:211;s:23:\"image/theme-rtl.min.css\";i:212;s:25:\"latest-comments/style.css\";i:213;s:29:\"latest-comments/style.min.css\";i:214;s:29:\"latest-comments/style-rtl.css\";i:215;s:33:\"latest-comments/style-rtl.min.css\";i:216;s:23:\"latest-posts/editor.css\";i:217;s:27:\"latest-posts/editor.min.css\";i:218;s:27:\"latest-posts/editor-rtl.css\";i:219;s:31:\"latest-posts/editor-rtl.min.css\";i:220;s:22:\"latest-posts/style.css\";i:221;s:26:\"latest-posts/style.min.css\";i:222;s:26:\"latest-posts/style-rtl.css\";i:223;s:30:\"latest-posts/style-rtl.min.css\";i:224;s:14:\"list/style.css\";i:225;s:18:\"list/style.min.css\";i:226;s:18:\"list/style-rtl.css\";i:227;s:22:\"list/style-rtl.min.css\";i:228;s:18:\"loginout/style.css\";i:229;s:22:\"loginout/style.min.css\";i:230;s:22:\"loginout/style-rtl.css\";i:231;s:26:\"loginout/style-rtl.min.css\";i:232;s:21:\"media-text/editor.css\";i:233;s:25:\"media-text/editor.min.css\";i:234;s:25:\"media-text/editor-rtl.css\";i:235;s:29:\"media-text/editor-rtl.min.css\";i:236;s:20:\"media-text/style.css\";i:237;s:24:\"media-text/style.min.css\";i:238;s:24:\"media-text/style-rtl.css\";i:239;s:28:\"media-text/style-rtl.min.css\";i:240;s:15:\"more/editor.css\";i:241;s:19:\"more/editor.min.css\";i:242;s:19:\"more/editor-rtl.css\";i:243;s:23:\"more/editor-rtl.min.css\";i:244;s:21:\"navigation/editor.css\";i:245;s:25:\"navigation/editor.min.css\";i:246;s:25:\"navigation/editor-rtl.css\";i:247;s:29:\"navigation/editor-rtl.min.css\";i:248;s:26:\"navigation-link/editor.css\";i:249;s:30:\"navigation-link/editor.min.css\";i:250;s:30:\"navigation-link/editor-rtl.css\";i:251;s:34:\"navigation-link/editor-rtl.min.css\";i:252;s:25:\"navigation-link/style.css\";i:253;s:29:\"navigation-link/style.min.css\";i:254;s:29:\"navigation-link/style-rtl.css\";i:255;s:33:\"navigation-link/style-rtl.min.css\";i:256;s:20:\"navigation/style.css\";i:257;s:24:\"navigation/style.min.css\";i:258;s:24:\"navigation/style-rtl.css\";i:259;s:28:\"navigation/style-rtl.min.css\";i:260;s:29:\"navigation-submenu/editor.css\";i:261;s:33:\"navigation-submenu/editor.min.css\";i:262;s:33:\"navigation-submenu/editor-rtl.css\";i:263;s:37:\"navigation-submenu/editor-rtl.min.css\";i:264;s:19:\"nextpage/editor.css\";i:265;s:23:\"nextpage/editor.min.css\";i:266;s:23:\"nextpage/editor-rtl.css\";i:267;s:27:\"nextpage/editor-rtl.min.css\";i:268;s:20:\"page-list/editor.css\";i:269;s:24:\"page-list/editor.min.css\";i:270;s:24:\"page-list/editor-rtl.css\";i:271;s:28:\"page-list/editor-rtl.min.css\";i:272;s:19:\"page-list/style.css\";i:273;s:23:\"page-list/style.min.css\";i:274;s:23:\"page-list/style-rtl.css\";i:275;s:27:\"page-list/style-rtl.min.css\";i:276;s:20:\"paragraph/editor.css\";i:277;s:24:\"paragraph/editor.min.css\";i:278;s:24:\"paragraph/editor-rtl.css\";i:279;s:28:\"paragraph/editor-rtl.min.css\";i:280;s:19:\"paragraph/style.css\";i:281;s:23:\"paragraph/style.min.css\";i:282;s:23:\"paragraph/style-rtl.css\";i:283;s:27:\"paragraph/style-rtl.min.css\";i:284;s:31:\"post-author-biography/style.css\";i:285;s:35:\"post-author-biography/style.min.css\";i:286;s:35:\"post-author-biography/style-rtl.css\";i:287;s:39:\"post-author-biography/style-rtl.min.css\";i:288;s:22:\"post-author/editor.css\";i:289;s:26:\"post-author/editor.min.css\";i:290;s:26:\"post-author/editor-rtl.css\";i:291;s:30:\"post-author/editor-rtl.min.css\";i:292;s:26:\"post-author-name/style.css\";i:293;s:30:\"post-author-name/style.min.css\";i:294;s:30:\"post-author-name/style-rtl.css\";i:295;s:34:\"post-author-name/style-rtl.min.css\";i:296;s:21:\"post-author/style.css\";i:297;s:25:\"post-author/style.min.css\";i:298;s:25:\"post-author/style-rtl.css\";i:299;s:29:\"post-author/style-rtl.min.css\";i:300;s:29:\"post-comments-form/editor.css\";i:301;s:33:\"post-comments-form/editor.min.css\";i:302;s:33:\"post-comments-form/editor-rtl.css\";i:303;s:37:\"post-comments-form/editor-rtl.min.css\";i:304;s:28:\"post-comments-form/style.css\";i:305;s:32:\"post-comments-form/style.min.css\";i:306;s:32:\"post-comments-form/style-rtl.css\";i:307;s:36:\"post-comments-form/style-rtl.min.css\";i:308;s:22:\"post-content/style.css\";i:309;s:26:\"post-content/style.min.css\";i:310;s:26:\"post-content/style-rtl.css\";i:311;s:30:\"post-content/style-rtl.min.css\";i:312;s:19:\"post-date/style.css\";i:313;s:23:\"post-date/style.min.css\";i:314;s:23:\"post-date/style-rtl.css\";i:315;s:27:\"post-date/style-rtl.min.css\";i:316;s:23:\"post-excerpt/editor.css\";i:317;s:27:\"post-excerpt/editor.min.css\";i:318;s:27:\"post-excerpt/editor-rtl.css\";i:319;s:31:\"post-excerpt/editor-rtl.min.css\";i:320;s:22:\"post-excerpt/style.css\";i:321;s:26:\"post-excerpt/style.min.css\";i:322;s:26:\"post-excerpt/style-rtl.css\";i:323;s:30:\"post-excerpt/style-rtl.min.css\";i:324;s:30:\"post-featured-image/editor.css\";i:325;s:34:\"post-featured-image/editor.min.css\";i:326;s:34:\"post-featured-image/editor-rtl.css\";i:327;s:38:\"post-featured-image/editor-rtl.min.css\";i:328;s:29:\"post-featured-image/style.css\";i:329;s:33:\"post-featured-image/style.min.css\";i:330;s:33:\"post-featured-image/style-rtl.css\";i:331;s:37:\"post-featured-image/style-rtl.min.css\";i:332;s:30:\"post-navigation-link/style.css\";i:333;s:34:\"post-navigation-link/style.min.css\";i:334;s:34:\"post-navigation-link/style-rtl.css\";i:335;s:38:\"post-navigation-link/style-rtl.min.css\";i:336;s:23:\"post-template/style.css\";i:337;s:27:\"post-template/style.min.css\";i:338;s:27:\"post-template/style-rtl.css\";i:339;s:31:\"post-template/style-rtl.min.css\";i:340;s:20:\"post-terms/style.css\";i:341;s:24:\"post-terms/style.min.css\";i:342;s:24:\"post-terms/style-rtl.css\";i:343;s:28:\"post-terms/style-rtl.min.css\";i:344;s:20:\"post-title/style.css\";i:345;s:24:\"post-title/style.min.css\";i:346;s:24:\"post-title/style-rtl.css\";i:347;s:28:\"post-title/style-rtl.min.css\";i:348;s:22:\"preformatted/style.css\";i:349;s:26:\"preformatted/style.min.css\";i:350;s:26:\"preformatted/style-rtl.css\";i:351;s:30:\"preformatted/style-rtl.min.css\";i:352;s:20:\"pullquote/editor.css\";i:353;s:24:\"pullquote/editor.min.css\";i:354;s:24:\"pullquote/editor-rtl.css\";i:355;s:28:\"pullquote/editor-rtl.min.css\";i:356;s:19:\"pullquote/style.css\";i:357;s:23:\"pullquote/style.min.css\";i:358;s:23:\"pullquote/style-rtl.css\";i:359;s:27:\"pullquote/style-rtl.min.css\";i:360;s:19:\"pullquote/theme.css\";i:361;s:23:\"pullquote/theme.min.css\";i:362;s:23:\"pullquote/theme-rtl.css\";i:363;s:27:\"pullquote/theme-rtl.min.css\";i:364;s:16:\"query/editor.css\";i:365;s:20:\"query/editor.min.css\";i:366;s:20:\"query/editor-rtl.css\";i:367;s:24:\"query/editor-rtl.min.css\";i:368;s:27:\"query-pagination/editor.css\";i:369;s:31:\"query-pagination/editor.min.css\";i:370;s:31:\"query-pagination/editor-rtl.css\";i:371;s:35:\"query-pagination/editor-rtl.min.css\";i:372;s:35:\"query-pagination-numbers/editor.css\";i:373;s:39:\"query-pagination-numbers/editor.min.css\";i:374;s:39:\"query-pagination-numbers/editor-rtl.css\";i:375;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:376;s:26:\"query-pagination/style.css\";i:377;s:30:\"query-pagination/style.min.css\";i:378;s:30:\"query-pagination/style-rtl.css\";i:379;s:34:\"query-pagination/style-rtl.min.css\";i:380;s:21:\"query-title/style.css\";i:381;s:25:\"query-title/style.min.css\";i:382;s:25:\"query-title/style-rtl.css\";i:383;s:29:\"query-title/style-rtl.min.css\";i:384;s:21:\"query-total/style.css\";i:385;s:25:\"query-total/style.min.css\";i:386;s:25:\"query-total/style-rtl.css\";i:387;s:29:\"query-total/style-rtl.min.css\";i:388;s:15:\"quote/style.css\";i:389;s:19:\"quote/style.min.css\";i:390;s:19:\"quote/style-rtl.css\";i:391;s:23:\"quote/style-rtl.min.css\";i:392;s:15:\"quote/theme.css\";i:393;s:19:\"quote/theme.min.css\";i:394;s:19:\"quote/theme-rtl.css\";i:395;s:23:\"quote/theme-rtl.min.css\";i:396;s:19:\"read-more/style.css\";i:397;s:23:\"read-more/style.min.css\";i:398;s:23:\"read-more/style-rtl.css\";i:399;s:27:\"read-more/style-rtl.min.css\";i:400;s:14:\"rss/editor.css\";i:401;s:18:\"rss/editor.min.css\";i:402;s:18:\"rss/editor-rtl.css\";i:403;s:22:\"rss/editor-rtl.min.css\";i:404;s:13:\"rss/style.css\";i:405;s:17:\"rss/style.min.css\";i:406;s:17:\"rss/style-rtl.css\";i:407;s:21:\"rss/style-rtl.min.css\";i:408;s:17:\"search/editor.css\";i:409;s:21:\"search/editor.min.css\";i:410;s:21:\"search/editor-rtl.css\";i:411;s:25:\"search/editor-rtl.min.css\";i:412;s:16:\"search/style.css\";i:413;s:20:\"search/style.min.css\";i:414;s:20:\"search/style-rtl.css\";i:415;s:24:\"search/style-rtl.min.css\";i:416;s:16:\"search/theme.css\";i:417;s:20:\"search/theme.min.css\";i:418;s:20:\"search/theme-rtl.css\";i:419;s:24:\"search/theme-rtl.min.css\";i:420;s:20:\"separator/editor.css\";i:421;s:24:\"separator/editor.min.css\";i:422;s:24:\"separator/editor-rtl.css\";i:423;s:28:\"separator/editor-rtl.min.css\";i:424;s:19:\"separator/style.css\";i:425;s:23:\"separator/style.min.css\";i:426;s:23:\"separator/style-rtl.css\";i:427;s:27:\"separator/style-rtl.min.css\";i:428;s:19:\"separator/theme.css\";i:429;s:23:\"separator/theme.min.css\";i:430;s:23:\"separator/theme-rtl.css\";i:431;s:27:\"separator/theme-rtl.min.css\";i:432;s:20:\"shortcode/editor.css\";i:433;s:24:\"shortcode/editor.min.css\";i:434;s:24:\"shortcode/editor-rtl.css\";i:435;s:28:\"shortcode/editor-rtl.min.css\";i:436;s:20:\"site-logo/editor.css\";i:437;s:24:\"site-logo/editor.min.css\";i:438;s:24:\"site-logo/editor-rtl.css\";i:439;s:28:\"site-logo/editor-rtl.min.css\";i:440;s:19:\"site-logo/style.css\";i:441;s:23:\"site-logo/style.min.css\";i:442;s:23:\"site-logo/style-rtl.css\";i:443;s:27:\"site-logo/style-rtl.min.css\";i:444;s:23:\"site-tagline/editor.css\";i:445;s:27:\"site-tagline/editor.min.css\";i:446;s:27:\"site-tagline/editor-rtl.css\";i:447;s:31:\"site-tagline/editor-rtl.min.css\";i:448;s:22:\"site-tagline/style.css\";i:449;s:26:\"site-tagline/style.min.css\";i:450;s:26:\"site-tagline/style-rtl.css\";i:451;s:30:\"site-tagline/style-rtl.min.css\";i:452;s:21:\"site-title/editor.css\";i:453;s:25:\"site-title/editor.min.css\";i:454;s:25:\"site-title/editor-rtl.css\";i:455;s:29:\"site-title/editor-rtl.min.css\";i:456;s:20:\"site-title/style.css\";i:457;s:24:\"site-title/style.min.css\";i:458;s:24:\"site-title/style-rtl.css\";i:459;s:28:\"site-title/style-rtl.min.css\";i:460;s:22:\"social-link/editor.css\";i:461;s:26:\"social-link/editor.min.css\";i:462;s:26:\"social-link/editor-rtl.css\";i:463;s:30:\"social-link/editor-rtl.min.css\";i:464;s:23:\"social-links/editor.css\";i:465;s:27:\"social-links/editor.min.css\";i:466;s:27:\"social-links/editor-rtl.css\";i:467;s:31:\"social-links/editor-rtl.min.css\";i:468;s:22:\"social-links/style.css\";i:469;s:26:\"social-links/style.min.css\";i:470;s:26:\"social-links/style-rtl.css\";i:471;s:30:\"social-links/style-rtl.min.css\";i:472;s:17:\"spacer/editor.css\";i:473;s:21:\"spacer/editor.min.css\";i:474;s:21:\"spacer/editor-rtl.css\";i:475;s:25:\"spacer/editor-rtl.min.css\";i:476;s:16:\"spacer/style.css\";i:477;s:20:\"spacer/style.min.css\";i:478;s:20:\"spacer/style-rtl.css\";i:479;s:24:\"spacer/style-rtl.min.css\";i:480;s:16:\"table/editor.css\";i:481;s:20:\"table/editor.min.css\";i:482;s:20:\"table/editor-rtl.css\";i:483;s:24:\"table/editor-rtl.min.css\";i:484;s:15:\"table/style.css\";i:485;s:19:\"table/style.min.css\";i:486;s:19:\"table/style-rtl.css\";i:487;s:23:\"table/style-rtl.min.css\";i:488;s:15:\"table/theme.css\";i:489;s:19:\"table/theme.min.css\";i:490;s:19:\"table/theme-rtl.css\";i:491;s:23:\"table/theme-rtl.min.css\";i:492;s:20:\"tag-cloud/editor.css\";i:493;s:24:\"tag-cloud/editor.min.css\";i:494;s:24:\"tag-cloud/editor-rtl.css\";i:495;s:28:\"tag-cloud/editor-rtl.min.css\";i:496;s:19:\"tag-cloud/style.css\";i:497;s:23:\"tag-cloud/style.min.css\";i:498;s:23:\"tag-cloud/style-rtl.css\";i:499;s:27:\"tag-cloud/style-rtl.min.css\";i:500;s:24:\"template-part/editor.css\";i:501;s:28:\"template-part/editor.min.css\";i:502;s:28:\"template-part/editor-rtl.css\";i:503;s:32:\"template-part/editor-rtl.min.css\";i:504;s:23:\"template-part/theme.css\";i:505;s:27:\"template-part/theme.min.css\";i:506;s:27:\"template-part/theme-rtl.css\";i:507;s:31:\"template-part/theme-rtl.min.css\";i:508;s:26:\"term-description/style.css\";i:509;s:30:\"term-description/style.min.css\";i:510;s:30:\"term-description/style-rtl.css\";i:511;s:34:\"term-description/style-rtl.min.css\";i:512;s:23:\"text-columns/editor.css\";i:513;s:27:\"text-columns/editor.min.css\";i:514;s:27:\"text-columns/editor-rtl.css\";i:515;s:31:\"text-columns/editor-rtl.min.css\";i:516;s:22:\"text-columns/style.css\";i:517;s:26:\"text-columns/style.min.css\";i:518;s:26:\"text-columns/style-rtl.css\";i:519;s:30:\"text-columns/style-rtl.min.css\";i:520;s:15:\"verse/style.css\";i:521;s:19:\"verse/style.min.css\";i:522;s:19:\"verse/style-rtl.css\";i:523;s:23:\"verse/style-rtl.min.css\";i:524;s:16:\"video/editor.css\";i:525;s:20:\"video/editor.min.css\";i:526;s:20:\"video/editor-rtl.css\";i:527;s:24:\"video/editor-rtl.min.css\";i:528;s:15:\"video/style.css\";i:529;s:19:\"video/style.min.css\";i:530;s:19:\"video/style-rtl.css\";i:531;s:23:\"video/style-rtl.min.css\";i:532;s:15:\"video/theme.css\";i:533;s:19:\"video/theme.min.css\";i:534;s:19:\"video/theme-rtl.css\";i:535;s:23:\"video/theme-rtl.min.css\";}}', 'on'),
(125, 'recovery_keys', 'a:0:{}', 'off'),
(126, 'theme_mods_twentytwentyfive', 'a:2:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1763363923;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}}', 'off'),
(127, '_transient_wp_styles_for_blocks', 'a:2:{s:4:\"hash\";s:32:\"8c7d46a72d7d4591fc1dd9485bedb304\";s:6:\"blocks\";a:5:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}', 'on'),
(128, '_site_transient_update_core', 'O:8:\"stdClass\":4:{s:7:\"updates\";a:2:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:7:\"upgrade\";s:8:\"download\";s:57:\"https://downloads.wordpress.org/release/wordpress-6.9.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:57:\"https://downloads.wordpress.org/release/wordpress-6.9.zip\";s:10:\"no_content\";s:68:\"https://downloads.wordpress.org/release/wordpress-6.9-no-content.zip\";s:11:\"new_bundled\";s:69:\"https://downloads.wordpress.org/release/wordpress-6.9-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:3:\"6.9\";s:7:\"version\";s:3:\"6.9\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}i:1;O:8:\"stdClass\":11:{s:8:\"response\";s:10:\"autoupdate\";s:8:\"download\";s:49:\"https://downloads.w.org/release/wordpress-6.9.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:49:\"https://downloads.w.org/release/wordpress-6.9.zip\";s:10:\"no_content\";s:60:\"https://downloads.w.org/release/wordpress-6.9-no-content.zip\";s:11:\"new_bundled\";s:61:\"https://downloads.w.org/release/wordpress-6.9-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:3:\"6.9\";s:7:\"version\";s:3:\"6.9\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";s:9:\"new_files\";s:1:\"1\";}}s:12:\"last_checked\";i:1767004968;s:15:\"version_checked\";s:5:\"6.8.3\";s:12:\"translations\";a:0:{}}', 'off'),
(132, '_site_transient_update_themes', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1767004970;s:7:\"checked\";a:1:{s:16:\"familydentalcare\";s:5:\"1.0.0\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:0:{}s:12:\"translations\";a:0:{}}', 'off'),
(138, 'can_compress_scripts', '1', 'on'),
(153, 'finished_updating_comment_type', '1', 'auto'),
(154, '_site_transient_wp_plugin_dependencies_plugin_data', 'a:0:{}', 'off'),
(155, 'recently_activated', 'a:0:{}', 'off'),
(156, 'current_theme', 'familydentalcare', 'auto'),
(157, 'theme_mods_familydentalcare', 'a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:11:\"header_menu\";i:2;}s:18:\"custom_css_post_id\";i:-1;}', 'on'),
(158, 'theme_switched', '', 'auto'),
(172, 'category_children', 'a:0:{}', 'auto'),
(192, 'recovery_mode_email_last_sent', '1763371445', 'auto'),
(198, 'nav_menu_options', 'a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}', 'off'),
(217, 'WPLANG', '', 'auto'),
(218, 'new_admin_email', 'tanzilnagingar.glsica15@gmail.com', 'auto'),
(244, '_transient_health-check-site-status-result', '{\"good\":14,\"recommended\":8,\"critical\":1}', 'on'),
(321, 'acf_first_activated_version', '6.2.7', 'on'),
(322, 'acf_version', '6.2.7', 'auto'),
(328, 'wpcf7', 'a:2:{s:7:\"version\";s:5:\"6.1.3\";s:13:\"bulk_validate\";a:4:{s:9:\"timestamp\";i:1763545392;s:7:\"version\";s:5:\"6.1.3\";s:11:\"count_valid\";i:1;s:13:\"count_invalid\";i:0;}}', 'auto'),
(346, '_site_transient_timeout_wp_theme_files_patterns-3e34866459963b961830a4055e2026ad', '1767006767', 'off'),
(347, '_site_transient_wp_theme_files_patterns-3e34866459963b961830a4055e2026ad', 'a:2:{s:7:\"version\";s:5:\"1.0.0\";s:8:\"patterns\";a:0:{}}', 'off'),
(350, '_transient_timeout_acf_plugin_updates', '1767177768', 'off'),
(351, '_transient_acf_plugin_updates', 'a:5:{s:7:\"plugins\";a:1:{s:34:\"advanced-custom-fields-pro/acf.php\";a:11:{s:4:\"slug\";s:26:\"advanced-custom-fields-pro\";s:6:\"plugin\";s:34:\"advanced-custom-fields-pro/acf.php\";s:11:\"new_version\";s:7:\"6.7.0.2\";s:3:\"url\";s:36:\"https://www.advancedcustomfields.com\";s:6:\"tested\";s:3:\"6.9\";s:7:\"package\";s:0:\"\";s:5:\"icons\";a:1:{s:7:\"default\";s:64:\"https://connect.advancedcustomfields.com/assets/icon-256x256.png\";}s:7:\"banners\";a:2:{s:3:\"low\";s:66:\"https://connect.advancedcustomfields.com/assets/banner-772x250.jpg\";s:4:\"high\";s:67:\"https://connect.advancedcustomfields.com/assets/banner-1544x500.jpg\";}s:8:\"requires\";s:3:\"6.2\";s:12:\"requires_php\";s:3:\"7.4\";s:12:\"release_date\";s:8:\"20251211\";}}s:9:\"no_update\";a:0:{}s:10:\"expiration\";i:172800;s:6:\"status\";i:1;s:7:\"checked\";a:1:{s:34:\"advanced-custom-fields-pro/acf.php\";s:5:\"6.2.7\";}}', 'off'),
(352, '_site_transient_timeout_theme_roots', '1767006769', 'off'),
(353, '_site_transient_theme_roots', 'a:1:{s:16:\"familydentalcare\";s:7:\"/themes\";}', 'off');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(354, '_site_transient_update_plugins', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1767004970;s:8:\"response\";a:2:{s:36:\"contact-form-7/wp-contact-form-7.php\";O:8:\"stdClass\":13:{s:2:\"id\";s:28:\"w.org/plugins/contact-form-7\";s:4:\"slug\";s:14:\"contact-form-7\";s:6:\"plugin\";s:36:\"contact-form-7/wp-contact-form-7.php\";s:11:\"new_version\";s:5:\"6.1.4\";s:3:\"url\";s:45:\"https://wordpress.org/plugins/contact-form-7/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/plugin/contact-form-7.6.1.4.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:59:\"https://ps.w.org/contact-form-7/assets/icon.svg?rev=2339255\";s:3:\"svg\";s:59:\"https://ps.w.org/contact-form-7/assets/icon.svg?rev=2339255\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:69:\"https://ps.w.org/contact-form-7/assets/banner-1544x500.png?rev=860901\";s:2:\"1x\";s:68:\"https://ps.w.org/contact-form-7/assets/banner-772x250.png?rev=880427\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.7\";s:6:\"tested\";s:3:\"6.9\";s:12:\"requires_php\";s:3:\"7.4\";s:16:\"requires_plugins\";a:0:{}}s:34:\"advanced-custom-fields-pro/acf.php\";O:8:\"stdClass\":11:{s:4:\"slug\";s:26:\"advanced-custom-fields-pro\";s:6:\"plugin\";s:34:\"advanced-custom-fields-pro/acf.php\";s:11:\"new_version\";s:7:\"6.7.0.2\";s:3:\"url\";s:36:\"https://www.advancedcustomfields.com\";s:6:\"tested\";s:3:\"6.9\";s:7:\"package\";s:0:\"\";s:5:\"icons\";a:1:{s:7:\"default\";s:64:\"https://connect.advancedcustomfields.com/assets/icon-256x256.png\";}s:7:\"banners\";a:2:{s:3:\"low\";s:66:\"https://connect.advancedcustomfields.com/assets/banner-772x250.jpg\";s:4:\"high\";s:67:\"https://connect.advancedcustomfields.com/assets/banner-1544x500.jpg\";}s:8:\"requires\";s:3:\"6.2\";s:12:\"requires_php\";s:3:\"7.4\";s:12:\"release_date\";s:8:\"20251211\";}}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:2:{s:19:\"akismet/akismet.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:21:\"w.org/plugins/akismet\";s:4:\"slug\";s:7:\"akismet\";s:6:\"plugin\";s:19:\"akismet/akismet.php\";s:11:\"new_version\";s:3:\"5.6\";s:3:\"url\";s:38:\"https://wordpress.org/plugins/akismet/\";s:7:\"package\";s:54:\"https://downloads.wordpress.org/plugin/akismet.5.6.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:60:\"https://ps.w.org/akismet/assets/icon-256x256.png?rev=2818463\";s:2:\"1x\";s:60:\"https://ps.w.org/akismet/assets/icon-128x128.png?rev=2818463\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/akismet/assets/banner-1544x500.png?rev=2900731\";s:2:\"1x\";s:62:\"https://ps.w.org/akismet/assets/banner-772x250.png?rev=2900731\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.8\";}s:33:\"classic-editor/classic-editor.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:28:\"w.org/plugins/classic-editor\";s:4:\"slug\";s:14:\"classic-editor\";s:6:\"plugin\";s:33:\"classic-editor/classic-editor.php\";s:11:\"new_version\";s:5:\"1.6.7\";s:3:\"url\";s:45:\"https://wordpress.org/plugins/classic-editor/\";s:7:\"package\";s:63:\"https://downloads.wordpress.org/plugin/classic-editor.1.6.7.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-256x256.png?rev=1998671\";s:2:\"1x\";s:67:\"https://ps.w.org/classic-editor/assets/icon-128x128.png?rev=1998671\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:70:\"https://ps.w.org/classic-editor/assets/banner-1544x500.png?rev=1998671\";s:2:\"1x\";s:69:\"https://ps.w.org/classic-editor/assets/banner-772x250.png?rev=1998676\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.9\";}}s:7:\"checked\";a:4:{s:34:\"advanced-custom-fields-pro/acf.php\";s:5:\"6.2.7\";s:19:\"akismet/akismet.php\";s:3:\"5.6\";s:33:\"classic-editor/classic-editor.php\";s:5:\"1.6.7\";s:36:\"contact-form-7/wp-contact-form-7.php\";s:5:\"6.1.3\";}}', 'off'),
(355, '_site_transient_timeout_php_check_9dfe9c1407d8720f2aa82fbeb25ecdd3', '1767609771', 'off'),
(356, '_site_transient_php_check_9dfe9c1407d8720f2aa82fbeb25ecdd3', 'a:5:{s:19:\"recommended_version\";s:3:\"8.3\";s:15:\"minimum_version\";s:6:\"7.2.24\";s:12:\"is_supported\";b:0;s:9:\"is_secure\";b:0;s:13:\"is_acceptable\";b:0;}', 'off');

-- --------------------------------------------------------

--
-- Table structure for table `wp_postmeta`
--

CREATE TABLE `wp_postmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_postmeta`
--

INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(2, 3, '_wp_page_template', 'default'),
(7, 10, '_edit_last', '1'),
(8, 10, '_edit_lock', '1763371805:1'),
(9, 12, '_menu_item_type', 'post_type'),
(10, 12, '_menu_item_menu_item_parent', '0'),
(11, 12, '_menu_item_object_id', '10'),
(12, 12, '_menu_item_object', 'page'),
(13, 12, '_menu_item_target', ''),
(14, 12, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(15, 12, '_menu_item_xfn', ''),
(16, 12, '_menu_item_url', ''),
(17, 12, '_menu_item_orphaned', '1763364405'),
(27, 10, '_wp_page_template', 'templates/Home.php'),
(32, 17, '_wp_attached_file', '2025/11/before.jpg'),
(33, 17, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:600;s:6:\"height\";i:600;s:4:\"file\";s:18:\"2025/11/before.jpg\";s:8:\"filesize\";i:23054;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"before-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14969;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"before-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5283;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(34, 18, '_wp_attached_file', '2025/11/carousel-1.jpg'),
(35, 18, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:22:\"2025/11/carousel-1.jpg\";s:8:\"filesize\";i:105150;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"carousel-1-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:12975;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"carousel-1-1024x576.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:81500;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"carousel-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7514;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"carousel-1-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:52021;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:23:\"carousel-1-1536x864.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:149825;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(36, 19, '_wp_attached_file', '2025/11/carousel-2.jpg'),
(37, 19, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1920;s:6:\"height\";i:1080;s:4:\"file\";s:22:\"2025/11/carousel-2.jpg\";s:8:\"filesize\";i:70740;s:5:\"sizes\";a:5:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"carousel-2-300x169.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:169;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10696;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"carousel-2-1024x576.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:576;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:59369;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"carousel-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5643;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"carousel-2-768x432.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:432;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:38767;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:23:\"carousel-2-1536x864.jpg\";s:5:\"width\";i:1536;s:6:\"height\";i:864;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:106434;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(40, 21, '_wp_attached_file', '2025/11/price-2.jpg'),
(41, 21, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:300;s:4:\"file\";s:19:\"2025/11/price-2.jpg\";s:8:\"filesize\";i:14761;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"price-2-300x180.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:180;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:11577;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"price-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6393;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(44, 23, '_wp_attached_file', '2025/11/service-1.jpg'),
(45, 23, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:300;s:4:\"file\";s:21:\"2025/11/service-1.jpg\";s:8:\"filesize\";i:14556;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"service-1-300x180.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:180;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:11139;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"service-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5777;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(46, 24, '_wp_attached_file', '2025/11/service-2.jpg'),
(47, 24, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:300;s:4:\"file\";s:21:\"2025/11/service-2.jpg\";s:8:\"filesize\";i:17403;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"service-2-300x180.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:180;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13408;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"service-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7182;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(52, 27, '_wp_attached_file', '2025/11/team-1.jpg'),
(53, 27, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:450;s:4:\"file\";s:18:\"2025/11/team-1.jpg\";s:8:\"filesize\";i:17752;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"team-1-300x270.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:270;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14111;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"team-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6142;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(54, 28, '_wp_attached_file', '2025/11/team-2.jpg'),
(55, 28, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:450;s:4:\"file\";s:18:\"2025/11/team-2.jpg\";s:8:\"filesize\";i:17113;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"team-2-300x270.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:270;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13336;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"team-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5656;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(56, 29, '_wp_attached_file', '2025/11/team-3.jpg'),
(57, 29, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:450;s:4:\"file\";s:18:\"2025/11/team-3.jpg\";s:8:\"filesize\";i:19085;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"team-3-300x270.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:270;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15064;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"team-3-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6320;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(58, 30, '_wp_attached_file', '2025/11/team-4.jpg'),
(59, 30, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:450;s:4:\"file\";s:18:\"2025/11/team-4.jpg\";s:8:\"filesize\";i:18836;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"team-4-300x270.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:270;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:13537;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"team-4-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5713;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(60, 31, '_wp_attached_file', '2025/11/team-5.jpg'),
(61, 31, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:450;s:4:\"file\";s:18:\"2025/11/team-5.jpg\";s:8:\"filesize\";i:20516;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"team-5-300x270.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:270;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:14456;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"team-5-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6142;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(62, 32, '_wp_attached_file', '2025/11/testimonial-1.jpg'),
(63, 32, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:200;s:6:\"height\";i:200;s:4:\"file\";s:25:\"2025/11/testimonial-1.jpg\";s:8:\"filesize\";i:5933;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"testimonial-1-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5646;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(64, 33, '_wp_attached_file', '2025/11/testimonial-2.jpg'),
(65, 33, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:200;s:6:\"height\";i:200;s:4:\"file\";s:25:\"2025/11/testimonial-2.jpg\";s:8:\"filesize\";i:5968;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:25:\"testimonial-2-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5649;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(66, 34, '_wp_attached_file', '2025/11/slidertwo.jpg'),
(67, 34, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:570;s:4:\"file\";s:21:\"2025/11/slidertwo.jpg\";s:8:\"filesize\";i:76372;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"slidertwo-300x143.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:143;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:9038;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"slidertwo-1024x486.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:486;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:53440;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"slidertwo-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5391;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"slidertwo-768x365.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:365;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:35015;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(68, 35, '_wp_attached_file', '2025/11/sliderone.jpg'),
(69, 35, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:570;s:4:\"file\";s:21:\"2025/11/sliderone.jpg\";s:8:\"filesize\";i:67830;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:21:\"sliderone-300x143.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:143;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:7569;}s:5:\"large\";a:5:{s:4:\"file\";s:22:\"sliderone-1024x486.jpg\";s:5:\"width\";i:1024;s:6:\"height\";i:486;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:40633;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:21:\"sliderone-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4405;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:21:\"sliderone-768x365.jpg\";s:5:\"width\";i:768;s:6:\"height\";i:365;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:26898;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(70, 36, '_wp_attached_file', '2025/11/banner3.png'),
(71, 36, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:4:\"file\";s:19:\"2025/11/banner3.png\";s:8:\"filesize\";i:2366224;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"banner3-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:96134;}s:5:\"large\";a:5:{s:4:\"file\";s:20:\"banner3-1024x683.png\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1065450;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"banner3-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:40254;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"banner3-768x512.png\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:631091;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(72, 37, '_wp_attached_file', '2025/11/banner4.png'),
(73, 37, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:4:\"file\";s:19:\"2025/11/banner4.png\";s:8:\"filesize\";i:2435253;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"banner4-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:91802;}s:5:\"large\";a:5:{s:4:\"file\";s:20:\"banner4-1024x683.png\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:1085478;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"banner4-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:36636;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"banner4-768x512.png\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:636914;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(92, 40, '_menu_item_type', 'post_type'),
(93, 40, '_menu_item_menu_item_parent', '0'),
(94, 40, '_menu_item_object_id', '10'),
(95, 40, '_menu_item_object', 'page'),
(96, 40, '_menu_item_target', ''),
(97, 40, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(98, 40, '_menu_item_xfn', ''),
(99, 40, '_menu_item_url', ''),
(101, 41, '_menu_item_type', 'custom'),
(102, 41, '_menu_item_menu_item_parent', '0'),
(103, 41, '_menu_item_object_id', '41'),
(104, 41, '_menu_item_object', 'custom'),
(105, 41, '_menu_item_target', ''),
(106, 41, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(107, 41, '_menu_item_xfn', ''),
(108, 41, '_menu_item_url', '#'),
(110, 42, '_menu_item_type', 'custom'),
(111, 42, '_menu_item_menu_item_parent', '0'),
(112, 42, '_menu_item_object_id', '42'),
(113, 42, '_menu_item_object', 'custom'),
(114, 42, '_menu_item_target', ''),
(115, 42, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(116, 42, '_menu_item_xfn', ''),
(117, 42, '_menu_item_url', '#'),
(119, 43, '_menu_item_type', 'custom'),
(120, 43, '_menu_item_menu_item_parent', '41'),
(121, 43, '_menu_item_object_id', '43'),
(122, 43, '_menu_item_object', 'custom'),
(123, 43, '_menu_item_target', ''),
(124, 43, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(125, 43, '_menu_item_xfn', ''),
(126, 43, '_menu_item_url', 'http://192.168.0.18/FamilyDentalCare/insurance-verification-ev/'),
(128, 44, '_menu_item_type', 'custom'),
(129, 44, '_menu_item_menu_item_parent', '41'),
(130, 44, '_menu_item_object_id', '44'),
(131, 44, '_menu_item_object', 'custom'),
(132, 44, '_menu_item_target', ''),
(133, 44, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(134, 44, '_menu_item_xfn', ''),
(135, 44, '_menu_item_url', 'http://192.168.0.18/FamilyDentalCare/ar-claims-follow-up/'),
(137, 45, '_menu_item_type', 'custom'),
(138, 45, '_menu_item_menu_item_parent', '41'),
(139, 45, '_menu_item_object_id', '45'),
(140, 45, '_menu_item_object', 'custom'),
(141, 45, '_menu_item_target', ''),
(142, 45, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(143, 45, '_menu_item_xfn', ''),
(144, 45, '_menu_item_url', '#'),
(146, 46, '_menu_item_type', 'custom'),
(147, 46, '_menu_item_menu_item_parent', '42'),
(148, 46, '_menu_item_object_id', '46'),
(149, 46, '_menu_item_object', 'custom'),
(150, 46, '_menu_item_target', ''),
(151, 46, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(152, 46, '_menu_item_xfn', ''),
(153, 46, '_menu_item_url', '#'),
(155, 47, '_menu_item_type', 'custom'),
(156, 47, '_menu_item_menu_item_parent', '42'),
(157, 47, '_menu_item_object_id', '47'),
(158, 47, '_menu_item_object', 'custom'),
(159, 47, '_menu_item_target', ''),
(160, 47, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(161, 47, '_menu_item_xfn', ''),
(162, 47, '_menu_item_url', '#'),
(164, 48, '_menu_item_type', 'custom'),
(165, 48, '_menu_item_menu_item_parent', '42'),
(166, 48, '_menu_item_object_id', '48'),
(167, 48, '_menu_item_object', 'custom'),
(168, 48, '_menu_item_target', ''),
(169, 48, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(170, 48, '_menu_item_xfn', ''),
(171, 48, '_menu_item_url', '#'),
(173, 49, '_menu_item_type', 'custom'),
(174, 49, '_menu_item_menu_item_parent', '42'),
(175, 49, '_menu_item_object_id', '49'),
(176, 49, '_menu_item_object', 'custom'),
(177, 49, '_menu_item_target', ''),
(178, 49, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(179, 49, '_menu_item_xfn', ''),
(180, 49, '_menu_item_url', '#'),
(182, 50, '_wp_attached_file', '2025/11/aboutnew.png'),
(183, 50, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:870;s:6:\"height\";i:581;s:4:\"file\";s:20:\"2025/11/aboutnew.png\";s:8:\"filesize\";i:418694;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:20:\"aboutnew-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:82836;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:20:\"aboutnew-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:35581;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:20:\"aboutnew-768x513.png\";s:5:\"width\";i:768;s:6:\"height\";i:513;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:404206;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(184, 51, '_wp_attached_file', '2025/11/person.jpeg'),
(185, 51, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:225;s:6:\"height\";i:225;s:4:\"file\";s:19:\"2025/11/person.jpeg\";s:8:\"filesize\";i:7975;s:5:\"sizes\";a:1:{s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"person-150x150.jpeg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:6699;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(186, 52, '_wp_attached_file', '2025/11/logonew.png'),
(187, 52, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:4:\"file\";s:19:\"2025/11/logonew.png\";s:8:\"filesize\";i:906676;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:19:\"logonew-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:15814;}s:5:\"large\";a:5:{s:4:\"file\";s:20:\"logonew-1024x683.png\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:452038;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:19:\"logonew-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:5795;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:19:\"logonew-768x512.png\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:330382;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(188, 53, '_wp_attached_file', '2025/11/footerlogo.png'),
(189, 53, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1536;s:6:\"height\";i:1024;s:4:\"file\";s:22:\"2025/11/footerlogo.png\";s:8:\"filesize\";i:2098522;s:5:\"sizes\";a:4:{s:6:\"medium\";a:5:{s:4:\"file\";s:22:\"footerlogo-300x200.png\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:17181;}s:5:\"large\";a:5:{s:4:\"file\";s:23:\"footerlogo-1024x683.png\";s:5:\"width\";i:1024;s:6:\"height\";i:683;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:83921;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:22:\"footerlogo-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:10698;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:22:\"footerlogo-768x512.png\";s:5:\"width\";i:768;s:6:\"height\";i:512;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:50592;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(190, 54, '_wp_attached_file', '2025/11/persontrasnparent.png'),
(191, 54, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:4:\"file\";s:29:\"2025/11/persontrasnparent.png\";s:8:\"filesize\";i:1743523;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:29:\"persontrasnparent-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:72741;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:29:\"persontrasnparent-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22726;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:29:\"persontrasnparent-768x768.png\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:455859;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(192, 55, '_menu_item_type', 'custom'),
(193, 55, '_menu_item_menu_item_parent', '0'),
(194, 55, '_menu_item_object_id', '55'),
(195, 55, '_menu_item_object', 'custom'),
(196, 55, '_menu_item_target', ''),
(197, 55, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(198, 55, '_menu_item_xfn', ''),
(199, 55, '_menu_item_url', 'http://192.168.0.18/FamilyDentalCare/contact/'),
(201, 40, '_wp_old_date', '2025-11-17'),
(202, 41, '_wp_old_date', '2025-11-17'),
(203, 43, '_wp_old_date', '2025-11-17'),
(204, 44, '_wp_old_date', '2025-11-17'),
(205, 45, '_wp_old_date', '2025-11-17'),
(206, 42, '_wp_old_date', '2025-11-17'),
(207, 46, '_wp_old_date', '2025-11-17'),
(208, 47, '_wp_old_date', '2025-11-17'),
(209, 48, '_wp_old_date', '2025-11-17'),
(210, 49, '_wp_old_date', '2025-11-17'),
(211, 56, '_edit_last', '1'),
(212, 56, '_edit_lock', '1763469880:1'),
(213, 56, '_wp_page_template', 'templates/Insurance.php'),
(214, 1, '_edit_lock', '1763540914:1'),
(217, 59, '_edit_last', '1'),
(218, 59, '_edit_lock', '1763553079:1'),
(219, 68, '_form', '<label> Your name\n    [text* your-name autocomplete:name] </label>\n\n<label> Your email\n    [email* your-email autocomplete:email] </label>\n\n<label> Subject\n    [text* your-subject] </label>\n\n<label> Your message (optional)\n    [textarea your-message] </label>\n\n[submit \"Submit\"]'),
(220, 68, '_mail', 'a:8:{s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:38:\"[_site_title] <wordpress@192.168.0.18>\";s:4:\"body\";s:191:\"From: [your-name] [your-email]\nSubject: [your-subject]\n\nMessage Body:\n[your-message]\n\n-- \nThis is a notification that a contact form was submitted on your website ([_site_title] [_site_url]).\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";i:0;s:13:\"exclude_blank\";i:0;}'),
(221, 68, '_mail_2', 'a:9:{s:6:\"active\";b:0;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:38:\"[_site_title] <wordpress@192.168.0.18>\";s:4:\"body\";s:220:\"Message Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\";s:9:\"recipient\";s:12:\"[your-email]\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";i:0;s:13:\"exclude_blank\";i:0;}'),
(222, 68, '_messages', 'a:12:{s:12:\"mail_sent_ok\";s:45:\"Thank you for your message. It has been sent.\";s:12:\"mail_sent_ng\";s:71:\"There was an error trying to send your message. Please try again later.\";s:16:\"validation_error\";s:61:\"One or more fields have an error. Please check and try again.\";s:4:\"spam\";s:71:\"There was an error trying to send your message. Please try again later.\";s:12:\"accept_terms\";s:69:\"You must accept the terms and conditions before sending your message.\";s:16:\"invalid_required\";s:27:\"Please fill out this field.\";s:16:\"invalid_too_long\";s:32:\"This field has a too long input.\";s:17:\"invalid_too_short\";s:33:\"This field has a too short input.\";s:13:\"upload_failed\";s:46:\"There was an unknown error uploading the file.\";s:24:\"upload_file_type_invalid\";s:49:\"You are not allowed to upload files of this type.\";s:21:\"upload_file_too_large\";s:31:\"The uploaded file is too large.\";s:23:\"upload_failed_php_error\";s:38:\"There was an error uploading the file.\";}'),
(223, 68, '_additional_settings', ''),
(224, 68, '_locale', 'en_US'),
(225, 68, '_hash', '516cc6398231a736cfa658b403d9516db611472eeef515aacf233e4a10c2b4ec'),
(226, 69, '_form', '<div class=\"contact-form\">\n<div class=\"row gy-4\">\n    <div class=\"col-md-6\">\n        <label for=\"name-field\" class=\"pb-2\">First Name</label>\n        [text* your-firstname autocomplete:name id:name-field class:form-control]\n    </div>\n\n    <div class=\"col-md-6\">\n        <label for=\"name-field\" class=\"pb-2\">Last Name</label>\n        [text* your-lastname autocomplete:name id:name-field class:form-control]\n    </div>\n\n    <div class=\"col-md-12\">\n        <label for=\"email-field\" class=\"pb-2\">Your Email</label>\n        [email* your-email autocomplete:email id:email-field class:form-control]\n\n    </div>\n    <div class=\"col-md-12\">\n        <label for=\"message-field\" class=\"pb-2\">Message</label>\n        [textarea your-message class:form-control id:message-field rows:10]\n    </div>\n   <div class=\"col-md-12\">\n        [submit class:submit-btn \"Send\"]\n    </div>\n  \n</div>\n</div>'),
(227, 69, '_mail', 'a:9:{s:6:\"active\";b:1;s:7:\"subject\";s:30:\"[_site_title] \"[your-subject]\"\";s:6:\"sender\";s:49:\"[_site_title] <tanzilnagingar.glsica15@gmail.com>\";s:9:\"recipient\";s:19:\"[_site_admin_email]\";s:4:\"body\";s:173:\"You have received a new message from your website contact form.\n\nHere are the details:\n\nName: [your-name]\nEmail: [your-email]\nSubject: [your-subject]\nMessage: [your-message]\";s:18:\"additional_headers\";s:22:\"Reply-To: [your-email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:1;s:13:\"exclude_blank\";b:1;}'),
(228, 69, '_mail_2', 'a:9:{s:6:\"active\";b:1;s:7:\"subject\";s:13:\"[_site_title]\";s:6:\"sender\";s:48:\"Your website <tanzilnagingar.glsica15@gmail.com>\";s:9:\"recipient\";s:12:\"[your-email]\";s:4:\"body\";s:117:\"Thank you for contacting us.\n\nwe appreciate that you\'ve taken the time to write us. \nWe`ll get back to you very soon.\";s:18:\"additional_headers\";s:29:\"Reply-To: [_site_admin_email]\";s:11:\"attachments\";s:0:\"\";s:8:\"use_html\";b:1;s:13:\"exclude_blank\";b:1;}'),
(229, 69, '_messages', 'a:22:{s:12:\"mail_sent_ok\";s:45:\"Thank you for your message. It has been sent.\";s:12:\"mail_sent_ng\";s:71:\"There was an error trying to send your message. Please try again later.\";s:16:\"validation_error\";s:61:\"One or more fields have an error. Please check and try again.\";s:4:\"spam\";s:71:\"There was an error trying to send your message. Please try again later.\";s:12:\"accept_terms\";s:69:\"You must accept the terms and conditions before sending your message.\";s:16:\"invalid_required\";s:27:\"Please fill out this field.\";s:16:\"invalid_too_long\";s:32:\"This field has a too long input.\";s:17:\"invalid_too_short\";s:33:\"This field has a too short input.\";s:13:\"upload_failed\";s:46:\"There was an unknown error uploading the file.\";s:24:\"upload_file_type_invalid\";s:49:\"You are not allowed to upload files of this type.\";s:21:\"upload_file_too_large\";s:31:\"The uploaded file is too large.\";s:23:\"upload_failed_php_error\";s:38:\"There was an error uploading the file.\";s:12:\"invalid_date\";s:41:\"Please enter a date in YYYY-MM-DD format.\";s:14:\"date_too_early\";s:32:\"This field has a too early date.\";s:13:\"date_too_late\";s:31:\"This field has a too late date.\";s:14:\"invalid_number\";s:22:\"Please enter a number.\";s:16:\"number_too_small\";s:34:\"This field has a too small number.\";s:16:\"number_too_large\";s:34:\"This field has a too large number.\";s:23:\"quiz_answer_not_correct\";s:36:\"The answer to the quiz is incorrect.\";s:13:\"invalid_email\";s:30:\"Please enter an email address.\";s:11:\"invalid_url\";s:19:\"Please enter a URL.\";s:11:\"invalid_tel\";s:32:\"Please enter a telephone number.\";}'),
(230, 69, '_additional_settings', ''),
(231, 69, '_locale', 'en_US'),
(232, 69, '_hash', '9b7c1213daf6901ff9670b6b4e632b705e32ceb7b776a084d0efd3402382e790'),
(233, 69, '_config_validation', 'a:1:{s:16:\"mail_2.recipient\";a:1:{i:0;a:2:{s:4:\"code\";s:31:\"unsafe_email_without_protection\";s:4:\"args\";a:3:{s:7:\"message\";s:58:\"Unsafe email config is used without sufficient protection.\";s:6:\"params\";a:0:{}s:4:\"link\";s:77:\"https://contactform7.com/configuration-errors/unsafe-email-without-protection\";}}}}'),
(234, 70, '_edit_last', '1'),
(235, 70, '_edit_lock', '1763555416:1'),
(236, 70, '_wp_page_template', 'templates/contact.php'),
(237, 70, 'contact_title', 'Contact Form'),
(238, 70, '_contact_title', 'field_691d8ebb49d1e'),
(239, 70, 'contact_description', 'Proin eu ante vel mauris molestie dignissim non eget nunc. Integer ac massa orci. Suspendisse vulputate semper nunc eget rhoncus.'),
(240, 70, '_contact_description', 'field_691d8eda49d1f'),
(241, 70, 'left_title', 'Get in touch'),
(242, 70, '_left_title', 'field_691d8ee849d20'),
(243, 70, 'left_description', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut id leo tempor, congue justo at, lobortis orci.'),
(244, 70, '_left_description', 'field_691d8f0749d21'),
(245, 70, 'address', '123 Fifth Avenue, New York, NY 10160'),
(246, 70, '_address', 'field_691d8f1349d22'),
(247, 70, 'email', 'contact@info.com'),
(248, 70, '_email', 'field_691d8f2049d23'),
(249, 70, 'phone_number', '9856239636'),
(250, 70, '_phone_number', 'field_691d8f2d49d24'),
(251, 70, 'contact_form_shortcode', '[contact-form-7 id=\"9b7c121\" title=\"Contact\"]'),
(252, 70, '_contact_form_shortcode', 'field_691d8f3e49d25'),
(253, 72, 'contact_title', 'Contact Form'),
(254, 72, '_contact_title', 'field_691d8ebb49d1e'),
(255, 72, 'contact_description', 'Proin eu ante vel mauris molestie dignissim non eget nunc. Integer ac massa orci. Suspendisse vulputate semper nunc eget rhoncus.'),
(256, 72, '_contact_description', 'field_691d8eda49d1f'),
(257, 72, 'left_title', 'Get in touch'),
(258, 72, '_left_title', 'field_691d8ee849d20'),
(259, 72, 'left_description', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut id leo tempor, congue justo at, lobortis orci.'),
(260, 72, '_left_description', 'field_691d8f0749d21'),
(261, 72, 'address', '123 Fifth Avenue, New York, NY 10160'),
(262, 72, '_address', 'field_691d8f1349d22'),
(263, 72, 'email', 'contact@info.com'),
(264, 72, '_email', 'field_691d8f2049d23'),
(265, 72, 'phone_number', '9856239636'),
(266, 72, '_phone_number', 'field_691d8f2d49d24'),
(267, 72, 'contact_form_shortcode', '[contact-form-7 id=\"9b7c121\" title=\"Contact\"]'),
(268, 72, '_contact_form_shortcode', 'field_691d8f3e49d25'),
(269, 40, '_wp_old_date', '2025-11-18'),
(270, 41, '_wp_old_date', '2025-11-18'),
(271, 43, '_wp_old_date', '2025-11-18'),
(272, 44, '_wp_old_date', '2025-11-18'),
(273, 45, '_wp_old_date', '2025-11-18'),
(274, 42, '_wp_old_date', '2025-11-18'),
(275, 46, '_wp_old_date', '2025-11-18'),
(276, 47, '_wp_old_date', '2025-11-18'),
(277, 48, '_wp_old_date', '2025-11-18'),
(278, 49, '_wp_old_date', '2025-11-18'),
(279, 55, '_wp_old_date', '2025-11-18'),
(283, 74, '_edit_last', '1'),
(284, 74, '_edit_lock', '1763549296:1'),
(285, 74, '_wp_page_template', 'templates/arclaims.php');

-- --------------------------------------------------------

--
-- Table structure for table `wp_posts`
--

CREATE TABLE `wp_posts` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `post_author` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `guid` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int(11) NOT NULL DEFAULT 0,
  `post_type` varchar(20) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_posts`
--

INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2025-11-17 07:14:27', '2025-11-17 07:14:27', '<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->', 'Hello world!', '', 'publish', 'open', 'open', '', 'hello-world', '', '', '2025-11-17 07:14:27', '2025-11-17 07:14:27', '', 0, 'http://localhost/FamilyDentalCare/?p=1', 0, 'post', '', 1),
(3, 1, '2025-11-17 07:14:27', '2025-11-17 07:14:27', '<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we are</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Our website address is: http://localhost/FamilyDentalCare.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Comments</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>When visitors leave comments on the site we collect the data shown in the comments form, and also the visitor&#8217;s IP address and browser user agent string to help spam detection.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>An anonymized string created from your email address (also called a hash) may be provided to the Gravatar service to see if you are using it. The Gravatar service privacy policy is available here: https://automattic.com/privacy/. After approval of your comment, your profile picture is visible to the public in the context of your comment.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Media</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you upload images to the website, you should avoid uploading images with embedded location data (EXIF GPS) included. Visitors to the website can download and extract any location data from images on the website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Cookies</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment on our site you may opt-in to saving your name, email address and website in cookies. These are for your convenience so that you do not have to fill in your details again when you leave another comment. These cookies will last for one year.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you visit our login page, we will set a temporary cookie to determine if your browser accepts cookies. This cookie contains no personal data and is discarded when you close your browser.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>When you log in, we will also set up several cookies to save your login information and your screen display choices. Login cookies last for two days, and screen options cookies last for a year. If you select &quot;Remember Me&quot;, your login will persist for two weeks. If you log out of your account, the login cookies will be removed.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>If you edit or publish an article, an additional cookie will be saved in your browser. This cookie includes no personal data and simply indicates the post ID of the article you just edited. It expires after 1 day.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Embedded content from other websites</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Articles on this site may include embedded content (e.g. videos, images, articles, etc.). Embedded content from other websites behaves in the exact same way as if the visitor has visited the other website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>These websites may collect data about you, use cookies, embed additional third-party tracking, and monitor your interaction with that embedded content, including tracking your interaction with the embedded content if you have an account and are logged in to that website.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Who we share your data with</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you request a password reset, your IP address will be included in the reset email.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">How long we retain your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you leave a comment, the comment and its metadata are retained indefinitely. This is so we can recognize and approve any follow-up comments automatically instead of holding them in a moderation queue.</p>\n<!-- /wp:paragraph -->\n<!-- wp:paragraph -->\n<p>For users that register on our website (if any), we also store the personal information they provide in their user profile. All users can see, edit, or delete their personal information at any time (except they cannot change their username). Website administrators can also see and edit that information.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">What rights you have over your data</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>If you have an account on this site, or have left comments, you can request to receive an exported file of the personal data we hold about you, including any data you have provided to us. You can also request that we erase any personal data we hold about you. This does not include any data we are obliged to keep for administrative, legal, or security purposes.</p>\n<!-- /wp:paragraph -->\n<!-- wp:heading -->\n<h2 class=\"wp-block-heading\">Where your data is sent</h2>\n<!-- /wp:heading -->\n<!-- wp:paragraph -->\n<p><strong class=\"privacy-policy-tutorial\">Suggested text: </strong>Visitor comments may be checked through an automated spam detection service.</p>\n<!-- /wp:paragraph -->\n', 'Privacy Policy', '', 'draft', 'closed', 'open', '', 'privacy-policy', '', '', '2025-11-17 07:14:27', '2025-11-17 07:14:27', '', 0, 'http://localhost/FamilyDentalCare/?page_id=3', 0, 'page', '', 0),
(4, 0, '2025-11-17 07:14:28', '2025-11-17 07:14:28', '<!-- wp:page-list /-->', 'Navigation', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2025-11-17 07:14:28', '2025-11-17 07:14:28', '', 0, 'http://localhost/FamilyDentalCare/index.php/2025/11/17/navigation/', 0, 'wp_navigation', '', 0),
(10, 1, '2025-11-17 07:26:18', '2025-11-17 07:26:18', '', 'Home', '', 'publish', 'closed', 'closed', '', 'home', '', '', '2025-11-17 07:32:16', '2025-11-17 07:32:16', '', 0, 'http://localhost/FamilyDentalCare/?page_id=10', 0, 'page', '', 0),
(11, 1, '2025-11-17 07:26:18', '2025-11-17 07:26:18', '', 'Home', '', 'inherit', 'closed', 'closed', '', '10-revision-v1', '', '', '2025-11-17 07:26:18', '2025-11-17 07:26:18', '', 10, 'http://localhost/FamilyDentalCare/?p=11', 0, 'revision', '', 0),
(12, 1, '2025-11-17 07:26:44', '0000-00-00 00:00:00', ' ', '', '', 'draft', 'closed', 'closed', '', '', '', '', '2025-11-17 07:26:44', '0000-00-00 00:00:00', '', 0, 'http://localhost/FamilyDentalCare/?p=12', 1, 'nav_menu_item', '', 0),
(17, 1, '2025-11-17 07:39:39', '2025-11-17 07:39:39', '', 'before', '', 'inherit', 'open', 'closed', '', 'before', '', '', '2025-11-17 07:39:39', '2025-11-17 07:39:39', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/before.jpg', 0, 'attachment', 'image/jpeg', 0),
(18, 1, '2025-11-17 07:39:39', '2025-11-17 07:39:39', '', 'carousel-1', '', 'inherit', 'open', 'closed', '', 'carousel-1', '', '', '2025-11-17 07:39:39', '2025-11-17 07:39:39', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/carousel-1.jpg', 0, 'attachment', 'image/jpeg', 0),
(19, 1, '2025-11-17 07:39:40', '2025-11-17 07:39:40', '', 'carousel-2', '', 'inherit', 'open', 'closed', '', 'carousel-2', '', '', '2025-11-17 07:39:40', '2025-11-17 07:39:40', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/carousel-2.jpg', 0, 'attachment', 'image/jpeg', 0),
(21, 1, '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 'price-2', '', 'inherit', 'open', 'closed', '', 'price-2', '', '', '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/price-2.jpg', 0, 'attachment', 'image/jpeg', 0),
(23, 1, '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 'service-1', '', 'inherit', 'open', 'closed', '', 'service-1', '', '', '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/service-1.jpg', 0, 'attachment', 'image/jpeg', 0),
(24, 1, '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 'service-2', '', 'inherit', 'open', 'closed', '', 'service-2', '', '', '2025-11-17 07:39:41', '2025-11-17 07:39:41', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/service-2.jpg', 0, 'attachment', 'image/jpeg', 0),
(27, 1, '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 'team-1', '', 'inherit', 'open', 'closed', '', 'team-1', '', '', '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/team-1.jpg', 0, 'attachment', 'image/jpeg', 0),
(28, 1, '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 'team-2', '', 'inherit', 'open', 'closed', '', 'team-2', '', '', '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/team-2.jpg', 0, 'attachment', 'image/jpeg', 0),
(29, 1, '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 'team-3', '', 'inherit', 'open', 'closed', '', 'team-3', '', '', '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/team-3.jpg', 0, 'attachment', 'image/jpeg', 0),
(30, 1, '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 'team-4', '', 'inherit', 'open', 'closed', '', 'team-4', '', '', '2025-11-17 07:39:42', '2025-11-17 07:39:42', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/team-4.jpg', 0, 'attachment', 'image/jpeg', 0),
(31, 1, '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 'team-5', '', 'inherit', 'open', 'closed', '', 'team-5', '', '', '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/team-5.jpg', 0, 'attachment', 'image/jpeg', 0),
(32, 1, '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 'testimonial-1', '', 'inherit', 'open', 'closed', '', 'testimonial-1', '', '', '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/testimonial-1.jpg', 0, 'attachment', 'image/jpeg', 0),
(33, 1, '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 'testimonial-2', '', 'inherit', 'open', 'closed', '', 'testimonial-2', '', '', '2025-11-17 07:39:43', '2025-11-17 07:39:43', '', 0, 'http://localhost/FamilyDentalCare/wp-content/uploads/2025/11/testimonial-2.jpg', 0, 'attachment', 'image/jpeg', 0),
(34, 1, '2025-11-17 09:32:34', '2025-11-17 09:32:34', '', 'slidertwo', '', 'inherit', 'open', 'closed', '', 'slidertwo', '', '', '2025-11-17 09:32:34', '2025-11-17 09:32:34', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/slidertwo.jpg', 0, 'attachment', 'image/jpeg', 0),
(35, 1, '2025-11-17 09:32:34', '2025-11-17 09:32:34', '', 'sliderone', '', 'inherit', 'open', 'closed', '', 'sliderone', '', '', '2025-11-17 09:32:34', '2025-11-17 09:32:34', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/sliderone.jpg', 0, 'attachment', 'image/jpeg', 0),
(36, 1, '2025-11-17 09:54:41', '2025-11-17 09:54:41', '', 'banner3', '', 'inherit', 'open', 'closed', '', 'banner3', '', '', '2025-11-17 09:54:41', '2025-11-17 09:54:41', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/banner3.png', 0, 'attachment', 'image/png', 0),
(37, 1, '2025-11-17 10:14:05', '2025-11-17 10:14:05', '', 'banner4', '', 'inherit', 'open', 'closed', '', 'banner4', '', '', '2025-11-17 10:14:05', '2025-11-17 10:14:05', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/banner4.png', 0, 'attachment', 'image/png', 0),
(40, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', ' ', '', '', 'publish', 'closed', 'closed', '', '40', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=40', 1, 'nav_menu_item', '', 0),
(41, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'What we do', '', 'publish', 'closed', 'closed', '', 'what-we-do', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=41', 2, 'nav_menu_item', '', 0),
(42, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Who we serve', '', 'publish', 'closed', 'closed', '', 'who-we-serve', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=42', 6, 'nav_menu_item', '', 0),
(43, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Insurance verification EV', '', 'publish', 'closed', 'closed', '', 'insurance-verification-ev', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=43', 3, 'nav_menu_item', '', 0),
(44, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'AR Claims follow up', '', 'publish', 'closed', 'closed', '', 'ar-claims-follow-up', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=44', 4, 'nav_menu_item', '', 0),
(45, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Claims Submissions', '', 'publish', 'closed', 'closed', '', 'claims-submissions', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=45', 5, 'nav_menu_item', '', 0),
(46, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'General Dentistry', '', 'publish', 'closed', 'closed', '', 'general-dentistry', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=46', 7, 'nav_menu_item', '', 0),
(47, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Ortho', '', 'publish', 'closed', 'closed', '', 'ortho', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=47', 8, 'nav_menu_item', '', 0),
(48, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Endo & perio', '', 'publish', 'closed', 'closed', '', 'endo-perio', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=48', 9, 'nav_menu_item', '', 0),
(49, 1, '2025-11-19 10:51:00', '2025-11-17 10:52:48', '', 'Pediatric dentistry', '', 'publish', 'closed', 'closed', '', 'pediatric-dentistry', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=49', 10, 'nav_menu_item', '', 0),
(50, 1, '2025-11-17 12:09:02', '2025-11-17 12:09:02', '', 'aboutnew', '', 'inherit', 'open', 'closed', '', 'aboutnew', '', '', '2025-11-17 12:09:02', '2025-11-17 12:09:02', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/aboutnew.png', 0, 'attachment', 'image/png', 0),
(51, 1, '2025-11-18 07:36:00', '2025-11-18 07:36:00', '', 'person', '', 'inherit', 'open', 'closed', '', 'person', '', '', '2025-11-18 07:36:00', '2025-11-18 07:36:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/person.jpeg', 0, 'attachment', 'image/jpeg', 0),
(52, 1, '2025-11-18 09:10:43', '2025-11-18 09:10:43', '', 'logonew', '', 'inherit', 'open', 'closed', '', 'logonew', '', '', '2025-11-18 09:10:43', '2025-11-18 09:10:43', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/logonew.png', 0, 'attachment', 'image/png', 0),
(53, 1, '2025-11-18 09:25:06', '2025-11-18 09:25:06', '', 'footerlogo', '', 'inherit', 'open', 'closed', '', 'footerlogo', '', '', '2025-11-18 09:25:06', '2025-11-18 09:25:06', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/footerlogo.png', 0, 'attachment', 'image/png', 0),
(54, 1, '2025-11-18 09:49:36', '2025-11-18 09:49:36', '', 'persontrasnparent', '', 'inherit', 'open', 'closed', '', 'persontrasnparent', '', '', '2025-11-18 09:49:36', '2025-11-18 09:49:36', '', 0, 'http://192.168.0.18/FamilyDentalCare/wp-content/uploads/2025/11/persontrasnparent.png', 0, 'attachment', 'image/png', 0),
(55, 1, '2025-11-19 10:51:00', '2025-11-18 10:05:32', '', 'Contact', '', 'publish', 'closed', 'closed', '', 'contact', '', '', '2025-11-19 10:51:00', '2025-11-19 10:51:00', '', 0, 'http://192.168.0.18/FamilyDentalCare/?p=55', 11, 'nav_menu_item', '', 0),
(56, 1, '2025-11-18 12:19:10', '2025-11-18 12:19:10', '', 'Insurance verification EV', '', 'publish', 'closed', 'closed', '', 'insurance-verification-ev', '', '', '2025-11-18 12:19:10', '2025-11-18 12:19:10', '', 0, 'http://192.168.0.18/FamilyDentalCare/?page_id=56', 0, 'page', '', 0),
(57, 1, '2025-11-18 12:19:10', '2025-11-18 12:19:10', '', 'Insurance verification EV', '', 'inherit', 'closed', 'closed', '', '56-revision-v1', '', '', '2025-11-18 12:19:10', '2025-11-18 12:19:10', '', 56, 'http://192.168.0.18/FamilyDentalCare/?p=57', 0, 'revision', '', 0),
(59, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:21:\"templates/contact.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Contact', 'contact', 'publish', 'closed', 'closed', '', 'group_691d8ebb7e6a4', '', '', '2025-11-19 09:46:06', '2025-11-19 09:46:06', '', 0, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field-group&#038;p=59', 0, 'acf-field-group', '', 0),
(60, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Contact title', 'contact_title', 'publish', 'closed', 'closed', '', 'field_691d8ebb49d1e', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=60', 0, 'acf-field', '', 0),
(61, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Contact description', 'contact_description', 'publish', 'closed', 'closed', '', 'field_691d8eda49d1f', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=61', 1, 'acf-field', '', 0),
(62, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Left title', 'left_title', 'publish', 'closed', 'closed', '', 'field_691d8ee849d20', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=62', 2, 'acf-field', '', 0),
(63, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Left description', 'left_description', 'publish', 'closed', 'closed', '', 'field_691d8f0749d21', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=63', 3, 'acf-field', '', 0),
(64, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Address', 'address', 'publish', 'closed', 'closed', '', 'field_691d8f1349d22', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=64', 4, 'acf-field', '', 0),
(65, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:10:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"email\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Email', 'email', 'publish', 'closed', 'closed', '', 'field_691d8f2049d23', '', '', '2025-11-19 09:42:12', '2025-11-19 09:42:12', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&#038;p=65', 5, 'acf-field', '', 0),
(66, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Phone number', 'phone_number', 'publish', 'closed', 'closed', '', 'field_691d8f2d49d24', '', '', '2025-11-19 09:42:12', '2025-11-19 09:42:12', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&#038;p=66', 6, 'acf-field', '', 0),
(67, 1, '2025-11-19 09:35:05', '2025-11-19 09:35:05', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Contact form shortcode', 'contact_form_shortcode', 'publish', 'closed', 'closed', '', 'field_691d8f3e49d25', '', '', '2025-11-19 09:35:05', '2025-11-19 09:35:05', '', 59, 'http://192.168.0.18/FamilyDentalCare/?post_type=acf-field&p=67', 7, 'acf-field', '', 0),
(68, 1, '2025-11-19 09:43:12', '2025-11-19 09:43:12', '<label> Your name\n    [text* your-name autocomplete:name] </label>\n\n<label> Your email\n    [email* your-email autocomplete:email] </label>\n\n<label> Subject\n    [text* your-subject] </label>\n\n<label> Your message (optional)\n    [textarea your-message] </label>\n\n[submit \"Submit\"]\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@192.168.0.18>\nFrom: [your-name] [your-email]\nSubject: [your-subject]\n\nMessage Body:\n[your-message]\n\n-- \nThis is a notification that a contact form was submitted on your website ([_site_title] [_site_url]).\n[_site_admin_email]\nReply-To: [your-email]\n\n0\n0\n\n[_site_title] \"[your-subject]\"\n[_site_title] <wordpress@192.168.0.18>\nMessage Body:\n[your-message]\n\n-- \nThis email is a receipt for your contact form submission on our website ([_site_title] [_site_url]) in which your email address was used. If that was not you, please ignore this message.\n[your-email]\nReply-To: [_site_admin_email]\n\n0\n0\nThank you for your message. It has been sent.\nThere was an error trying to send your message. Please try again later.\nOne or more fields have an error. Please check and try again.\nThere was an error trying to send your message. Please try again later.\nYou must accept the terms and conditions before sending your message.\nPlease fill out this field.\nThis field has a too long input.\nThis field has a too short input.\nThere was an unknown error uploading the file.\nYou are not allowed to upload files of this type.\nThe uploaded file is too large.\nThere was an error uploading the file.', 'Contact form 1', '', 'publish', 'closed', 'closed', '', 'contact-form-1', '', '', '2025-11-19 09:43:12', '2025-11-19 09:43:12', '', 0, 'http://192.168.0.18/FamilyDentalCare/?post_type=wpcf7_contact_form&p=68', 0, 'wpcf7_contact_form', '', 0),
(69, 1, '2025-11-19 09:44:46', '2025-11-19 09:44:46', '<div class=\"contact-form\">\r\n<div class=\"row gy-4\">\r\n    <div class=\"col-md-6\">\r\n        <label for=\"name-field\" class=\"pb-2\">First Name</label>\r\n        [text* your-firstname autocomplete:name id:name-field class:form-control]\r\n    </div>\r\n\r\n    <div class=\"col-md-6\">\r\n        <label for=\"name-field\" class=\"pb-2\">Last Name</label>\r\n        [text* your-lastname autocomplete:name id:name-field class:form-control]\r\n    </div>\r\n\r\n    <div class=\"col-md-12\">\r\n        <label for=\"email-field\" class=\"pb-2\">Your Email</label>\r\n        [email* your-email autocomplete:email id:email-field class:form-control]\r\n\r\n    </div>\r\n    <div class=\"col-md-12\">\r\n        <label for=\"message-field\" class=\"pb-2\">Message</label>\r\n        [textarea your-message class:form-control id:message-field rows:10]\r\n    </div>\r\n   <div class=\"col-md-12\">\r\n        [submit class:submit-btn \"Send\"]\r\n    </div>\r\n  \r\n</div>\r\n</div>\n1\n[_site_title] \"[your-subject]\"\n[_site_title] <tanzilnagingar.glsica15@gmail.com>\n[_site_admin_email]\nYou have received a new message from your website contact form.\r\n\r\nHere are the details:\r\n\r\nName: [your-name]\r\nEmail: [your-email]\r\nSubject: [your-subject]\r\nMessage: [your-message]\nReply-To: [your-email]\n\n1\n1\n1\n[_site_title]\nYour website <tanzilnagingar.glsica15@gmail.com>\n[your-email]\nThank you for contacting us.\r\n\r\nwe appreciate that you\'ve taken the time to write us. \r\nWe`ll get back to you very soon.\nReply-To: [_site_admin_email]\n\n1\n1\nThank you for your message. It has been sent.\nThere was an error trying to send your message. Please try again later.\nOne or more fields have an error. Please check and try again.\nThere was an error trying to send your message. Please try again later.\nYou must accept the terms and conditions before sending your message.\nPlease fill out this field.\nThis field has a too long input.\nThis field has a too short input.\nThere was an unknown error uploading the file.\nYou are not allowed to upload files of this type.\nThe uploaded file is too large.\nThere was an error uploading the file.\nPlease enter a date in YYYY-MM-DD format.\nThis field has a too early date.\nThis field has a too late date.\nPlease enter a number.\nThis field has a too small number.\nThis field has a too large number.\nThe answer to the quiz is incorrect.\nPlease enter an email address.\nPlease enter a URL.\nPlease enter a telephone number.', 'Contact', '', 'publish', 'closed', 'closed', '', 'contact', '', '', '2025-11-19 09:44:46', '2025-11-19 09:44:46', '', 0, 'http://192.168.0.18/FamilyDentalCare/?post_type=wpcf7_contact_form&p=69', 0, 'wpcf7_contact_form', '', 0),
(70, 1, '2025-11-19 09:45:49', '2025-11-19 09:45:49', '', 'Contact', '', 'publish', 'closed', 'closed', '', 'contact', '', '', '2025-11-19 09:47:43', '2025-11-19 09:47:43', '', 0, 'http://192.168.0.18/FamilyDentalCare/?page_id=70', 0, 'page', '', 0),
(71, 1, '2025-11-19 09:45:49', '2025-11-19 09:45:49', '', 'Contact', '', 'inherit', 'closed', 'closed', '', '70-revision-v1', '', '', '2025-11-19 09:45:49', '2025-11-19 09:45:49', '', 70, 'http://192.168.0.18/FamilyDentalCare/?p=71', 0, 'revision', '', 0),
(72, 1, '2025-11-19 09:47:43', '2025-11-19 09:47:43', '', 'Contact', '', 'inherit', 'closed', 'closed', '', '70-revision-v1', '', '', '2025-11-19 09:47:43', '2025-11-19 09:47:43', '', 70, 'http://192.168.0.18/FamilyDentalCare/?p=72', 0, 'revision', '', 0),
(74, 1, '2025-11-19 10:38:56', '2025-11-19 10:38:56', '', 'AR Claims Follow Up', '', 'publish', 'closed', 'closed', '', 'ar-claims-follow-up', '', '', '2025-11-19 10:40:56', '2025-11-19 10:40:56', '', 0, 'http://192.168.0.18/FamilyDentalCare/?page_id=74', 0, 'page', '', 0),
(75, 1, '2025-11-19 10:38:56', '2025-11-19 10:38:56', '', 'AR Claims follow ups', '', 'inherit', 'closed', 'closed', '', '74-revision-v1', '', '', '2025-11-19 10:38:56', '2025-11-19 10:38:56', '', 74, 'http://192.168.0.18/FamilyDentalCare/?p=75', 0, 'revision', '', 0),
(76, 1, '2025-11-19 10:39:10', '2025-11-19 10:39:10', '', 'AR Claims Follow Up', '', 'inherit', 'closed', 'closed', '', '74-revision-v1', '', '', '2025-11-19 10:39:10', '2025-11-19 10:39:10', '', 74, 'http://192.168.0.18/FamilyDentalCare/?p=76', 0, 'revision', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_termmeta`
--

CREATE TABLE `wp_termmeta` (
  `meta_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_terms`
--

CREATE TABLE `wp_terms` (
  `term_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint(10) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_terms`
--

INSERT INTO `wp_terms` (`term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Uncategorized', 'uncategorized', 0),
(2, 'header menu', 'header-menu', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_relationships`
--

CREATE TABLE `wp_term_relationships` (
  `object_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `term_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_relationships`
--

INSERT INTO `wp_term_relationships` (`object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(40, 2, 0),
(41, 2, 0),
(42, 2, 0),
(43, 2, 0),
(44, 2, 0),
(45, 2, 0),
(46, 2, 0),
(47, 2, 0),
(48, 2, 0),
(49, 2, 0),
(55, 2, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_taxonomy`
--

CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL,
  `term_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `taxonomy` varchar(32) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `count` bigint(20) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_taxonomy`
--

INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(2, 2, 'nav_menu', '', 0, 11);

-- --------------------------------------------------------

--
-- Table structure for table `wp_usermeta`
--

CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_usermeta`
--

INSERT INTO `wp_usermeta` (`umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'the_rocky'),
(2, 1, 'first_name', ''),
(3, 1, 'last_name', ''),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'comment_shortcuts', 'false'),
(8, 1, 'admin_color', 'fresh'),
(9, 1, 'use_ssl', '0'),
(10, 1, 'show_admin_bar_front', 'true'),
(11, 1, 'locale', ''),
(12, 1, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(13, 1, 'wp_user_level', '10'),
(14, 1, 'dismissed_wp_pointers', ''),
(15, 1, 'show_welcome_panel', '0'),
(16, 1, 'session_tokens', 'a:6:{s:64:\"3eaec7f4661dde0cb810f0bc1fec59fb4c553fb3e61bb9d3fef6393fce45f4c5\";a:4:{s:10:\"expiration\";i:1763536472;s:2:\"ip\";s:3:\"::1\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763363672;}s:64:\"949dc74acc113f7653a850b0c6461236caae60b74d2393f19b46381907a84c85\";a:4:{s:10:\"expiration\";i:1763538511;s:2:\"ip\";s:12:\"192.168.0.18\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763365711;}s:64:\"35b457439a128c622d707962a74c2c6f69628e1a32365e28bc84de53030734ba\";a:4:{s:10:\"expiration\";i:1763538523;s:2:\"ip\";s:12:\"192.168.0.18\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763365723;}s:64:\"a47ab7b21e64a0879f5d5f091270bf374c3bbb23fd044e881938b0d1f7101b6c\";a:4:{s:10:\"expiration\";i:1763620489;s:2:\"ip\";s:12:\"192.168.0.18\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763447689;}s:64:\"2ee8f9bb94bd24c03bc18cdaabd514d8e3b89494cd13a20fbb8acadd0eb297ea\";a:4:{s:10:\"expiration\";i:1763628419;s:2:\"ip\";s:12:\"192.168.0.18\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763455619;}s:64:\"a6016f11957b01968da2c0770bec89146ef8980e0a864616008cc24986be195e\";a:4:{s:10:\"expiration\";i:1763707060;s:2:\"ip\";s:12:\"192.168.0.18\";s:2:\"ua\";s:101:\"Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\";s:5:\"login\";i:1763534260;}}'),
(17, 1, 'wp_dashboard_quick_press_last_post_id', '5'),
(18, 1, 'managenav-menuscolumnshidden', 'a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(19, 1, 'metaboxhidden_nav-menus', 'a:1:{i:0;s:12:\"add-post_tag\";}'),
(20, 1, 'community-events-location', 'a:1:{s:2:\"ip\";s:11:\"192.168.0.0\";}'),
(21, 1, 'nav_menu_recently_edited', '2');

-- --------------------------------------------------------

--
-- Table structure for table `wp_users`
--

CREATE TABLE `wp_users` (
  `ID` bigint(20) UNSIGNED NOT NULL,
  `user_login` varchar(60) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int(11) NOT NULL DEFAULT 0,
  `display_name` varchar(250) COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_users`
--

INSERT INTO `wp_users` (`ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'the_rocky', '$wp$2y$10$AOpvRwaZOLdA4Ay3bIBrJOmzaZx4FKXKwBagpdgrOE8MGmc38JYEi', 'the_rocky', 'tanzilnagingar.glsica15@gmail.com', 'http://localhost/FamilyDentalCare', '2025-11-17 07:14:27', '', 0, 'the_rocky');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_comments`
--
ALTER TABLE `wp_comments`
  ADD PRIMARY KEY (`comment_ID`),
  ADD KEY `comment_post_ID` (`comment_post_ID`),
  ADD KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  ADD KEY `comment_date_gmt` (`comment_date_gmt`),
  ADD KEY `comment_parent` (`comment_parent`),
  ADD KEY `comment_author_email` (`comment_author_email`(10));

--
-- Indexes for table `wp_links`
--
ALTER TABLE `wp_links`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `link_visible` (`link_visible`);

--
-- Indexes for table `wp_options`
--
ALTER TABLE `wp_options`
  ADD PRIMARY KEY (`option_id`),
  ADD UNIQUE KEY `option_name` (`option_name`),
  ADD KEY `autoload` (`autoload`);

--
-- Indexes for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_posts`
--
ALTER TABLE `wp_posts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `post_name` (`post_name`(191)),
  ADD KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  ADD KEY `post_parent` (`post_parent`),
  ADD KEY `post_author` (`post_author`);

--
-- Indexes for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `term_id` (`term_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_terms`
--
ALTER TABLE `wp_terms`
  ADD PRIMARY KEY (`term_id`),
  ADD KEY `slug` (`slug`(191)),
  ADD KEY `name` (`name`(191));

--
-- Indexes for table `wp_term_relationships`
--
ALTER TABLE `wp_term_relationships`
  ADD PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  ADD KEY `term_taxonomy_id` (`term_taxonomy_id`);

--
-- Indexes for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  ADD PRIMARY KEY (`term_taxonomy_id`),
  ADD UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  ADD KEY `taxonomy` (`taxonomy`);

--
-- Indexes for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  ADD PRIMARY KEY (`umeta_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_users`
--
ALTER TABLE `wp_users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `user_login_key` (`user_login`),
  ADD KEY `user_nicename` (`user_nicename`),
  ADD KEY `user_email` (`user_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_comments`
--
ALTER TABLE `wp_comments`
  MODIFY `comment_ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wp_links`
--
ALTER TABLE `wp_links`
  MODIFY `link_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_options`
--
ALTER TABLE `wp_options`
  MODIFY `option_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=357;

--
-- AUTO_INCREMENT for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=286;

--
-- AUTO_INCREMENT for table `wp_posts`
--
ALTER TABLE `wp_posts`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  MODIFY `meta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_terms`
--
ALTER TABLE `wp_terms`
  MODIFY `term_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  MODIFY `term_taxonomy_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  MODIFY `umeta_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `wp_users`
--
ALTER TABLE `wp_users`
  MODIFY `ID` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
