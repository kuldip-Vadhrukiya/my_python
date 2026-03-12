-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 19, 2026 at 03:15 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restaurant_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add category', 7, 'add_category'),
(26, 'Can change category', 7, 'change_category'),
(27, 'Can delete category', 7, 'delete_category'),
(28, 'Can view category', 7, 'view_category'),
(29, 'Can add order', 8, 'add_order'),
(30, 'Can change order', 8, 'change_order'),
(31, 'Can delete order', 8, 'delete_order'),
(32, 'Can view order', 8, 'view_order'),
(33, 'Can add restaurant setting', 9, 'add_restaurantsetting'),
(34, 'Can change restaurant setting', 9, 'change_restaurantsetting'),
(35, 'Can delete restaurant setting', 9, 'delete_restaurantsetting'),
(36, 'Can view restaurant setting', 9, 'view_restaurantsetting'),
(37, 'Can add role', 10, 'add_role'),
(38, 'Can change role', 10, 'change_role'),
(39, 'Can delete role', 10, 'delete_role'),
(40, 'Can view role', 10, 'view_role'),
(41, 'Can add staff', 11, 'add_staff'),
(42, 'Can change staff', 11, 'change_staff'),
(43, 'Can delete staff', 11, 'delete_staff'),
(44, 'Can view staff', 11, 'view_staff'),
(45, 'Can add table', 12, 'add_table'),
(46, 'Can change table', 12, 'change_table'),
(47, 'Can delete table', 12, 'delete_table'),
(48, 'Can view table', 12, 'view_table'),
(49, 'Can add tax setting', 13, 'add_taxsetting'),
(50, 'Can change tax setting', 13, 'change_taxsetting'),
(51, 'Can delete tax setting', 13, 'delete_taxsetting'),
(52, 'Can view tax setting', 13, 'view_taxsetting'),
(53, 'Can add order item', 14, 'add_orderitem'),
(54, 'Can change order item', 14, 'change_orderitem'),
(55, 'Can delete order item', 14, 'delete_orderitem'),
(56, 'Can view order item', 14, 'view_orderitem'),
(57, 'Can add menu item', 15, 'add_menuitem'),
(58, 'Can change menu item', 15, 'change_menuitem'),
(59, 'Can delete menu item', 15, 'delete_menuitem'),
(60, 'Can view menu item', 15, 'view_menuitem'),
(61, 'Can add reservation', 16, 'add_reservation'),
(62, 'Can change reservation', 16, 'change_reservation'),
(63, 'Can delete reservation', 16, 'delete_reservation'),
(64, 'Can view reservation', 16, 'view_reservation'),
(65, 'Can add expense', 17, 'add_expense'),
(66, 'Can change expense', 17, 'change_expense'),
(67, 'Can delete expense', 17, 'delete_expense'),
(68, 'Can view expense', 17, 'view_expense'),
(69, 'Can add attendance', 18, 'add_attendance'),
(70, 'Can change attendance', 18, 'change_attendance'),
(71, 'Can delete attendance', 18, 'delete_attendance'),
(72, 'Can view attendance', 18, 'view_attendance');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$600000$EMdckqz4wFAIIXsPacqSvH$4hb579MrABhUvpWaCMJIPVqGEu2WNXQ8J0te7RDv++A=', '2026-02-18 14:10:02.595832', 1, 'admin', '', '', '', 1, 1, '2026-02-15 07:34:38.858112'),
(2, 'pbkdf2_sha256$600000$Yma7AvllT0jtlF7lNN7fyT$/rbMHtbKQixbiLsIhTQucvkIswaFF4v/aKOKN1nNA9E=', NULL, 1, 'admin1', '', '', '', 1, 1, '2026-02-16 04:08:48.738724');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(18, 'main', 'attendance'),
(7, 'main', 'category'),
(17, 'main', 'expense'),
(15, 'main', 'menuitem'),
(8, 'main', 'order'),
(14, 'main', 'orderitem'),
(16, 'main', 'reservation'),
(9, 'main', 'restaurantsetting'),
(10, 'main', 'role'),
(11, 'main', 'staff'),
(12, 'main', 'table'),
(13, 'main', 'taxsetting'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-02-15 07:32:34.136005'),
(2, 'auth', '0001_initial', '2026-02-15 07:32:34.858336'),
(3, 'admin', '0001_initial', '2026-02-15 07:32:34.947003'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-02-15 07:32:34.962117'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-02-15 07:32:34.993250'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-02-15 07:32:35.070579'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-02-15 07:32:35.090714'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-02-15 07:32:35.114070'),
(9, 'auth', '0004_alter_user_username_opts', '2026-02-15 07:32:35.130058'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-02-15 07:32:35.171583'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-02-15 07:32:35.176448'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-02-15 07:32:35.198627'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-02-15 07:32:35.222296'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-02-15 07:32:35.258344'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-02-15 07:32:35.284820'),
(16, 'auth', '0011_update_proxy_permissions', '2026-02-15 07:32:35.316474'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-02-15 07:32:35.343149'),
(18, 'main', '0001_initial', '2026-02-15 07:32:35.575213'),
(19, 'sessions', '0001_initial', '2026-02-15 07:32:35.606086'),
(20, 'main', '0002_reservation_expense_attendance', '2026-02-15 15:36:08.053972');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('1x4gvlm9oghlfdvtobgy8uiyb5hbbrys', '.eJxVjDEOgzAMAP_iuYpIsEnD2J03RHacFNoKJAJT1b9XSAztene6N0TetzHuNa9xUujBwuWXCadnng-hD57vi0nLvK2TmCMxp61mWDS_bmf7Nxi5jtADegypTU5LCdgF8mxLEaLu2pTE1GSH2FpRxFa8sFrrxGeiDlmJJcPnC-H-OCs:1vsiFe:e6STHCgL70SGUop1DEGppSlxpo5WrZA9_EaGXpx5s_E', '2026-03-04 14:10:02.604304'),
('4nwitury3b4iruk3o3h61msvvu6dmw0s', '.eJxVjLFugzAURf_lzchgsCF4zNKpUtWlUhf0bD-IE7CpbVRVEf9eEWVolzvcc3TuMOCWL8OWKA7OggIOxd9Po7mRP4C9op8CM8Hn6DQ7FPakib0GS_P56f4LXDBdQIHoRG8aU9tx7EXbyw75OGop21M1GpQV1UI0XFshGt1ptJzXuiMpW4FWoiYowGDMoO7Aj_G4EChY0RNFKGCNzhCo-lSxqgC34HTgciHrsFzIb8PjS6UN334OaIe328tH7D_ZdZ2ggK_8A6ouIK2PDrzTtM14lJ1POW4mu-BBAez7_gvk32T7:1vrWhS:WnXIZFHEYfP4MMjMwq1nZA6pDbLZzcsoBgFj-OZ6Oxs', '2026-03-01 07:37:50.265956'),
('qnkaxj6215m9h0f86j2k8bultsaafm5y', '.eJxVjDEOgzAMAP_iuYpIsEnD2J03RHacFNoKJAJT1b9XSAztene6N0TetzHuNa9xUujBwuWXCadnng-hD57vi0nLvK2TmCMxp61mWDS_bmf7Nxi5jtADegypTU5LCdgF8mxLEaLu2pTE1GSH2FpRxFa8sFrrxGeiDlmJJcPnC-H-OCs:1vseYb:5MUZrmPBZ8__SAWr3FykC1LAhNzT-mkn-l1IkByEDMI', '2026-03-04 10:13:21.256565'),
('qt5rkqj6xfik30htqkesjtx2g7azlcwl', '.eJxVjDEOgzAMAP_iuYpIsEnD2J03RHacFNoKJAJT1b9XSAztene6N0TetzHuNa9xUujBwuWXCadnng-hD57vi0nLvK2TmCMxp61mWDS_bmf7Nxi5jtADegypTU5LCdgF8mxLEaLu2pTE1GSH2FpRxFa8sFrrxGeiDlmJJcPnC-H-OCs:1vreN3:z6-1UKKqBvfkUQZVafLvSe4BAPeri3Q-sSKsiv5_DUI', '2026-03-01 15:49:17.584551'),
('sony22761j6m2vo72r002iqajmqodee7', '.eJxVjDEOgzAMAP_iuYpIsEnD2J03RHacFNoKJAJT1b9XSAztene6N0TetzHuNa9xUujBwuWXCadnng-hD57vi0nLvK2TmCMxp61mWDS_bmf7Nxi5jtADegypTU5LCdgF8mxLEaLu2pTE1GSH2FpRxFa8sFrrxGeiDlmJJcPnC-H-OCs:1vshRX:bigSNuAdHmNER9cYaDwlakD0zbd0nce58OR0sWoTbP8', '2026-03-04 13:18:15.798427');

-- --------------------------------------------------------

--
-- Table structure for table `main_attendance`
--

CREATE TABLE `main_attendance` (
  `id` bigint(20) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `check_in` time(6) NOT NULL,
  `staff_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_category`
--

CREATE TABLE `main_category` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `sort_order` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_category`
--

INSERT INTO `main_category` (`id`, `name`, `icon`, `description`, `is_active`, `sort_order`, `created_at`) VALUES
(1, 'starter', 'fa-solid fa-utensils', '', 1, 0, '2026-02-15 07:36:43.390491');

-- --------------------------------------------------------

--
-- Table structure for table `main_expense`
--

CREATE TABLE `main_expense` (
  `id` bigint(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `category` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `note` longtext NOT NULL,
  `added_by_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_menuitem`
--

CREATE TABLE `main_menuitem` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` longtext DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `is_veg` tinyint(1) NOT NULL,
  `is_available` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `category_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_menuitem`
--

INSERT INTO `main_menuitem` (`id`, `name`, `description`, `price`, `image`, `is_veg`, `is_available`, `created_at`, `category_id`) VALUES
(1, 'paneer', 'must try this dish', 280.00, 'menu_images/download_PkGWr9Z.jpg', 1, 1, '2026-02-15 07:37:24.288686', 1);

-- --------------------------------------------------------

--
-- Table structure for table `main_order`
--

CREATE TABLE `main_order` (
  `order_id` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) NOT NULL,
  `payment_mode` varchar(20) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `table_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_orderitem`
--

CREATE TABLE `main_orderitem` (
  `id` bigint(20) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `qty` int(11) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `spice` varchar(50) DEFAULT NULL,
  `instruction` varchar(255) DEFAULT NULL,
  `item_status` varchar(20) NOT NULL,
  `order_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_reservation`
--

CREATE TABLE `main_reservation` (
  `id` bigint(20) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `date` date NOT NULL,
  `time` time(6) NOT NULL,
  `guests` int(11) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `table_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_restaurantsetting`
--

CREATE TABLE `main_restaurantsetting` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `tagline` varchar(200) DEFAULT NULL,
  `logo` varchar(100) DEFAULT NULL,
  `cover_image` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `instagram_link` varchar(200) DEFAULT NULL,
  `maps_link` varchar(200) DEFAULT NULL,
  `is_open` tinyint(1) NOT NULL,
  `opening_time` time(6) DEFAULT NULL,
  `closing_time` time(6) DEFAULT NULL,
  `currency_symbol` varchar(5) NOT NULL,
  `service_charge_percentage` decimal(5,2) NOT NULL,
  `packaging_charge` int(11) NOT NULL,
  `min_order_value` int(11) NOT NULL,
  `allow_takeaway` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_restaurantsetting`
--

INSERT INTO `main_restaurantsetting` (`id`, `name`, `tagline`, `logo`, `cover_image`, `phone`, `email`, `address`, `instagram_link`, `maps_link`, `is_open`, `opening_time`, `closing_time`, `currency_symbol`, `service_charge_percentage`, `packaging_charge`, `min_order_value`, `allow_takeaway`) VALUES
(1, 'My Restaurant', '', '', '', '9726490467', NULL, '', '', NULL, 1, NULL, NULL, '?', 0.00, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `main_role`
--

CREATE TABLE `main_role` (
  `id` bigint(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_role`
--

INSERT INTO `main_role` (`id`, `name`, `created_at`) VALUES
(1, 'Manager', '2026-02-15 16:01:11.321659');

-- --------------------------------------------------------

--
-- Table structure for table `main_staff`
--

CREATE TABLE `main_staff` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(50) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(254) DEFAULT NULL,
  `salary` int(11) NOT NULL,
  `joining_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `pin_code` varchar(4) DEFAULT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_table`
--

CREATE TABLE `main_table` (
  `id` bigint(20) NOT NULL,
  `name` varchar(50) NOT NULL,
  `capacity` int(11) NOT NULL,
  `is_occupied` tinyint(1) NOT NULL,
  `qr_code` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_table`
--

INSERT INTO `main_table` (`id`, `name`, `capacity`, `is_occupied`, `qr_code`) VALUES
(1, 'Main Course', 4, 0, 'qr_codes/qr_table_Main_Course.png');

-- --------------------------------------------------------

--
-- Table structure for table `main_taxsetting`
--

CREATE TABLE `main_taxsetting` (
  `id` bigint(20) NOT NULL,
  `gst_percentage` decimal(5,2) NOT NULL,
  `cgst_percentage` decimal(5,2) NOT NULL,
  `sgst_percentage` decimal(5,2) NOT NULL,
  `gst_number` varchar(50) DEFAULT NULL,
  `is_gst_inclusive` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `main_taxsetting`
--

INSERT INTO `main_taxsetting` (`id`, `gst_percentage`, `cgst_percentage`, `sgst_percentage`, `gst_number`, `is_gst_inclusive`) VALUES
(1, 5.00, 2.50, 2.50, NULL, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `main_attendance`
--
ALTER TABLE `main_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `main_attendance_staff_id_date_42b3098d_uniq` (`staff_id`,`date`);

--
-- Indexes for table `main_category`
--
ALTER TABLE `main_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_expense`
--
ALTER TABLE `main_expense`
  ADD PRIMARY KEY (`id`),
  ADD KEY `main_expense_added_by_id_43e9eb00_fk_auth_user_id` (`added_by_id`);

--
-- Indexes for table `main_menuitem`
--
ALTER TABLE `main_menuitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `main_menuitem_category_id_c43d617f_fk_main_category_id` (`category_id`);

--
-- Indexes for table `main_order`
--
ALTER TABLE `main_order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `main_order_table_id_5b6be774_fk_main_table_id` (`table_id`);

--
-- Indexes for table `main_orderitem`
--
ALTER TABLE `main_orderitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `main_orderitem_order_id_72ea9725_fk_main_order_order_id` (`order_id`);

--
-- Indexes for table `main_reservation`
--
ALTER TABLE `main_reservation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `main_reservation_table_id_077f92c4_fk_main_table_id` (`table_id`);

--
-- Indexes for table `main_restaurantsetting`
--
ALTER TABLE `main_restaurantsetting`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_role`
--
ALTER TABLE `main_role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `main_staff`
--
ALTER TABLE `main_staff`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `main_table`
--
ALTER TABLE `main_table`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `main_taxsetting`
--
ALTER TABLE `main_taxsetting`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `main_attendance`
--
ALTER TABLE `main_attendance`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_category`
--
ALTER TABLE `main_category`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_expense`
--
ALTER TABLE `main_expense`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_menuitem`
--
ALTER TABLE `main_menuitem`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_order`
--
ALTER TABLE `main_order`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_orderitem`
--
ALTER TABLE `main_orderitem`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_reservation`
--
ALTER TABLE `main_reservation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_restaurantsetting`
--
ALTER TABLE `main_restaurantsetting`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_role`
--
ALTER TABLE `main_role`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_staff`
--
ALTER TABLE `main_staff`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_table`
--
ALTER TABLE `main_table`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_taxsetting`
--
ALTER TABLE `main_taxsetting`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `main_attendance`
--
ALTER TABLE `main_attendance`
  ADD CONSTRAINT `main_attendance_staff_id_38899fe6_fk_main_staff_id` FOREIGN KEY (`staff_id`) REFERENCES `main_staff` (`id`);

--
-- Constraints for table `main_expense`
--
ALTER TABLE `main_expense`
  ADD CONSTRAINT `main_expense_added_by_id_43e9eb00_fk_auth_user_id` FOREIGN KEY (`added_by_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `main_menuitem`
--
ALTER TABLE `main_menuitem`
  ADD CONSTRAINT `main_menuitem_category_id_c43d617f_fk_main_category_id` FOREIGN KEY (`category_id`) REFERENCES `main_category` (`id`);

--
-- Constraints for table `main_order`
--
ALTER TABLE `main_order`
  ADD CONSTRAINT `main_order_table_id_5b6be774_fk_main_table_id` FOREIGN KEY (`table_id`) REFERENCES `main_table` (`id`);

--
-- Constraints for table `main_orderitem`
--
ALTER TABLE `main_orderitem`
  ADD CONSTRAINT `main_orderitem_order_id_72ea9725_fk_main_order_order_id` FOREIGN KEY (`order_id`) REFERENCES `main_order` (`order_id`);

--
-- Constraints for table `main_reservation`
--
ALTER TABLE `main_reservation`
  ADD CONSTRAINT `main_reservation_table_id_077f92c4_fk_main_table_id` FOREIGN KEY (`table_id`) REFERENCES `main_table` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
