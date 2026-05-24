-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 24, 2026 at 06:33 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bl_db_adet`
--

-- --------------------------------------------------------

--
-- Table structure for table `address`
--

CREATE TABLE `address` (
  `ADDRESS_ID` int(11) NOT NULL,
  `ADDRESS_PHONE_NUM` varchar(20) DEFAULT NULL,
  `ADDRESS_HOUSE_NUM` varchar(20) DEFAULT NULL,
  `ADDRESS_STREET` varchar(100) DEFAULT NULL,
  `ADDRESS_MUNICIPALITY` varchar(100) DEFAULT NULL,
  `ADDRESS_BRGY` varchar(100) DEFAULT NULL,
  `CUST_ZIPCODE` varchar(10) DEFAULT NULL,
  `USER_ID` bigint(20) DEFAULT NULL,
  `LATITUDE` decimal(9,6) DEFAULT NULL,
  `LONGITUDE` decimal(9,6) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `address`
--

INSERT INTO `address` (`ADDRESS_ID`, `ADDRESS_PHONE_NUM`, `ADDRESS_HOUSE_NUM`, `ADDRESS_STREET`, `ADDRESS_MUNICIPALITY`, `ADDRESS_BRGY`, `CUST_ZIPCODE`, `USER_ID`, `LATITUDE`, `LONGITUDE`, `is_default`) VALUES
(1, '09213456781', NULL, '15', 'Daraga', 'Bagumbayan`', '4501', 4, 13.139100, 123.743800, 1),
(4, '0938247234', NULL, 'Washington', 'Legapzi', 'Bagumbayan', '4500', 9, 13.139100, 123.743800, 1),
(5, '09664581515', 'xzy 21,', 'Rizal St.', 'Legazpi', 'Poblacion V', '4500', 11, 13.139100, 123.743800, 1),
(6, '09090909091', NULL, '123', 'Daraga', 'Tagas', '4501', 12, 13.139100, 123.743800, 1),
(8, '09873213731', NULL, 'anywhere', 'Legazpi', 'Bagumbayan', '4500', 13, 13.139100, 123.743800, 1),
(10, '123123123', NULL, '113', '123', '123', '123', 3, 13.139100, 123.743800, 1),
(11, NULL, NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, 1),
(14, NULL, NULL, NULL, NULL, NULL, NULL, 10, NULL, NULL, 1),
(16, '09182736129', '1', '1', '1', '1231', '4500', 19, 13.139100, 123.743800, 1),
(17, '09123456786', '100', 'Example St.', 'City', 'Instance', '4500', 20, 13.139100, 123.743800, 1);

-- --------------------------------------------------------

--
-- Table structure for table `artist`
--

CREATE TABLE `artist` (
  `ARTIST_ID` int(11) NOT NULL,
  `ARTIST_NAME` varchar(255) DEFAULT NULL,
  `ARTIST_PHONE_NUM` varchar(20) DEFAULT NULL,
  `ARTIST_DESCRIPTION` longtext DEFAULT NULL,
  `ARTIST_MUNICIPALITY` varchar(100) DEFAULT NULL,
  `ARTIST_BRGY` varchar(100) DEFAULT NULL,
  `ARTIST_ZIPCODE` varchar(10) DEFAULT NULL,
  `ARTIST_IMAGE` varchar(255) DEFAULT NULL,
  `ARTIST_EMAIL` varchar(254) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist`
--

INSERT INTO `artist` (`ARTIST_ID`, `ARTIST_NAME`, `ARTIST_PHONE_NUM`, `ARTIST_DESCRIPTION`, `ARTIST_MUNICIPALITY`, `ARTIST_BRGY`, `ARTIST_ZIPCODE`, `ARTIST_IMAGE`, `ARTIST_EMAIL`) VALUES
(1, 'Kirsten', '09312456789', 'is a potter who creates handmade, functional ceramics. Using a pottery wheel, he shapes clay into everyday items like coffee mugs, soup bowls, and flower vases. He finishes his pieces with earthy, textured glazes that make each item feel unique and warm.', 'Legazpi', 'Albay', '4500', 'artist_profiles/5/20260430004636214469_kirs-ten_photo1703229898 2.png', 'kirsten@gmail.com'),
(2, 'Tine', '09213456789', 'is a freelance illustrator who creates all of her artwork on a drawing tablet. Her style is clean, modern, and playful, featuring whimsical characters and bright vector graphics. She mostly designs artwork for children\'s books, podcasts, and mobile apps.', 'Daraga', 'Busay', '4501', 'artist_profiles/4/20260430004608028006_kristine-antegra_matcha 2.png', 'kristine@gmail.com'),
(3, 'Jesslyn', '09123456789', 'is a visual artist who works primarily with acrylics and canvas. Her work is filled with bright colors and bold brushstrokes, mostly focusing on peaceful nature scenes and abstract landscapes. She loves capturing the changing light of sunsets and sunrises.', 'Naga', 'Concepcion', '4400', 'artist_profiles/3/20260430004641446513_jess-lyn_Fireworks 2 2.png', 'jesslyn@gmail.com'),
(13, 'Leinardt Pogi', '0938247234', 'Verified Artist', 'Legapzi', 'Bagumbayan', '4500', 'artist_application_profiles/9/20260430004023528005_leinardt-omadto_2DK 2X2 INCHES 2.png', 'leinardt@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `artist_application`
--

CREATE TABLE `artist_application` (
  `APPLICATION_ID` int(11) NOT NULL,
  `ARTIST_NAME` varchar(255) NOT NULL,
  `APPLICATION_STATUS` varchar(50) NOT NULL DEFAULT 'Pending',
  `DATE_SUBMITTED` datetime NOT NULL DEFAULT current_timestamp(),
  `DATE_REVIEWED` datetime DEFAULT NULL,
  `ARTIST_IMAGE` varchar(255) DEFAULT NULL,
  `APPLICANT_EMAIL` varchar(254) DEFAULT NULL,
  `APPLICANT_NAME` varchar(255) DEFAULT NULL,
  `APPLICANT_PHONE` varchar(20) DEFAULT NULL,
  `ARTIST_BRGY` varchar(100) DEFAULT NULL,
  `ARTIST_DESCRIPTION` longtext DEFAULT NULL,
  `ARTIST_MUNICIPALITY` varchar(100) DEFAULT NULL,
  `ARTIST_ZIPCODE` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist_application`
--

INSERT INTO `artist_application` (`APPLICATION_ID`, `ARTIST_NAME`, `APPLICATION_STATUS`, `DATE_SUBMITTED`, `DATE_REVIEWED`, `ARTIST_IMAGE`, `APPLICANT_EMAIL`, `APPLICANT_NAME`, `APPLICANT_PHONE`, `ARTIST_BRGY`, `ARTIST_DESCRIPTION`, `ARTIST_MUNICIPALITY`, `ARTIST_ZIPCODE`) VALUES
(18, 'aeiou xyz', 'Approved', '2026-05-17 20:51:04', '2026-05-17 20:51:12', '', 'jesslyn@gmail.com', 'Jess Lyn', '09123456789', 'Conception', 'asdsadsa', 'Naga', '4400'),
(21, 'Test Artist 4992', 'Rejected', '2026-05-19 01:02:22', '2026-05-19 01:03:15', '', 'artist_4992@example.com', 'Test Applicant', '09994804473', 'Bagumbayan', 'Automated test artist description.', 'Daraga', '4501'),
(22, 'Test Artist 3114', 'Approved', '2026-05-19 02:15:13', '2026-05-20 09:07:30', '', 'artist_3114@example.com', 'Test Applicant', '09991627978', 'Bagumbayan', 'Automated test artist description.', 'Daraga', '4501'),
(23, 'Vince Alcayde', 'Pending', '2026-05-20 08:35:22', NULL, 'artist_profiles/10/20260520083522045212_nyan-alcovindas_image 72.png', 'vince@gmail.com', 'Nyan Alcovindas', '09897632982', 'Busay', 'Nyan Jean', 'Daraga', '4501'),
(24, 'Test Artist 1248', 'Pending', '2026-05-20 16:11:31', NULL, '', 'artist_1248@example.com', 'Test Applicant', '09993938915', 'Bagumbayan', 'Automated test artist description.', 'Daraga', '4501'),
(25, 'Justin Alcayde', 'Rejected', '2026-05-23 04:20:13', '2026-05-23 05:06:14', 'artist_profiles/19/20260523042013639739_justin-alcayde_image 71.png', 'justin@gmail.com', 'Justin Alcayde', '09090912312', '1', '1', '1', '1');

-- --------------------------------------------------------

--
-- Table structure for table `artist_application_products`
--

CREATE TABLE `artist_application_products` (
  `APPLICATION_PRODUCT_ID` int(11) NOT NULL,
  `APPLICATION_ID` int(11) NOT NULL,
  `CATEGORY_ID` int(11) NOT NULL,
  `PROD_NAME` varchar(255) NOT NULL,
  `PROD_DESCRIPTION` text DEFAULT NULL,
  `PROD_PRICE` decimal(10,2) NOT NULL,
  `PROD_STOCK_QTY` int(11) NOT NULL DEFAULT 0,
  `PROD_IMAGE` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `artist_application_products`
--

INSERT INTO `artist_application_products` (`APPLICATION_PRODUCT_ID`, `APPLICATION_ID`, `CATEGORY_ID`, `PROD_NAME`, `PROD_DESCRIPTION`, `PROD_PRICE`, `PROD_STOCK_QTY`, `PROD_IMAGE`) VALUES
(25, 23, 1, '123', '123', 123.00, 123, 'artist_application_submissions/10/20260520083522067230_123_image 71.png'),
(26, 23, 4, '1', '1', 1.00, 1, 'artist_application_submissions/10/20260520083522090624_1_image 70.png'),
(27, 23, 4, '2', '2', 2.00, 2, 'artist_application_submissions/10/20260520083522119188_2_image 69.png'),
(29, 25, 1, '1', '1', 1.00, 1, 'artist_application_submissions/19/20260523042013653078_1_image 71.png');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) NOT NULL,
  `action` longtext NOT NULL,
  `ip_address` char(39) DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `action`, `ip_address`, `timestamp`, `user_id`) VALUES
(1, 'Approved artist application for aeiou xyz', '127.0.0.1', '2026-04-30 03:05:18.839589', 1),
(2, 'Revoked artist privileges for aeiou xyz', '127.0.0.1', '2026-04-30 03:07:06.786532', 1),
(3, 'Admin logged out', '127.0.0.1', '2026-04-30 03:11:35.736877', 1),
(4, 'Admin logged in', '127.0.0.1', '2026-04-30 03:11:40.971714', 1),
(5, 'Admin logged in', '127.0.0.1', '2026-05-09 06:06:24.016016', 1),
(6, 'Updated order #BK-10 status to Prepared', '127.0.0.1', '2026-05-09 06:07:01.066490', 1),
(7, 'Updated order #BK-10 status to Shipped', '127.0.0.1', '2026-05-09 06:07:15.514645', 1),
(8, 'Approved artist application for aeiou xyz', '127.0.0.1', '2026-05-09 06:28:18.353598', 1),
(9, 'Revoked artist privileges for aeiou xyz', '127.0.0.1', '2026-05-09 06:28:47.104711', 1),
(10, 'Approved artist application for lancy', '127.0.0.1', '2026-05-09 06:30:03.785131', 1),
(11, 'Deleted product 1233', '127.0.0.1', '2026-05-09 06:43:39.917742', 1),
(12, 'Deleted product 321', '127.0.0.1', '2026-05-09 06:43:44.104553', 1),
(13, 'Revoked artist privileges for lancy', '127.0.0.1', '2026-05-09 06:44:08.899748', 1),
(14, 'Admin logged out', '127.0.0.1', '2026-05-09 06:44:51.078142', 1),
(15, 'Admin logged in', '127.0.0.1', '2026-05-09 06:44:52.704245', 1),
(16, 'Admin logged out', '127.0.0.1', '2026-05-09 06:46:28.087426', 1),
(17, 'Updated order #BK-11 status to Shipped', '127.0.0.1', '2026-05-13 17:24:25.417517', 1),
(18, 'Updated order #BK-12 status to Prepared', '127.0.0.1', '2026-05-13 17:33:41.987855', 1),
(19, 'Updated order #BK-12 status to Shipped', '127.0.0.1', '2026-05-13 17:34:23.798269', 1),
(20, 'Updated order #BK-13 status to Shipped', '127.0.0.1', '2026-05-13 17:53:31.374897', 1),
(21, 'Updated order #BK-14 status to Delivered', '127.0.0.1', '2026-05-14 03:52:28.759939', 1),
(22, 'Approved artist application for aeiou xyz', '127.0.0.1', '2026-05-15 20:12:00.476575', 1),
(23, 'Revoked artist privileges for aeiou xyz', '127.0.0.1', '2026-05-15 20:12:20.939100', 1),
(24, 'Approved artist application for aeiou xyz', '127.0.0.1', '2026-05-17 20:51:12.349563', 1),
(25, 'Revoked artist privileges for aeiou xyz', '127.0.0.1', '2026-05-17 20:51:18.863057', 1),
(26, 'Updated order #BK-15 status to Delivered', '127.0.0.1', '2026-05-17 21:27:06.623825', 1),
(27, 'Updated order #BK-16 status to Prepared', '127.0.0.1', '2026-05-17 21:29:05.327943', 1),
(28, 'Updated order #BK-16 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:36:22.006132', 1),
(29, 'Updated order #BK-16 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:36:41.859047', 1),
(30, 'Updated order #BK-17 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:40:16.117108', 1),
(31, 'Updated order #BK-17 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:40:50.657048', 1),
(32, 'Updated order #BK-17 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:40:56.014969', 1),
(33, 'Updated order #BK-17 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-17 21:41:02.980385', 1),
(34, 'Updated order #BK-17 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-17 21:41:20.684559', 1),
(35, 'Updated order #BK-17 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-17 21:41:23.051884', 1),
(36, 'Updated order #BK-17 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-17 21:43:52.357771', 1),
(37, 'Updated order #BK-17 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-17 21:43:56.086336', 1),
(38, 'Updated order #BK-17 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-18 17:58:33.458002', 1),
(39, 'Updated order #BK-17 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 17:58:48.465579', 1),
(40, 'Updated artist profile for Jess Lyn', '127.0.0.1', '2026-05-18 18:02:35.909220', 1),
(41, 'Updated artist profile for Kirs Ten', '127.0.0.1', '2026-05-18 18:02:48.025807', 1),
(42, 'Updated artist profile for Jess Lyn', '127.0.0.1', '2026-05-18 18:03:18.406262', 1),
(43, 'Updated artist profile for Jess Lyn', '127.0.0.1', '2026-05-18 18:03:21.386010', 1),
(44, 'Updated artist profile for Kirs Ten', '127.0.0.1', '2026-05-18 18:03:28.777660', 1),
(45, 'Updated artist profile for Kristine Antegra', '127.0.0.1', '2026-05-18 18:03:36.812846', 1),
(46, 'Updated product Meowcean Eyes', '127.0.0.1', '2026-05-18 19:05:23.602351', 1),
(47, 'Rejected product submission for jus tin', '127.0.0.1', '2026-05-18 19:10:11.733504', 1),
(48, 'Updated order #BK-19 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 20:59:36.492777', 1),
(49, 'Updated order #BK-20 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 20:59:41.537723', 1),
(50, 'Updated order #BK-22 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 21:01:52.242641', 1),
(51, 'Updated order #BK-21 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 21:01:58.253576', 1),
(52, 'Updated order #BK-23 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-18 21:03:00.710419', 1),
(53, 'Updated order #BK-24 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-18 21:03:27.661645', 1),
(54, 'Updated order #BK-22 artist statuses, overall status: Cancelled', '127.0.0.1', '2026-05-18 21:04:17.717721', 1),
(55, 'Deleted customer account customer_2121@example.com', '127.0.0.1', '2026-05-18 21:28:39.038779', 1),
(56, 'Admin logged out', '127.0.0.1', '2026-05-18 21:34:10.810946', 1),
(57, 'Admin logged in', '127.0.0.1', '2026-05-18 21:34:12.111777', 1),
(58, 'Updated order #BK-27 artist statuses, overall status: Processing', '127.0.0.1', '2026-05-18 21:47:29.982617', 1),
(59, 'Updated order #BK-27 artist statuses, overall status: Delivered', '127.0.0.1', '2026-05-18 21:47:33.294317', 1),
(60, 'Updated artist profile for Tine', '127.0.0.1', '2026-05-18 21:49:32.414997', 1),
(61, 'Updated artist profile for Kirsten', '127.0.0.1', '2026-05-18 21:49:45.020822', 1),
(62, 'Updated artist profile for Jesslyn', '127.0.0.1', '2026-05-18 21:49:49.692582', 1),
(63, 'Updated artist profile for Leinardt Pogi', '127.0.0.1', '2026-05-18 21:49:56.858901', 1),
(64, 'Updated order #BK-28 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-18 22:34:36.461771', 1),
(65, 'Updated order #BK-29 artist statuses, overall status: Processing', '127.0.0.1', '2026-05-18 22:35:20.811500', 1),
(66, 'Updated order #BK-29 artist statuses, overall status: Cancelled', '127.0.0.1', '2026-05-18 22:35:25.791642', 1),
(67, 'Added product qwe', '127.0.0.1', '2026-05-18 22:35:54.246882', 1),
(68, 'Deleted product qwe', '127.0.0.1', '2026-05-18 22:35:58.986972', 1),
(69, 'Sent management message to Jesslyn', '127.0.0.1', '2026-05-18 22:38:35.270913', 1),
(70, 'Sent management message to Jesslyn', '127.0.0.1', '2026-05-18 22:42:51.196842', 1),
(71, 'Rejected artist application for Test Artist 4992', '127.0.0.1', '2026-05-19 01:03:15.905997', 1),
(72, 'Deleted customer account justin@gmail.com', '127.0.0.1', '2026-05-19 01:05:24.535994', 1),
(73, 'Deleted customer account justin@gmail.com', '127.0.0.1', '2026-05-19 01:27:45.678613', 1),
(74, 'Updated order #BK-31 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-19 01:52:53.715084', 1),
(75, 'Updated order #BK-31 artist statuses, overall status: Prepared', '127.0.0.1', '2026-05-19 01:53:23.793224', 1),
(76, 'Updated order #BK-31 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-19 01:53:38.107374', 1),
(77, 'Updated order #BK-32 artist statuses, overall status: Shipped', '127.0.0.1', '2026-05-19 02:01:50.565638', 1),
(78, 'Bulk updated order #BK-34 to Shipped', '127.0.0.1', '2026-05-19 03:22:04.272819', 1),
(79, 'Bulk updated order #BK-33 to Shipped', '127.0.0.1', '2026-05-19 03:22:04.279372', 1),
(80, 'Bulk updated order #BK-30 to Shipped', '127.0.0.1', '2026-05-19 03:22:04.284880', 1),
(81, 'Bulk updated order #BK-33 to Delivered', '127.0.0.1', '2026-05-19 03:22:17.638356', 1),
(82, 'Bulk updated order #BK-31 to Delivered', '127.0.0.1', '2026-05-19 03:22:17.644480', 1),
(83, 'Bulk updated order #BK-34 to Shipped', '127.0.0.1', '2026-05-19 03:22:25.070147', 1),
(84, 'Bulk updated order #BK-33 to Shipped', '127.0.0.1', '2026-05-19 03:22:25.090472', 1),
(85, 'Bulk updated order #BK-30 to Shipped', '127.0.0.1', '2026-05-19 03:22:25.093556', 1),
(86, 'Bulk updated order #BK-34 to Shipped', '127.0.0.1', '2026-05-19 03:22:49.980706', 1),
(87, 'Bulk updated order #BK-33 to Shipped', '127.0.0.1', '2026-05-19 03:22:49.987138', 1),
(88, 'Bulk updated order #BK-30 to Shipped', '127.0.0.1', '2026-05-19 03:22:49.990385', 1),
(89, 'Bulk updated order #BK-34 to Delivered', '127.0.0.1', '2026-05-19 03:23:07.689982', 1),
(90, 'Bulk updated order #BK-33 to Delivered', '127.0.0.1', '2026-05-19 03:23:07.694811', 1),
(91, 'Bulk updated order #BK-30 to Delivered', '127.0.0.1', '2026-05-19 03:23:07.702428', 1),
(92, 'Bulk updated order #BK-28 to Delivered', '127.0.0.1', '2026-05-19 03:24:14.429607', 1),
(93, 'Bulk updated order #BK-24 to Delivered', '127.0.0.1', '2026-05-19 03:24:14.437187', 1),
(94, 'Bulk updated order #BK-35 to Shipped', '127.0.0.1', '2026-05-19 03:32:07.776085', 1),
(95, 'Bulk updated order #BK-28 to Shipped', '127.0.0.1', '2026-05-19 03:35:56.217412', 1),
(96, 'Bulk updated order #BK-27 to Shipped', '127.0.0.1', '2026-05-19 03:57:57.377773', 1),
(97, 'Bulk updated order #BK-24 to Shipped', '127.0.0.1', '2026-05-19 03:58:26.370318', 1),
(98, 'Approved product submission for Test Artist 3114', '127.0.0.1', '2026-05-20 09:07:30.715655', 1),
(99, 'Revoked artist privileges for Test Artist 3114', '127.0.0.1', '2026-05-21 06:06:08.416327', 1),
(100, 'Bulk updated order #BK-43 to Shipped', '127.0.0.1', '2026-05-23 04:46:59.624992', 1),
(101, 'Bulk updated orders #BK-45 to Shipped', '127.0.0.1', '2026-05-23 04:58:31.761293', 1),
(102, 'Bulk updated orders #BK-45 to Delivered', '127.0.0.1', '2026-05-23 04:58:44.236908', 1),
(103, 'Bulk updated orders #BK-42 to Shipped', '127.0.0.1', '2026-05-23 05:00:17.817397', 1),
(104, 'Bulk updated orders #BK-41 to Shipped', '127.0.0.1', '2026-05-23 05:00:47.870792', 1),
(105, 'Bulk updated orders #BK-39, #BK-38 to Shipped', '127.0.0.1', '2026-05-23 05:00:59.041417', 1),
(106, 'Rejected artist application for Justin Alcayde', '127.0.0.1', '2026-05-23 05:06:14.956697', 1),
(107, 'Deleted customer account customer_2819@example.com', '127.0.0.1', '2026-05-23 05:09:38.724681', 1),
(108, 'Deleted customer account customer_3416@example.com', '127.0.0.1', '2026-05-23 05:09:43.626186', 1),
(109, 'Deleted customer account customer_5372@example.com', '127.0.0.1', '2026-05-23 05:09:46.740699', 1),
(110, 'Admin logged out', '127.0.0.1', '2026-05-23 09:32:19.248716', 1),
(111, 'Admin logged in', '127.0.0.1', '2026-05-24 04:16:53.971600', 1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add user', 6, 'add_user'),
(22, 'Can change user', 6, 'change_user'),
(23, 'Can delete user', 6, 'delete_user'),
(24, 'Can view user', 6, 'view_user'),
(25, 'Can add artist', 7, 'add_artist'),
(26, 'Can change artist', 7, 'change_artist'),
(27, 'Can delete artist', 7, 'delete_artist'),
(28, 'Can view artist', 7, 'view_artist'),
(29, 'Can add artwork', 8, 'add_artwork'),
(30, 'Can change artwork', 8, 'change_artwork'),
(31, 'Can delete artwork', 8, 'delete_artwork'),
(32, 'Can view artwork', 8, 'view_artwork'),
(33, 'Can add cart', 9, 'add_cart'),
(34, 'Can change cart', 9, 'change_cart'),
(35, 'Can delete cart', 9, 'delete_cart'),
(36, 'Can view cart', 9, 'view_cart'),
(37, 'Can add category', 10, 'add_category'),
(38, 'Can change category', 10, 'change_category'),
(39, 'Can delete category', 10, 'delete_category'),
(40, 'Can view category', 10, 'view_category'),
(41, 'Can add payment', 11, 'add_payment'),
(42, 'Can change payment', 11, 'change_payment'),
(43, 'Can delete payment', 11, 'delete_payment'),
(44, 'Can view payment', 11, 'view_payment'),
(45, 'Can add review', 12, 'add_review'),
(46, 'Can change review', 12, 'change_review'),
(47, 'Can delete review', 12, 'delete_review'),
(48, 'Can view review', 12, 'view_review'),
(49, 'Can add order', 13, 'add_order'),
(50, 'Can change order', 13, 'change_order'),
(51, 'Can delete order', 13, 'delete_order'),
(52, 'Can view order', 13, 'view_order'),
(53, 'Can add like', 14, 'add_like'),
(54, 'Can change like', 14, 'change_like'),
(55, 'Can delete like', 14, 'delete_like'),
(56, 'Can view like', 14, 'view_like'),
(57, 'Can add address', 15, 'add_address'),
(58, 'Can change address', 15, 'change_address'),
(59, 'Can delete address', 15, 'delete_address'),
(60, 'Can view address', 15, 'view_address'),
(61, 'Can add order detail', 16, 'add_orderdetail'),
(62, 'Can change order detail', 16, 'change_orderdetail'),
(63, 'Can delete order detail', 16, 'delete_orderdetail'),
(64, 'Can view order detail', 16, 'view_orderdetail'),
(65, 'Can add cart item', 17, 'add_cartitem'),
(66, 'Can change cart item', 17, 'change_cartitem'),
(67, 'Can delete cart item', 17, 'delete_cartitem'),
(68, 'Can view cart item', 17, 'view_cartitem'),
(69, 'Can add notification', 18, 'add_notification'),
(70, 'Can change notification', 18, 'change_notification'),
(71, 'Can delete notification', 18, 'delete_notification'),
(72, 'Can view notification', 18, 'view_notification'),
(73, 'Can add audit log', 19, 'add_auditlog'),
(74, 'Can change audit log', 19, 'change_auditlog'),
(75, 'Can delete audit log', 19, 'delete_auditlog'),
(76, 'Can view audit log', 19, 'view_auditlog'),
(77, 'Can add shipment', 20, 'add_shipment'),
(78, 'Can change shipment', 20, 'change_shipment'),
(79, 'Can delete shipment', 20, 'delete_shipment'),
(80, 'Can view shipment', 20, 'view_shipment'),
(81, 'Can add artist application', 21, 'add_artistapplication'),
(82, 'Can change artist application', 21, 'change_artistapplication'),
(83, 'Can delete artist application', 21, 'delete_artistapplication'),
(84, 'Can view artist application', 21, 'view_artistapplication'),
(85, 'Can add supply inventory', 22, 'add_supplyinventory'),
(86, 'Can change supply inventory', 22, 'change_supplyinventory'),
(87, 'Can delete supply inventory', 22, 'delete_supplyinventory'),
(88, 'Can view supply inventory', 22, 'view_supplyinventory'),
(89, 'Can add artist application product', 23, 'add_artistapplicationproduct'),
(90, 'Can change artist application product', 23, 'change_artistapplicationproduct'),
(91, 'Can delete artist application product', 23, 'delete_artistapplicationproduct'),
(92, 'Can view artist application product', 23, 'view_artistapplicationproduct'),
(93, 'Can add artist stock adjustment request', 24, 'add_artiststockadjustmentrequest'),
(94, 'Can change artist stock adjustment request', 24, 'change_artiststockadjustmentrequest'),
(95, 'Can delete artist stock adjustment request', 24, 'delete_artiststockadjustmentrequest'),
(96, 'Can view artist stock adjustment request', 24, 'view_artiststockadjustmentrequest'),
(97, 'Can add popular ad', 25, 'add_popularad'),
(98, 'Can change popular ad', 25, 'change_popularad'),
(99, 'Can delete popular ad', 25, 'delete_popularad'),
(100, 'Can view popular ad', 25, 'view_popularad'),
(101, 'Can add user voucher', 26, 'add_uservoucher'),
(102, 'Can change user voucher', 26, 'change_uservoucher'),
(103, 'Can delete user voucher', 26, 'delete_uservoucher'),
(104, 'Can view user voucher', 26, 'view_uservoucher'),
(105, 'Can add voucher', 27, 'add_voucher'),
(106, 'Can change voucher', 27, 'change_voucher'),
(107, 'Can delete voucher', 27, 'delete_voucher'),
(108, 'Can view voucher', 27, 'view_voucher');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` bigint(20) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `PHONE_NUMBER` varchar(20) DEFAULT NULL,
  `PROFILE_PIX` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `PHONE_NUMBER`, `PROFILE_PIX`) VALUES
(1, 'pbkdf2_sha256$600000$2NPHK9Ue0PaxyEW8p4jwvt$UEVkRIbXqtgsZxlPED2f7FhSAdyFNSDjEC5JmcWcHX4=', '2026-05-24 04:16:53.969219', 1, 'admin', '', '', 'vince@gmail.com', 1, 1, '2026-04-21 23:51:18.630808', NULL, ''),
(3, 'pbkdf2_sha256$600000$ioUNkRizOBiDZMyPYYz0la$0G8mCT2V6xoYhSRa7IF2xYBB45lYcBAhzhUnAAmVQcY=', '2026-05-23 06:35:47.567393', 0, 'jesslyn@gmail.com', 'Jesslyn', 'Dayto', 'jesslyn@gmail.com', 0, 1, '2026-04-21 23:55:49.579017', '09123456789', NULL),
(4, 'pbkdf2_sha256$600000$NawtFoSIXnrSnlDDThDbrM$S7GB3Nfpe8N+yuQ4aWqlDDaJdEOP39s1lwjrwA+tjG0=', '2026-05-18 20:58:23.989543', 0, 'kristine@gmail.com', 'Kristine', 'Antegra', 'kristine@gmail.com', 0, 1, '2026-04-21 23:56:24.047223', '09213456789', NULL),
(5, 'pbkdf2_sha256$600000$0E0TSQXSvhCqds9KQ7gQmC$uSCs22bZse1K1SEJOP+QLiT1x9d2a9wgtXAVPJBOXes=', '2026-05-18 22:08:09.356606', 0, 'kirsten@gmail.com', 'Kirsten', 'Armero', 'kirsten@gmail.com', 0, 1, '2026-04-21 23:56:59.062646', '09312456789', NULL),
(9, 'pbkdf2_sha256$600000$FElsaKBguFUteoPoE16wwU$DEUzOfrE5gZ9Kp8nE+1jqZjVorJXaikCn0LyB5brBw8=', '2026-05-18 22:01:02.940287', 0, 'leinardt@gmail.com', 'Leinardt', 'Omadto', 'leinardt@gmail.com', 0, 1, '2026-04-29 06:25:56.338434', '09323245632', NULL),
(10, 'pbkdf2_sha256$600000$ANIyoJDoGNiCtlebBBqONp$YYE7vwRGs1+m01ece609Dc9RiHNNUvfS/3vIBp7C5dI=', '2026-05-20 08:34:26.970995', 0, 'nyan@gmail.com', 'Nyan', 'Alcovindas', 'nyan@gmail.com', 0, 1, '2026-04-30 00:53:11.853119', '09897632982', NULL),
(11, 'pbkdf2_sha256$600000$miTaLFGk1DVOFwHwycOyGM$3vh4IwEuIn232FZvskOu1LzWL/Hg6AU0UuSHJ4lRc0o=', '2026-05-23 06:35:54.671458', 0, 'aeiou.xyz@gmail.com', 'aeiou', 'xyz', 'aeiou.xyz@gmail.com', 0, 1, '2026-04-30 02:55:43.304178', '09664581515', NULL),
(12, 'pbkdf2_sha256$600000$Fx3V706vZVYWmTtg7CHopJ$kyJrqa/FQ3TYuv6jtsFAwbPyue2WmHzv5JpJ2ej8ebs=', '2026-05-18 21:50:51.930410', 0, 'lance@gmail.com', 'Lance', 'Delos Reyes', 'lance@gmail.com', 0, 1, '2026-05-09 06:35:16.010207', '09090909091', NULL),
(13, 'pbkdf2_sha256$600000$hjb8vDmbR7p3eH9qV16G2X$XPct2DdOhgyfYN0ZvearC8BvV5Xz5H+C8KTqUG2BCPU=', '2026-05-18 18:21:02.562369', 0, 'riggs@gmail.com', 'Riggs', 'Nuyda', 'riggs@gmail.com', 0, 1, '2026-05-18 18:21:02.217644', '09873213731', NULL),
(19, 'pbkdf2_sha256$600000$kcp0CECChIpq7oFDcq2Vbo$oDtN6bO1D6tGSDZg/P92jC80WnClq3RMng4Mi3/kQoc=', '2026-05-23 06:47:16.139555', 0, 'justin@gmail.com', 'Justin', 'Alcayde', 'justin@gmail.com', 0, 1, '2026-05-23 04:20:00.588640', '09090912312', 'profile_pics/image_71.png'),
(20, 'pbkdf2_sha256$600000$DPrsPOPABFm5hKE4HYqXfA$6w3aamBK1rF6NiWw9l872elifCthLGqceMApaIwST6s=', '2026-05-24 04:08:11.676289', 0, 'customer@gmail.com', 'customer', 'account', 'customer@gmail.com', 0, 1, '2026-05-24 04:08:10.825728', '09123456786', '');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `CART_ID` int(11) NOT NULL,
  `TOTAL_ITEMS` int(11) NOT NULL,
  `DATE_CREATED` datetime(6) NOT NULL,
  `USER_ID` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`CART_ID`, `TOTAL_ITEMS`, `DATE_CREATED`, `USER_ID`) VALUES
(9, 0, '2026-05-17 20:49:49.027976', 11),
(11, 0, '2026-05-18 18:20:06.050429', 4),
(12, 0, '2026-05-18 18:21:02.554927', 13),
(13, 0, '2026-05-18 20:57:53.657755', 5),
(15, 0, '2026-05-18 22:30:13.730354', 3),
(19, 0, '2026-05-20 09:58:14.331481', 10),
(21, 0, '2026-05-23 04:20:00.862743', 19),
(22, 0, '2026-05-24 04:08:11.634623', 20);

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` int(11) NOT NULL,
  `QUANTITY` int(11) NOT NULL,
  `is_selected` tinyint(1) NOT NULL,
  `CART_ID` int(11) NOT NULL,
  `PRODUCT_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `QUANTITY`, `is_selected`, `CART_ID`, `PRODUCT_ID`) VALUES
(15, 1, 1, 13, 176),
(16, 1, 1, 13, 114),
(36, 1, 0, 15, 119),
(37, 1, 1, 15, 116),
(45, 1, 0, 9, 117),
(50, 1, 1, 21, 120),
(53, 1, 1, 9, 130);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `CATEGORY_ID` int(11) NOT NULL,
  `CATEGORY_NAME` varchar(100) DEFAULT NULL,
  `CATEGORY_DESC` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`CATEGORY_ID`, `CATEGORY_NAME`, `CATEGORY_DESC`) VALUES
(1, 'Artprints', 'High-quality physical prints of digital and traditional illustrations.'),
(2, 'Paintings', 'Original digital and traditional painted works, ranging from surrealism to character studies.'),
(3, 'Stickers', 'Weatherproof vinyl stickers and die-cut decals featuring original illustrations and typography.'),
(4, 'Pins', 'Custom button pins and enamel badges featuring artists, pets, and aesthetic designs.'),
(5, 'Keychains', 'Double-sided acrylic keychains and charms featuring characters and original art.'),
(15, 'Other', 'Requested by artists for review.'),
(16, 'Sculptures', 'Submitted by artist application and approved by admin.');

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
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(6, 'accounts', 'user'),
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(15, 'products', 'address'),
(7, 'products', 'artist'),
(21, 'products', 'artistapplication'),
(23, 'products', 'artistapplicationproduct'),
(24, 'products', 'artiststockadjustmentrequest'),
(8, 'products', 'artwork'),
(19, 'products', 'auditlog'),
(9, 'products', 'cart'),
(17, 'products', 'cartitem'),
(10, 'products', 'category'),
(14, 'products', 'like'),
(18, 'products', 'notification'),
(13, 'products', 'order'),
(16, 'products', 'orderdetail'),
(11, 'products', 'payment'),
(25, 'products', 'popularad'),
(12, 'products', 'review'),
(20, 'products', 'shipment'),
(22, 'products', 'supplyinventory'),
(26, 'products', 'uservoucher'),
(27, 'products', 'voucher'),
(5, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-04-21 23:50:56.305352'),
(2, 'contenttypes', '0002_remove_content_type_name', '2026-04-21 23:50:56.341949'),
(3, 'auth', '0001_initial', '2026-04-21 23:50:56.479183'),
(4, 'auth', '0002_alter_permission_name_max_length', '2026-04-21 23:50:56.512604'),
(5, 'auth', '0003_alter_user_email_max_length', '2026-04-21 23:50:56.516377'),
(6, 'auth', '0004_alter_user_username_opts', '2026-04-21 23:50:56.521144'),
(7, 'auth', '0005_alter_user_last_login_null', '2026-04-21 23:50:56.525034'),
(8, 'auth', '0006_require_contenttypes_0002', '2026-04-21 23:50:56.526797'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2026-04-21 23:50:56.531018'),
(10, 'auth', '0008_alter_user_username_max_length', '2026-04-21 23:50:56.534704'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2026-04-21 23:50:56.538480'),
(12, 'auth', '0010_alter_group_name_max_length', '2026-04-21 23:50:56.545333'),
(13, 'auth', '0011_update_proxy_permissions', '2026-04-21 23:50:56.549632'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2026-04-21 23:50:56.553714'),
(15, 'accounts', '0001_initial', '2026-04-21 23:50:56.711714'),
(16, 'admin', '0001_initial', '2026-04-21 23:50:56.778289'),
(17, 'admin', '0002_logentry_remove_auto_add', '2026-04-21 23:50:56.783373'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2026-04-21 23:50:56.791923'),
(19, 'products', '0001_initial', '2026-04-21 23:50:57.358953'),
(20, 'products', '0002_alter_cartitem_id', '2026-04-21 23:50:57.395810'),
(21, 'products', '0003_address_latitude_address_longitude_and_more', '2026-04-21 23:50:57.448634'),
(22, 'products', '0004_address_profile_pix_artist_user_notification_and_more', '2026-04-21 23:50:57.598829'),
(23, 'products', '0005_address_delivery_fname_address_delivery_lname', '2026-04-21 23:50:57.620572'),
(24, 'sessions', '0001_initial', '2026-04-21 23:50:57.651985'),
(25, 'products', '0006_remove_address_delivery_fname_and_more', '2026-04-21 23:53:46.867304'),
(26, 'products', '0007_fix_artwork_image_paths', '2026-04-22 00:21:45.370050'),
(27, 'products', '0008_alter_artwork_image', '2026-04-22 00:29:13.254741'),
(28, 'products', '0009_reorganize_artwork_images_by_category', '2026-04-24 01:12:39.133581'),
(29, 'products', '0010_artistapplication_supplyinventory_and_more', '2026-04-24 01:43:49.048071'),
(30, 'products', '0011_artiststockadjustmentrequest', '2026-04-29 05:19:15.115174'),
(31, 'products', '0012_popularad', '2026-04-29 15:07:14.073115'),
(32, 'products', '0013_artistapplication_artist_image', '2026-04-30 00:38:31.834539'),
(33, 'products', '0014_remove_artist_user_artist_artist_email_and_more', '2026-05-09 06:23:19.753747'),
(34, 'products', '0015_artistapplication_artist_brgy_and_more', '2026-05-09 06:33:25.465517'),
(35, 'products', '0016_delete_artiststockadjustmentrequest', '2026-05-15 20:32:31.711137'),
(36, 'products', '0017_orderdetail_item_status', '2026-05-17 21:33:16.670754'),
(37, 'products', '0018_voucher_uservoucher', '2026-05-18 18:11:06.709613'),
(38, 'products', '0019_alter_orderdetail_item_status', '2026-05-18 22:34:46.443742'),
(39, 'products', '0020_remove_orderdetail_item_status', '2026-05-19 03:50:23.797072'),
(40, 'products', '0021_remove_address_address_type_and_more', '2026-05-23 04:38:34.674417'),
(41, 'products', '0022_shipment_date_arrived', '2026-05-23 04:46:03.461505'),
(42, 'accounts', '0002_user_profile_pix', '2026-05-23 06:17:02.459862'),
(43, 'products', '0023_remove_address_profile_pix', '2026-05-23 06:17:02.490045');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('170fmwgk2l12tjqsxt98rb9yl7vtt2y1', '.eJxVj81qwzAQhN9F58FoVivJzrH3PkEpRraUxv2xwU4otPTdy0IO7UFoZ2f4NPp2Y7ldL-PtaPu4VHdyTA5_l1OZ39pqTn0t68vWzdt63Zeps0h3d4_ucavt_eGe_Qe4lOPiTq7lmVmCxlrnFnI_RM9ah8DpLPnsz41MNYfStyxlkKl4GTSLeq-U1LKD28tat4_lq9Wx7NfPbX8bl3q40xMlg8mDIYDsQYlgtjmBMoAxgUlAChgjGD0oCkoCGcCoYDCPIC0vYAqgDmAyhrEUVAWzgCpgIJgiqB7MBLOxMhgsE0HpQTVtdwCT7T2opgkGD0Z7I4FqfRVMxhxAMa8Hg3U1bb1stn_aMS-DYj0SGIbnn18axXPM:1wPA2F:27dbb8PbLQ6R_FxToi9Z4TVMYYos7veSlkId1RGrfHE', '2026-06-02 02:18:19.543858'),
('2qnmwkd5o80w6hv1x3hiu1zerrjz1ifj', '.eJxVj81qxDAMhN8l5yFkZNmO99h7n6CU4NjebvqTQLJLoaXvXgR7aA9CRhrPfPrupny7Xqbb0fZpqd2po3b4O5xzeWurbeprXl-2vmzrdV_m3iT9fXv0j1tt7w937T-DSz4u5lvmnGqpjDk115zMKYy15aK5xSyimqX5sQ3pXBNLGfSciw_nWUKZmxs6dHte6_axfLU65f36ue1v01KP7vRE78CQwBjAIKBPoFeQHvQjKCOoHhQPUkEZQCZQCAaCzsqDOoKeoJhfACmgi6APoBtAJagRVJuPYLQM6wKKaRTUAPoBjOZnfxwoCXQCRntHMA5giGAwPusOVOMxdisPBuNWMBqjgi6BtAzTWq4DGUFnNw_PP7_kmXYC:1wP5Ib:LVyAUUrivSGJei_IENaBrCcSTblE9sOBKEJ92nZ7b1c', '2026-06-01 21:14:53.745504'),
('412ehsj8r0va59v2hjklm4f1tzzhwb8z', '.eJxVj0tqxDAQRO_idWFUrf8ss88JQjCypMk4HxvsGQIJuXtomEWyEGr6Vb-Wvoep3K6X6Xb0fVracBroBvxtzqW-9VVJey3ryzbWbb3uyzxqZLzTY3zcWn9_uGf_CS7luKi3ziW32hhL7rZbmXNIrZfqSo9FxLki3adu8rll1mrcuVQfzrOEOndrBgx7Wdv2sXz1NpX9-rntb9PSjuH0RFowELQChgx6A0oAmcBoQQbQZ5ACRgOGBIqAPoE-gl6zDozqSKD1oNes3g60yhzoPBjUrU7do5ygC6BTZwSt1jqTQVGfBSWBjKDTWuczGBwYIijqNaBVnsEYwKBH_ySgNaC3oNM9mtEeQdG3eJAejPL88wvlBXYC:1wP5MC:_g4hCLN71dVo4o54aqxSVZfukdDJbtt9G3Q5SUXYroo', '2026-06-01 21:18:36.656075'),
('dt2dlqeoikch5207a624319nf2w69s7p', '.eJxVjEsOwiAUAO_y1oZA-Xfp3jMQeDykaiAp7cp4d9OkC93OTOYNIe5bDfugNSwZZjBw-WUp4pPaIfIjtntn2Nu2LokdCTvtYLee6XU9279BjaPCDMokgdZELbhwCXMhUoUmK71WJqHjMiuUxQtr7OSLcFZn4kKhLsVLjvD5AuNVN7Q:1wHxRu:0t1wclOsHN8ZYEz9xJGAGEuZWlUVC8ZIVvPkeFjqXsQ', '2026-05-13 05:27:02.618547'),
('fh0vlgj7p3nxh55qg213w9nljiavagog', '.eJxVjDEOgzAMAP_iuYqSEJyGsTtviOzYFNoKJAJT1b9XSAztene6N2TatzHvVdc8CXTgHFx-IVN56nwYedB8X0xZ5m2d2ByJOW01_SL6up3t32CkOkIHREISPA42FEyUJNg2JrRNw2qjZ0IqV9-W1jXqlR2S4MBFow3oRBJ8vhTpOH8:1wIHdD:QLaCEKEjXGBkUcclgS0b-lY-jKXl-LKXQ-yztTREt2M', '2026-05-14 03:00:03.077269'),
('fjwzarojcwbjs32sq3ih0lxhlj4albyp', '.eJxVj0tqxDAQRO_idWFcrZZkzTL7nCAEI0uajPOxwZ4hkJC7h4ZZJLtGr_qV-rub8u16mW5H26eldqeO2uHv45zLW1uN1Ne8vmx92dbrvsy9Rfo7PfrHrbb3h3v2n-CSj4t5y5xTLZUxp-aakzmFsbZcNLeYRVSzND-2IZ1rYimDnnPx4TxLKHNzQ4duz2vdPpavVqe8Xz-3_W1a6tGdnigeDCMYBtANYEhgiKBLoFMwGBcwKOgFVIJuBNV4BBnAaLsOdAEMDmQEo2UF9CMoDvQJVMsaH0FH0A-g9yA9KAF0HvQBpO3a7EBRUMxDUMw1gEIwBlCtV0CJoJjfehWk9dlMkAmMHlS7xdwKqgPVbrY_6PPPL-gVdgI:1wP5Lf:AGyMXG42sFli_93WZ7MSryrQIV1158bFcivR37Ri3jc', '2026-06-01 21:18:03.904610'),
('h0tsvjal8pp6h5ic4wv1sb6q3n3mmzmq', '.eJxVjs1qAzEMhN_F5yF4JNvazbH3PkEpi3ftNOlPFjYJhZa-exHk0B4EQjPfjL7DVG_X43S79G06tbAPLAF_j3Nd3vrZlfZazy_rblnP1-0079yyu6uX3ePa-vvD3fsv4Fgvx7AP3RaaaMqtLV1tGHNka6NyPogd4qGTpZnWoZvUUeYaZUwmKcZEKd0CwlbPbf04ffU21e36uW5v06ldwv6JhWAZQROQAqrvBDWDRUErYBYwjWBJoBqYBlAVzD4jyAFkAksGxXkF6VwGtYBiYPbMAZQIWgJzBIuPs85lkCOoBJOB4l3eG0GNoAiYvcNzPdN9rjtbwGKgeu4ApgSmAtJAKigDaBFMzihYBBT_3UDLzz-_MdFzzA:1wPA1q:BaE43xjl15FY3y7EYmzrxniiOzlbsOlhT1UHa8Ir1xc', '2026-06-02 02:17:54.826401'),
('hbndavkmvbwhqzy2jvtiixeaoedajdty', '.eJxVj81qwzAQhN9F58F4tNJKyrH3PkEpRrGUxv2xwUkotPTdy0IO7UEsaGa_mf12U71dz9Pt0vdpae7g_Ojw9_NY57e-mtJe6_qyDfO2XvflOJhluKuX4XFr_f3h7v0HONfL2R1cDT2dSs4yl1K7apmbZsnH3HuUVLq0OZ5qLbmqNp1D48yWyzG3lE6RycHtdW3bx_LV21T36-e2v01Lu7jDEyWDaQSDgElATWAiGAoYE6gRjAQZQFVQAygF9AH0BQym264HRcDoQWYwFpAe9B5MEfQEvekjKB7UEfQKMoHRprGsRwZpORlUglpAsd0RjMbJoI-gGlfBYHkCinEyGBQU6xTAZF3tWVYCxfx2h4DBbopgSM8_v90YdTA:1wR09f:zcwoj3knBVXVIJ_k-xcxXxiBvbJ6Tsh4R1dsVNUe8Qk', '2026-06-07 04:09:35.259091'),
('ik0846qynb6g4fmjiip2zsne3vogtdwx', '.eJxVjEEOwiAQRe_C2pDCQEGX7j0DGWZAqgaS0q6MdzckXej2v_f-WwTctxL2ntawsLgIL06_W0R6pjoAP7Dem6RWt3WJcijyoF3eGqfX9XD_Dgr2MuqcOasMiNmxp1kjGz35BObMVnG0BjzNEN0ESQOS9ipaS5aUc8jGiM8XE0A4Xg:1wHxZ4:KKNH8qNbdEQLEbiapIatR6DsTc4H0Tj1dBXTWBGPsuY', '2026-05-13 05:34:26.531172'),
('jwx33ilpmodc2sp0tvojxmfvmw0guwms', '.eJxVjktuwzAMRO-i9cDQUKI-WXbfExSFIVtO435iwElQoEXvXhDIol1ww3mPnG83ttv1NN4uyz6u3R0ci8Pf5dTmt-VsSX9t55dtmLfzdV-nwZDhnl6Gx60v7w939t-BU7uc3MFJ7W2qOUpIbLHI3HzWnvrs63zUiSll8TwGLUGK5FymIvMyhypHXTh5B7e3c98-1q-lj22_fm7727j2izs8UQuoCoYMJg9mAYVgiGAIoAoYCTKB0ZgEUkBmMBpTwZBAJZgKmM2xyaBGUM1TUMwxVkCtYPZg9GC1vIKMYDLOg1QwBjAUMFkX-19AUVA9mAIYBQwKZgVTBsVYuxtBsclgTmAmKAmUCop51j-AybpbB_Pk-ecX8ud0oQ:1wPjXn:-dQj-rZJB9LzS1wbXMaELEO71lvxwoYgWjM9dfyMbj0', '2026-06-03 16:13:15.377257'),
('k3busz34jmao77p051tld7bd9bt6yhk1', '.eJxVj81qxDAQg98lZxEiz9iO99h7n6CU4NjebvqTQLJLoaXvXgb20B58GUmfpe9uyrfrZbodbZ-W2p06aoe_xzmXt7aaUl_z-rL1ZVuv-zL3Zunv6tE_brW9P9y9_wCXfFyMW-acaqmMOTVp4uYUxtpy0dxidk41u-bHNqRzTSxl0HMuPpxnF8rcZOjQ7Xmt28fy1eqU9-vntr9NSz260xOjB0MEXQDVgTqCMoAhgBQwEBQFg4JKMDhQRlA9KB70CfQOpAejgHRgtLyAbgQ9Qa-gSyAjqKZZxnRjJVAT6AbQG8P-s2edjD-ATKBYlxGksYxpHYynoDevgD6AzrrapgGMCkbbYbkAim00TwTFetpeef75BeGldgI:1wP5Mq:NxArnCTDMugRFD01Wm2nNLPHNt9RY_rskqueKv4RjAw', '2026-06-01 21:19:16.728228'),
('vm4gxhvxq5zqkuusxvu3xgo9aujd8o6t', '.eJxVj81qAzEMhN_F5yHsyJZs59h7n6CUxbveNOlPFjYJhZa-exHk0B6EhDT6NPoOY7tdj-PtsmzjqYd9YAn425za_LacfdJf2_ll3c3r-bqdpp1LdvfpZfe49uX94a79Bzi2yzHsg9TeppqTRGNLReY2ZO3W56HOB51olmXgIWqJUiTnMhWZlzlWOejCaQgIWzv39eP0tfSxbdfPdXsbT_0S9k-UAcwGRs8DaAIawehRQEtgyqBFMGYwK0gBUwJpYIpg8j0DTcEcQSYwJlAM1AJKAVXAKKAqGJ1RwJzATFAjqANIZzmngElB9RsKitcVjBE091LBamB2H84mmASUDEoCzVkV1Awm_8NAEZAZVK_9lwqmCooHn39-Ae07dKE:1wPjX6:cLkUF0wF2U3T-zw31umVvGqAmdtyqqbfQUBExllzmRs', '2026-06-03 16:12:32.142573'),
('vxcpwaidk0pbnoc07hfki6a6u1jfmv5p', '.eJxVjstqwzAQRf9F64vR1UgjK8vu-wWlGNlyGvdhg51QaOm_l4FsshgQOvf16_a6tu1r-ZnbUPfr97Z_DEs73OmFoiATyAwqwVhASWCyN8FgTMAcQA1gVjBkUDwoGWQPxggGyzEWwNiD2YMqoPQgzWseyxQwEEzWZyyCya6AMYPRtB6MCkbrEDCZp4CpB8U2WF8PJgWlgNn2JVBtQwHV9idQTGdnnKBahuVHMJrGg8G_wg31dr0Mt2Peh6W5k6N7-Bvr9DGvBtp7Xd-2btrW676MnUm6Oz26563Nn0937UPApR4Xd3Kzn-ZRW4w5l9bCeO6l9VPLOY3-zElrDaFQxhJ9aJqn6qO0omOpYU6-qPv7B0VodI8:1wR0Gj:93tEjbqKbEHeo7UtATD2uN7UjX5420JHok3_w6h50f0', '2026-06-07 04:16:53.973754'),
('xhpdb5xdnt4u3xudj9787pyld8cs5h3l', '.eJxVTstqwzAQ_Bedh-CRVis7x977BaUYyZIb92GDnVBo6b-XhRzaw8Cy8_x2Y75dL-PtaPu4VHd2TA5_nyVPb201pr7m9WU7Tdt63ZdyMsnpzh6nx62294e79l_AJR8Xd3Z-ZimdMA2ifREpEkuYms4hp1bzFOuU89RKnms_z0mn2onWXHxotUoTB7fntW4fy1erY96vn9v-Ni71cOcnKsHowRTAGMCgYFRQBjBE0BPUHgwJlAiKB0XB0IPRkMDkQRrXg-zBZH6CybwD6DsweFAV9BGMlt2B2oFRwGh3AL1pE8gAUsFkWoJhAMX-A0gPxghSwCCgt-4Equ0SMFmWbQ1gMr4HxfoJegVVQI1gsD6DPP_8AolodpQ:1wPClY:4IwaN-luFpHmvF9y7jETPygCeIqgGoRyPwXdujHEeXo', '2026-06-02 05:13:16.908384'),
('zoprxub687thpz9ulehsob8g4941an1d', '.eJxVjMsKwjAQAP9lzxKyTdmkPXr3G8I-oq1KA32civ8uhR70OjPMDpm3dcjbUuY8GvQQ4fLLhPVVpkPYk6dHdVqndR7FHYk77eJu1cr7erZ_g4GXAXrgEogStzE2JaGX4DGhKIuSUmJF6kp7R29tx-aRUyARbSSiWQpE8PkC5Es38w:1wHxS6:WYORE6T__Wme8M5ZaLLHGfu2v8ss_BhsCLOb_3ZT4vg', '2026-05-13 05:27:14.484767'),
('zrhu4v5tpf8n3hlhr2yqojuq7gl5va5z', '.eJxVj0tqxDAQRO_idWFc3fpYs8w-JwjByJIm43xssGcIJOTuoWEWyUKo6ap6VH93U75dL9PtaPu01O7U0XX4u5xzeWurKfU1ry9bX7b1ui9zb5b-rh7941bb-8Pd-w9wycfFuGXOqZbKmFPTpjKnMNaWi8stZhHnsjQ_tiGda2Ipgzvn4sN5llDmpkOHbs9r3T6Wr1anvF8_t_1tWurRnZ4oA0gBJYJRQUmgjmCIoHgwBNDZP4BRwGCzgBrA4MDoQVrWgW4EqaAj6BVUB_oRFPMrGEbQJ9Bb1nymR9ALyBHUBIpxBtBFUAk6BWMAxdgJdDYb34HqwTiAas-6EaQxPeitr-XtngjSeieQlg-gN83u1uefX-pddgI:1wP5Nd:DOMDjcsaxyDbfS70vQSbhuyaofXOHL43T_1BZkjBHP8', '2026-06-01 21:20:05.268321');

-- --------------------------------------------------------

--
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `LIKE_ID` int(11) NOT NULL,
  `DATE_LIKED` datetime(6) NOT NULL,
  `PRODUCT_ID` int(11) DEFAULT NULL,
  `USER_ID` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`LIKE_ID`, `DATE_LIKED`, `PRODUCT_ID`, `USER_ID`) VALUES
(6, '2026-05-20 08:29:46.711298', 118, 11),
(12, '2026-05-23 04:49:26.749185', 127, 19);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) NOT NULL,
  `message_text` longtext NOT NULL,
  `sender_role` varchar(50) NOT NULL,
  `status_update` varchar(50) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `artist_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `message_text`, `sender_role`, `status_update`, `is_read`, `timestamp`, `artist_id`, `order_id`) VALUES
(70, 'Admin updated your items in Order #BK-19 to Delivered.', 'System', 'Delivered', 0, '2026-05-18 20:59:36.472354', 2, 19),
(71, 'Admin updated your items in Order #BK-19 to Delivered.', 'System', 'Delivered', 0, '2026-05-18 20:59:36.479045', 1, 19),
(72, 'Admin updated your items in Order #BK-19 to Delivered.', 'System', 'Delivered', 0, '2026-05-18 20:59:36.480932', 3, 19),
(73, 'Admin updated your items in Order #BK-20 to Delivered.', 'System', 'Delivered', 0, '2026-05-18 20:59:41.530885', 1, 20),
(79, 'Admin updated your items in Order #BK-22 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:01:52.229510', 2, 22),
(80, 'Admin updated your items in Order #BK-22 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:01:52.232374', 1, 22),
(81, 'Admin updated your items in Order #BK-22 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:01:52.234573', 3, 22),
(82, 'Admin updated your items in Order #BK-21 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:01:58.243196', 2, 21),
(83, 'Admin updated your items in Order #BK-21 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:01:58.244978', 3, 21),
(86, 'Admin updated your items in Order #BK-23 to Prepared.', 'System', 'Prepared', 1, '2026-05-18 21:03:00.702233', 3, 23),
(87, 'Admin updated your items in Order #BK-23 to Prepared.', 'System', 'Prepared', 1, '2026-05-18 21:03:00.704502', 1, 23),
(90, 'Admin updated your items in Order #BK-24 to Shipped.', 'System', 'Shipped', 1, '2026-05-18 21:03:27.652911', 1, 24),
(91, 'Admin updated your items in Order #BK-24 to Shipped.', 'System', 'Shipped', 1, '2026-05-18 21:03:27.655326', 3, 24),
(93, 'Admin updated your items in Order #BK-22 to Cancelled.', 'System', 'Cancelled', 1, '2026-05-18 21:04:17.708753', 2, 22),
(94, 'Admin updated your items in Order #BK-22 to Cancelled.', 'System', 'Cancelled', 1, '2026-05-18 21:04:17.710794', 1, 22),
(95, 'Admin updated your items in Order #BK-22 to Cancelled.', 'System', 'Cancelled', 1, '2026-05-18 21:04:17.712475', 3, 22),
(98, 'Admin updated your items in Order #BK-27 to Processing.', 'System', 'Processing', 1, '2026-05-18 21:47:29.970121', 3, 27),
(99, 'Admin updated your items in Order #BK-27 to Delivered.', 'System', 'Delivered', 1, '2026-05-18 21:47:33.286130', 3, 27),
(102, 'Admin updated your items in Order #BK-28 to Shipped.', 'System', 'Shipped', 1, '2026-05-18 22:34:36.442105', 2, 28),
(104, 'Admin updated your items in Order #BK-29 to Processing.', 'System', 'Processing', 1, '2026-05-18 22:35:20.803993', 2, 29),
(105, 'Admin updated your items in Order #BK-29 to Cancelled.', 'System', 'Cancelled', 1, '2026-05-18 22:35:25.785165', 2, 29);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `ORDER_ID` int(11) NOT NULL,
  `ORDER_TOTAL_QUANTITY` int(11) DEFAULT NULL,
  `ORDER_DELIVERY_FEE` decimal(10,2) DEFAULT NULL,
  `ORDER_TOTAL_AMOUNT` decimal(10,2) DEFAULT NULL,
  `ORDER_STATUS` varchar(50) DEFAULT NULL,
  `PAYMENT_ID` int(11) DEFAULT NULL,
  `USER_ID` bigint(20) DEFAULT NULL,
  `ORDER_CREATED_AT` datetime(6) NOT NULL,
  `SHIPMENT_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`ORDER_ID`, `ORDER_TOTAL_QUANTITY`, `ORDER_DELIVERY_FEE`, `ORDER_TOTAL_AMOUNT`, `ORDER_STATUS`, `PAYMENT_ID`, `USER_ID`, `ORDER_CREATED_AT`, `SHIPMENT_ID`) VALUES
(19, 3, 60.00, 180.00, 'Processing', 22, 4, '2026-05-13 20:58:45.054806', 19),
(20, 3, 60.00, 320.00, 'Processing', 23, 4, '2026-05-14 20:59:01.486150', 20),
(21, 3, 60.00, 1130.00, 'Processing', 24, 11, '2026-05-18 21:01:11.009244', 21),
(22, 3, 60.00, 575.00, 'Cancelled', 25, 11, '2026-05-12 21:01:28.583326', 22),
(23, 2, 60.00, 165.00, 'Processing', 26, 11, '2026-05-18 21:02:48.552609', 23),
(24, 2, 60.00, 985.00, 'Shipped', 27, 11, '2026-05-18 21:03:20.114209', 24),
(25, 1, 60.00, 210.00, 'Cancelled', 28, 11, '2026-05-18 21:03:42.813571', 25),
(27, 1, 60.00, 100.00, 'Shipped', 30, 11, '2026-05-18 21:47:13.190256', 27),
(28, 1, 60.00, 90.00, 'Shipped', 31, 3, '2026-05-18 22:30:19.526082', 28),
(29, 1, 60.00, 85.00, 'Cancelled', 32, 3, '2026-05-18 22:33:18.526426', 29),
(30, 1, 60.00, 90.00, 'Delivered', 33, 3, '2026-05-18 22:35:13.375620', 30),
(46, 1, 60.00, 1260.00, 'Processing', 49, 11, '2026-05-23 05:45:01.789592', 46);

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `PRICE` decimal(10,2) DEFAULT NULL,
  `QUANTITY` int(11) DEFAULT NULL,
  `SUBTOTAL` decimal(10,2) DEFAULT NULL,
  `ORDER_ID` int(11) NOT NULL,
  `PROD_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `PRICE`, `QUANTITY`, `SUBTOTAL`, `ORDER_ID`, `PROD_ID`) VALUES
(23, 40.00, 1, 40.00, 19, 134),
(24, 55.00, 1, 55.00, 19, 168),
(25, 25.00, 1, 25.00, 19, 156),
(26, 65.00, 1, 65.00, 20, 165),
(27, 150.00, 1, 150.00, 20, 175),
(28, 45.00, 1, 45.00, 20, 130),
(29, 220.00, 1, 220.00, 21, 174),
(30, 450.00, 1, 450.00, 21, 116),
(31, 400.00, 1, 400.00, 21, 119),
(32, 40.00, 1, 40.00, 22, 136),
(33, 450.00, 1, 450.00, 22, 116),
(34, 25.00, 1, 25.00, 22, 153),
(35, 40.00, 1, 40.00, 23, 138),
(36, 65.00, 1, 65.00, 23, 171),
(37, 900.00, 1, 900.00, 24, 123),
(38, 25.00, 1, 25.00, 24, 162),
(39, 150.00, 1, 150.00, 25, 175),
(41, 40.00, 1, 40.00, 27, 138),
(42, 30.00, 1, 30.00, 28, 146),
(43, 25.00, 1, 25.00, 29, 152),
(44, 30.00, 1, 30.00, 30, 147),
(63, 1200.00, 1, 1200.00, 46, 120);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `PAYMENT_ID` int(11) NOT NULL,
  `PAYMENT_METHOD` varchar(50) DEFAULT NULL,
  `PAYMENT_STATUS` varchar(50) DEFAULT NULL,
  `PAYMENT_TIMESTAMP` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`PAYMENT_ID`, `PAYMENT_METHOD`, `PAYMENT_STATUS`, `PAYMENT_TIMESTAMP`) VALUES
(22, 'Cash on Delivery', 'Paid', '2026-05-18 20:58:45.054329'),
(23, 'Mamaya Online Payment', 'Paid', '2026-05-18 20:59:01.483819'),
(24, 'Cash on Delivery', 'Paid', '2026-05-18 21:01:11.006564'),
(25, 'Mamaya Online Payment', 'Paid', '2026-05-18 21:01:28.582751'),
(26, 'Cash on Delivery', 'Pending', '2026-05-18 21:02:48.544355'),
(27, 'Cash on Delivery', 'Paid', '2026-05-18 21:03:20.110810'),
(28, 'Cash on Delivery', 'Pending', '2026-05-18 21:03:42.810382'),
(29, 'Cash on Delivery', 'Pending', '2026-05-18 21:20:16.349781'),
(30, 'Cash on Delivery', 'Paid', '2026-05-18 21:47:13.183140'),
(31, 'Mamaya Online Payment', 'Paid', '2026-05-18 22:30:19.525029'),
(32, 'Cash on Delivery', 'Pending', '2026-05-18 22:33:18.520945'),
(33, 'Cash on Delivery', 'Paid', '2026-05-18 22:35:13.374569'),
(49, 'Cash on Delivery', 'Pending', '2026-05-23 05:45:01.787716');

-- --------------------------------------------------------

--
-- Table structure for table `popular_ads`
--

CREATE TABLE `popular_ads` (
  `AD_ID` int(11) NOT NULL,
  `AD_TITLE` varchar(255) DEFAULT NULL,
  `AD_IMAGE` varchar(100) NOT NULL,
  `IS_ACTIVE` tinyint(1) NOT NULL,
  `DISPLAY_ORDER` int(10) UNSIGNED NOT NULL CHECK (`DISPLAY_ORDER` >= 0),
  `CREATED_AT` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `popular_ads`
--

INSERT INTO `popular_ads` (`AD_ID`, `AD_TITLE`, `AD_IMAGE`, `IS_ACTIVE`, `DISPLAY_ORDER`, `CREATED_AT`) VALUES
(1, 'anything', 'popular_ads/LYRICS_4Wx3H_INCHES_2.png', 1, 0, '2026-04-29 15:12:49.069564'),
(3, NULL, 'popular_ads/psh_2.png', 1, 0, '2026-04-29 15:21:31.604192'),
(4, NULL, 'popular_ads/V1_2.png', 1, 0, '2026-04-29 15:27:03.551108');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `PROD_ID` int(11) NOT NULL,
  `PROD_NAME` varchar(255) DEFAULT NULL,
  `PROD_DESCRIPTION` longtext DEFAULT NULL,
  `PROD_PRICE` decimal(10,2) DEFAULT NULL,
  `PROD_STOCK_QTY` int(11) DEFAULT NULL,
  `PROD_IMAGE` varchar(100) DEFAULT NULL,
  `ARTIST_ID` int(11) DEFAULT NULL,
  `CATEGORY_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`PROD_ID`, `PROD_NAME`, `PROD_DESCRIPTION`, `PROD_PRICE`, `PROD_STOCK_QTY`, `PROD_IMAGE`, `ARTIST_ID`, `CATEGORY_ID`) VALUES
(112, 'DOKYEOM 2X2', 'Limited edition portrait print', 150.00, 22, 'artwork_pics/artprints/1DK 2X2 INCHES 2.png', 1, 1),
(113, 'Wonwoo Summer', 'Stylized aesthetic art print', 150.00, 15, 'artwork_pics/artprints/3WW 2X2 INCHES 2.png', 2, 1),
(114, 'Crush Poster', 'Vibrant typography and graphic art', 350.00, 9, 'artwork_pics/artprints/crush poster c 2.png', 3, 1),
(115, 'Lemon Girl', 'Whimsical character illustration', 200.00, 25, 'artwork_pics/artprints/IMG_7266 2.png', 1, 1),
(116, 'Critters of Blubs', 'Concept art collection print', 450.00, 3, 'artwork_pics/artprints/Critters of The Land of Blubs.png', 2, 1),
(117, 'In a State of Almost', 'Surrealist emotional piece', 500.00, 7, 'artwork_pics/artprints/In a State of Almost.png', 3, 1),
(118, 'Forever Yearning', 'Fine art portrait print', 550.00, 5, 'artwork_pics/artprints/Forever Yearning.png', 1, 1),
(119, 'Unbecoming', 'Abstract expressive illustration', 400.00, 11, 'artwork_pics/artprints/Unbecoming.png', 2, 1),
(120, 'To The Bone', 'Monochromatic purple-toned conceptual painting', 1200.00, 0, 'artwork_pics/paintings/5_20221111_030038_0004 2.png', 1, 2),
(121, 'Wine & Grapes', 'Vintage-style still life study', 850.00, 3, 'artwork_pics/paintings/B1R 2.png', 2, 2),
(122, 'Celestial Jellyfish', 'Deep sea bioluminescent digital painting', 1500.00, 0, 'artwork_pics/paintings/IMG_9775 2.png', 3, 2),
(123, 'Pink Gaze', 'Detailed anime-style portrait study', 900.00, 4, 'artwork_pics/paintings/IMG_9777 2.png', 1, 2),
(124, 'The Pumpkin Knight', 'Chibi-style character illustration', 450.00, 10, 'artwork_pics/paintings/IMG_9782 2.png', 2, 2),
(125, 'Oh Misteryoso', 'Surrealist collage-style painting', 1100.00, 2, 'artwork_pics/paintings/misteryoso 2.png', 3, 2),
(126, 'Someone Else', 'Dreamy blue-tinted portraiture', 950.00, 1, 'artwork_pics/paintings/5_20221015_231312_0004 2.png', 1, 2),
(127, 'On The Way', 'Minimalist automotive technical art', 700.00, 3, 'artwork_pics/paintings/20220727_051058_0002 2.png', 2, 2),
(128, 'Green Fireworks', 'Abstract checkered pattern exploration', 600.00, 5, 'artwork_pics/paintings/Fireworks 2 2.png', 3, 2),
(129, 'Afraid Silhouette', 'High-contrast silhouette fine art', 1300.00, 1, 'artwork_pics/paintings/photo1703229898 2.png', 1, 2),
(130, 'Matcha Kitty', 'Cute aesthetic cat sticker', 45.00, 49, 'artwork_pics/stickers/matcha 2.png', 1, 3),
(131, 'Meowcean Eyes', 'Ocean themed feline decal', 45.00, 0, 'artwork_pics/stickers/meowcean eyes 2.png', 2, 3),
(132, 'Lonely Heart', 'Pink typography die-cut sticker', 35.00, 30, 'artwork_pics/stickers/loselose 2.png', 3, 3),
(133, 'Discrete Math', 'Academic themed cherry sticker', 50.00, 19, 'artwork_pics/stickers/dmtry 2.png', 1, 3),
(134, 'Lyrics Stamp', 'Vintage postage stamp lyrics art', 40.00, 24, 'artwork_pics/stickers/LYRICS 4Wx3H INCHES 2.png', 2, 3),
(135, 'Cry Heart', 'And if I cry aesthetic sticker', 40.00, 34, 'artwork_pics/stickers/and if I cry 2.png', 3, 3),
(136, 'A-Ver Heart', 'Checkered heart pattern (Red)', 40.00, 59, 'artwork_pics/stickers/a ver 2.png', 1, 3),
(137, 'B-Ver Heart', 'Checkered heart pattern (Pink)', 40.00, 60, 'artwork_pics/stickers/ver b 2.png', 2, 3),
(138, 'Yellow Heart', 'Checkered heart pattern (Yellow)', 40.00, 58, 'artwork_pics/stickers/yellow 2.png', 3, 3),
(139, 'Para Po!', 'Traditional jeepney signage sticker', 30.00, 100, 'artwork_pics/stickers/image 63.png', 1, 3),
(140, 'Sa\'yo Ako Na?', 'Humorous blue typography sticker', 30.00, 99, 'artwork_pics/stickers/image 64.png', 2, 3),
(141, 'No Pressure', 'Motivational neon-style sticker', 35.00, 80, 'artwork_pics/stickers/image 55.png', 3, 3),
(142, 'Tagalog Typography 61', 'Neon sign style sticker', 30.00, 100, 'artwork_pics/stickers/image 61.png', 1, 3),
(143, 'Tagalog Typography 62', 'Neon sign style sticker', 30.00, 99, 'artwork_pics/stickers/image 62.png', 2, 3),
(144, 'Tagalog Typography 57', 'Neon sign style sticker', 30.00, 100, 'artwork_pics/stickers/image 57.png', 3, 3),
(145, 'Tagalog Typography 58', 'Neon sign style sticker', 30.00, 100, 'artwork_pics/stickers/image 58.png', 1, 3),
(146, 'Tagalog Typography 59', 'Neon sign style sticker', 30.00, 99, 'artwork_pics/stickers/image 59.png', 2, 3),
(147, 'Tagalog Typography 60', 'Neon sign style sticker', 30.00, 99, 'artwork_pics/stickers/image 60.png', 3, 3),
(148, 'XP Bliss 73', 'Nostalgic landscape sticker 73', 25.00, 100, 'artwork_pics/stickers/image 73.png', 1, 3),
(149, 'XP Bliss 74', 'Nostalgic landscape sticker 74', 25.00, 99, 'artwork_pics/stickers/image 74.png', 2, 3),
(150, 'XP Bliss 75', 'Nostalgic landscape sticker 75', 25.00, 100, 'artwork_pics/stickers/image 75.png', 3, 3),
(151, 'XP Bliss 76', 'Nostalgic landscape sticker 76', 25.00, 100, 'artwork_pics/stickers/image 76.png', 1, 3),
(152, 'XP Bliss 77', 'Nostalgic landscape sticker 77', 25.00, 99, 'artwork_pics/stickers/image 77.png', 2, 3),
(153, 'XP Bliss 78', 'Nostalgic landscape sticker 78', 25.00, 99, 'artwork_pics/stickers/image 78.png', 3, 3),
(154, 'XP Bliss 79', 'Nostalgic landscape sticker 79', 25.00, 100, 'artwork_pics/stickers/image 79.png', 1, 3),
(155, 'XP Bliss 80', 'Nostalgic landscape sticker 80', 25.00, 100, 'artwork_pics/stickers/image 80.png', 2, 3),
(156, 'XP Bliss 81', 'Nostalgic landscape sticker 81', 25.00, 99, 'artwork_pics/stickers/image 81.png', 3, 3),
(157, 'XP Bliss 83', 'Nostalgic landscape sticker 83', 25.00, 99, 'artwork_pics/stickers/image 83.png', 1, 3),
(158, 'XP Bliss 84', 'Nostalgic landscape sticker 84', 25.00, 99, 'artwork_pics/stickers/image 84.png', 2, 3),
(159, 'XP Bliss 85', 'Nostalgic landscape sticker 85', 25.00, 100, 'artwork_pics/stickers/image 85.png', 3, 3),
(160, 'XP Bliss 86', 'Nostalgic landscape sticker 86', 25.00, 100, 'artwork_pics/stickers/image 86.png', 1, 3),
(161, 'XP Bliss 87', 'Nostalgic landscape sticker 87', 25.00, 100, 'artwork_pics/stickers/image 87.png', 2, 3),
(162, 'XP Bliss 88', 'Nostalgic landscape sticker 88', 25.00, 99, 'artwork_pics/stickers/image 88.png', 3, 3),
(163, 'XP Bliss 89', 'Nostalgic landscape sticker 89', 25.00, 100, 'artwork_pics/stickers/image 89.png', 1, 3),
(164, 'XP Bliss 90', 'Nostalgic landscape sticker 90', 25.00, 100, 'artwork_pics/stickers/image 90.png', 2, 3),
(165, 'Beabadoobee Pin', 'Artist-themed circular button pin', 65.00, 49, 'artwork_pics/pins/image 66.png', 1, 4),
(166, 'Apple Core Pin', 'Graphic apple illustration pin', 50.00, 18, 'artwork_pics/pins/image 72.png', 2, 4),
(167, 'Void Cat Pin', 'Black cat portrait button pin', 55.00, 39, 'artwork_pics/pins/image 67.png', 3, 4),
(168, 'Ginger Cat Pin', 'Ginger cat portrait button pin', 55.00, 39, 'artwork_pics/pins/image 68.png', 1, 4),
(169, 'Tomorrow Moves Pin', 'Red typography conceptual pin', 60.00, 23, 'artwork_pics/pins/image 69.png', 2, 4),
(170, 'I Heart Bea Pin', 'Fan-merch style heart pin', 65.00, 49, 'artwork_pics/pins/image 70.png', 3, 4),
(171, 'Bea Portrait Pin', 'Minimalist artist portrait pin', 65.00, 27, 'artwork_pics/pins/image 71.png', 1, 4),
(172, 'Jeff the Killer Charm', 'Spooky stylized character keychain', 180.00, 14, 'artwork_pics/keychains/Jeff.png', 1, 5),
(173, 'Marceline Charm', 'Vampire Queen acrylic keychain', 220.00, 18, 'artwork_pics/keychains/Marceline.png', 2, 5),
(174, 'Princess Bubblegum Charm', 'Pink royalty acrylic keychain', 220.00, 17, 'artwork_pics/keychains/PB.png', 3, 5),
(175, 'KuroNeko Charm', 'Chibi black cat acrylic keychain', 150.00, 27, 'artwork_pics/keychains/KuroNeko.png', 1, 5),
(176, 'ShiroNeko Charm', 'Chibi white cat acrylic keychain', 150.00, 30, 'artwork_pics/keychains/ShiroNeko.png', 2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `REVIEW_ID` int(11) NOT NULL,
  `REVIEW_RATING` int(11) NOT NULL,
  `REVIEW_DESCRIPTION` longtext DEFAULT NULL,
  `REVIEW_IMAGE` varchar(100) DEFAULT NULL,
  `DATE_CREATED` datetime(6) NOT NULL,
  `PRODUCT_ID` int(11) NOT NULL,
  `USER_ID` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shipment`
--

CREATE TABLE `shipment` (
  `SHIPMENT_ID` int(11) NOT NULL,
  `SHIPMENT_DATE` date DEFAULT NULL,
  `SHIPMENT_COMPANY` varchar(100) DEFAULT NULL,
  `SHIPMENT_STATUS` varchar(50) NOT NULL,
  `ADDRESS_ID` int(11) DEFAULT NULL,
  `DATE_ARRIVED` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shipment`
--

INSERT INTO `shipment` (`SHIPMENT_ID`, `SHIPMENT_DATE`, `SHIPMENT_COMPANY`, `SHIPMENT_STATUS`, `ADDRESS_ID`, `DATE_ARRIVED`) VALUES
(19, NULL, 'Bicol Express Courier', 'Arrived', 1, NULL),
(20, NULL, 'Bicol Express Courier', 'Arrived', 1, NULL),
(21, NULL, 'Bicol Express Courier', 'Arrived', 5, NULL),
(22, NULL, 'Bicol Express Courier', 'Cancelled', 5, NULL),
(23, NULL, 'Bicol Express Courier', 'Prepared', 5, NULL),
(24, '2026-05-19', 'Bicol Express Courier', 'In Transit', 5, NULL),
(25, NULL, 'Bicol Express Courier', 'Preparing', 5, NULL),
(26, NULL, 'Bicol Express Courier', 'Preparing', NULL, NULL),
(27, '2026-05-19', 'Bicol Express Courier', 'In Transit', 5, NULL),
(28, '2026-05-19', 'Bicol Express Courier', 'In Transit', 10, NULL),
(29, NULL, 'Bicol Express Courier', 'Cancelled', 10, NULL),
(30, '2026-05-19', 'Bicol Express Courier', 'Arrived', 10, NULL),
(46, NULL, 'Bicol Express Courier', 'Preparing', 5, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `supply_inventory`
--

CREATE TABLE `supply_inventory` (
  `SUPPLY_ID` int(11) NOT NULL,
  `PROD_ID` int(11) NOT NULL,
  `SUPPLIED_DATE` datetime NOT NULL DEFAULT current_timestamp(),
  `SUPPLIED_QTY` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supply_inventory`
--

INSERT INTO `supply_inventory` (`SUPPLY_ID`, `PROD_ID`, `SUPPLIED_DATE`, `SUPPLIED_QTY`) VALUES
(1, 112, '2026-04-24 09:10:50', 20),
(2, 113, '2026-04-24 09:10:50', 15),
(3, 114, '2026-04-24 09:10:50', 10),
(4, 115, '2026-04-24 09:10:50', 25),
(5, 116, '2026-04-24 09:10:50', 5),
(6, 117, '2026-04-24 09:10:50', 8),
(7, 118, '2026-04-24 09:10:50', 5),
(8, 119, '2026-04-24 09:10:50', 12),
(9, 120, '2026-04-24 09:10:50', 1),
(10, 121, '2026-04-24 09:10:50', 3),
(11, 122, '2026-04-24 09:10:50', 1),
(12, 123, '2026-04-24 09:10:50', 5),
(13, 124, '2026-04-24 09:10:50', 10),
(14, 125, '2026-04-24 09:10:50', 2),
(15, 126, '2026-04-24 09:10:50', 1),
(16, 127, '2026-04-24 09:10:50', 4),
(17, 128, '2026-04-24 09:10:50', 6),
(18, 129, '2026-04-24 09:10:50', 1),
(19, 130, '2026-04-24 09:10:50', 50),
(20, 131, '2026-04-24 09:10:50', 0),
(21, 132, '2026-04-24 09:10:50', 30),
(22, 133, '2026-04-24 09:10:50', 20),
(23, 134, '2026-04-24 09:10:50', 25),
(24, 135, '2026-04-24 09:10:50', 35),
(25, 136, '2026-04-24 09:10:50', 60),
(26, 137, '2026-04-24 09:10:50', 60),
(27, 138, '2026-04-24 09:10:50', 60),
(28, 139, '2026-04-24 09:10:50', 100),
(29, 140, '2026-04-24 09:10:50', 100),
(30, 141, '2026-04-24 09:10:50', 80),
(31, 142, '2026-04-24 09:10:50', 100),
(32, 143, '2026-04-24 09:10:50', 100),
(33, 144, '2026-04-24 09:10:50', 100),
(34, 145, '2026-04-24 09:10:50', 100),
(35, 146, '2026-04-24 09:10:50', 100),
(36, 147, '2026-04-24 09:10:50', 100),
(37, 148, '2026-04-24 09:10:50', 100),
(38, 149, '2026-04-24 09:10:50', 99),
(39, 150, '2026-04-24 09:10:50', 100),
(40, 151, '2026-04-24 09:10:50', 100),
(41, 152, '2026-04-24 09:10:50', 100),
(42, 153, '2026-04-24 09:10:50', 100),
(43, 154, '2026-04-24 09:10:50', 100),
(44, 155, '2026-04-24 09:10:50', 100),
(45, 156, '2026-04-24 09:10:50', 100),
(46, 157, '2026-04-24 09:10:50', 100),
(47, 158, '2026-04-24 09:10:50', 100),
(48, 159, '2026-04-24 09:10:50', 100),
(49, 160, '2026-04-24 09:10:50', 100),
(50, 161, '2026-04-24 09:10:50', 100),
(51, 162, '2026-04-24 09:10:50', 100),
(52, 163, '2026-04-24 09:10:50', 100),
(53, 164, '2026-04-24 09:10:50', 100),
(54, 165, '2026-04-24 09:10:50', 50),
(55, 166, '2026-04-24 09:10:50', 25),
(56, 167, '2026-04-24 09:10:50', 40),
(57, 168, '2026-04-24 09:10:50', 40),
(58, 169, '2026-04-24 09:10:50', 25),
(59, 170, '2026-04-24 09:10:50', 50),
(60, 171, '2026-04-24 09:10:50', 30),
(61, 172, '2026-04-24 09:10:50', 15),
(62, 173, '2026-04-24 09:10:50', 20),
(63, 174, '2026-04-24 09:10:50', 20),
(64, 175, '2026-04-24 09:10:50', 30),
(65, 176, '2026-04-24 09:10:50', 30),
(128, 176, '2026-04-24 01:18:15', 4),
(129, 176, '2026-04-24 01:18:42', 5),
(130, 112, '2026-04-24 01:19:47', 5);

-- --------------------------------------------------------

--
-- Table structure for table `user_vouchers`
--

CREATE TABLE `user_vouchers` (
  `id` bigint(20) NOT NULL,
  `IS_USED` tinyint(1) NOT NULL,
  `DATE_CLAIMED` datetime(6) NOT NULL,
  `DATE_USED` datetime(6) DEFAULT NULL,
  `USER_ID` bigint(20) NOT NULL,
  `VOUCHER_ID` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_vouchers`
--

INSERT INTO `user_vouchers` (`id`, `IS_USED`, `DATE_CLAIMED`, `DATE_USED`, `USER_ID`, `VOUCHER_ID`) VALUES
(2, 0, '2026-05-18 18:29:10.363756', NULL, 13, 2),
(3, 0, '2026-05-18 18:29:10.367912', NULL, 13, 3),
(14, 0, '2026-05-23 04:20:00.864799', NULL, 19, 2),
(15, 0, '2026-05-23 04:20:00.866283', NULL, 19, 3),
(16, 0, '2026-05-24 04:08:11.647428', NULL, 20, 2),
(17, 0, '2026-05-24 04:08:11.651001', NULL, 20, 3);

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) NOT NULL,
  `VOUCHER_CODE` varchar(50) NOT NULL,
  `VOUCHER_TYPE` varchar(20) NOT NULL,
  `DISCOUNT_PERCENT` decimal(5,2) NOT NULL,
  `FREE_SHIPPING` tinyint(1) NOT NULL,
  `IS_ACTIVE` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `VOUCHER_CODE`, `VOUCHER_TYPE`, `DISCOUNT_PERCENT`, `FREE_SHIPPING`, `IS_ACTIVE`) VALUES
(2, 'WELCOME5', 'welcome', 5.00, 0, 1),
(3, 'FREESHIP', 'welcome', 0.00, 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `address`
--
ALTER TABLE `address`
  ADD PRIMARY KEY (`ADDRESS_ID`),
  ADD KEY `address_USER_ID_11af6b0d_fk_auth_user_id` (`USER_ID`);

--
-- Indexes for table `artist`
--
ALTER TABLE `artist`
  ADD PRIMARY KEY (`ARTIST_ID`);

--
-- Indexes for table `artist_application`
--
ALTER TABLE `artist_application`
  ADD PRIMARY KEY (`APPLICATION_ID`);

--
-- Indexes for table `artist_application_products`
--
ALTER TABLE `artist_application_products`
  ADD PRIMARY KEY (`APPLICATION_PRODUCT_ID`),
  ADD KEY `APPLICATION_ID` (`APPLICATION_ID`),
  ADD KEY `CATEGORY_ID` (`CATEGORY_ID`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_user_id_752b0e2b_fk_auth_user_id` (`user_id`);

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
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `PHONE_NUMBER` (`PHONE_NUMBER`);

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
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`CART_ID`),
  ADD UNIQUE KEY `USER_ID` (`USER_ID`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cart_items_CART_ID_PRODUCT_ID_0a2693a1_uniq` (`CART_ID`,`PRODUCT_ID`),
  ADD KEY `cart_items_PRODUCT_ID_db974dfb_fk_product_PROD_ID` (`PRODUCT_ID`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`CATEGORY_ID`);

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
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`LIKE_ID`),
  ADD KEY `likes_PRODUCT_ID_611e10b7_fk_product_PROD_ID` (`PRODUCT_ID`),
  ADD KEY `likes_USER_ID_54bf1d17_fk_auth_user_id` (`USER_ID`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_artist_id_095ea839_fk_artist_ARTIST_ID` (`artist_id`),
  ADD KEY `notifications_order_id_2e72753f_fk_orders_ORDER_ID` (`order_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`ORDER_ID`),
  ADD UNIQUE KEY `PAYMENT_ID` (`PAYMENT_ID`),
  ADD UNIQUE KEY `SHIPMENT_ID` (`SHIPMENT_ID`),
  ADD KEY `orders_USER_ID_51d80520_fk_auth_user_id` (`USER_ID`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_details_ORDER_ID_PROD_ID_2e612b27_uniq` (`ORDER_ID`,`PROD_ID`),
  ADD KEY `order_details_PROD_ID_b9c40d9b_fk_product_PROD_ID` (`PROD_ID`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`PAYMENT_ID`);

--
-- Indexes for table `popular_ads`
--
ALTER TABLE `popular_ads`
  ADD PRIMARY KEY (`AD_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`PROD_ID`),
  ADD KEY `product_CATEGORY_ID_16085c4a_fk_category_CATEGORY_ID` (`CATEGORY_ID`),
  ADD KEY `product_ARTIST_ID_16822266_fk_artist_ARTIST_ID` (`ARTIST_ID`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`REVIEW_ID`),
  ADD KEY `review_PRODUCT_ID_35582ebe_fk_product_PROD_ID` (`PRODUCT_ID`),
  ADD KEY `review_USER_ID_ff47cfc1_fk_auth_user_id` (`USER_ID`);

--
-- Indexes for table `shipment`
--
ALTER TABLE `shipment`
  ADD PRIMARY KEY (`SHIPMENT_ID`),
  ADD KEY `shipment_ADDRESS_ID_ae7cd22f_fk_address_ADDRESS_ID` (`ADDRESS_ID`);

--
-- Indexes for table `supply_inventory`
--
ALTER TABLE `supply_inventory`
  ADD PRIMARY KEY (`SUPPLY_ID`),
  ADD KEY `PROD_ID` (`PROD_ID`);

--
-- Indexes for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_vouchers_USER_ID_5cc96c17_fk_auth_user_id` (`USER_ID`),
  ADD KEY `user_vouchers_VOUCHER_ID_e1d17255_fk_vouchers_id` (`VOUCHER_ID`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `VOUCHER_CODE` (`VOUCHER_CODE`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `address`
--
ALTER TABLE `address`
  MODIFY `ADDRESS_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `artist`
--
ALTER TABLE `artist`
  MODIFY `ARTIST_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `artist_application`
--
ALTER TABLE `artist_application`
  MODIFY `APPLICATION_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `artist_application_products`
--
ALTER TABLE `artist_application_products`
  MODIFY `APPLICATION_PRODUCT_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `CART_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `CATEGORY_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `LIKE_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `ORDER_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `PAYMENT_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `popular_ads`
--
ALTER TABLE `popular_ads`
  MODIFY `AD_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `PROD_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=197;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `REVIEW_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `shipment`
--
ALTER TABLE `shipment`
  MODIFY `SHIPMENT_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `supply_inventory`
--
ALTER TABLE `supply_inventory`
  MODIFY `SUPPLY_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=153;

--
-- AUTO_INCREMENT for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `address`
--
ALTER TABLE `address`
  ADD CONSTRAINT `address_USER_ID_11af6b0d_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `artist_application_products`
--
ALTER TABLE `artist_application_products`
  ADD CONSTRAINT `artist_application_products_ibfk_1` FOREIGN KEY (`APPLICATION_ID`) REFERENCES `artist_application` (`APPLICATION_ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `artist_application_products_ibfk_2` FOREIGN KEY (`CATEGORY_ID`) REFERENCES `category` (`CATEGORY_ID`) ON DELETE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_user_id_752b0e2b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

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
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_USER_ID_161e3a11_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_CART_ID_39199b47_fk_cart_CART_ID` FOREIGN KEY (`CART_ID`) REFERENCES `cart` (`CART_ID`),
  ADD CONSTRAINT `cart_items_PRODUCT_ID_db974dfb_fk_product_PROD_ID` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `product` (`PROD_ID`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `likes_PRODUCT_ID_611e10b7_fk_product_PROD_ID` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `product` (`PROD_ID`),
  ADD CONSTRAINT `likes_USER_ID_54bf1d17_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_artist_id_095ea839_fk_artist_ARTIST_ID` FOREIGN KEY (`artist_id`) REFERENCES `artist` (`ARTIST_ID`),
  ADD CONSTRAINT `notifications_order_id_2e72753f_fk_orders_ORDER_ID` FOREIGN KEY (`order_id`) REFERENCES `orders` (`ORDER_ID`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_PAYMENT_ID_4cdc5890_fk_payment_PAYMENT_ID` FOREIGN KEY (`PAYMENT_ID`) REFERENCES `payment` (`PAYMENT_ID`),
  ADD CONSTRAINT `orders_SHIPMENT_ID_1152e60e_fk_shipment_SHIPMENT_ID` FOREIGN KEY (`SHIPMENT_ID`) REFERENCES `shipment` (`SHIPMENT_ID`),
  ADD CONSTRAINT `orders_USER_ID_51d80520_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ORDER_ID_4382ba68_fk_orders_ORDER_ID` FOREIGN KEY (`ORDER_ID`) REFERENCES `orders` (`ORDER_ID`),
  ADD CONSTRAINT `order_details_PROD_ID_b9c40d9b_fk_product_PROD_ID` FOREIGN KEY (`PROD_ID`) REFERENCES `product` (`PROD_ID`);

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ARTIST_ID_16822266_fk_artist_ARTIST_ID` FOREIGN KEY (`ARTIST_ID`) REFERENCES `artist` (`ARTIST_ID`),
  ADD CONSTRAINT `product_CATEGORY_ID_16085c4a_fk_category_CATEGORY_ID` FOREIGN KEY (`CATEGORY_ID`) REFERENCES `category` (`CATEGORY_ID`);

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_PRODUCT_ID_35582ebe_fk_product_PROD_ID` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `product` (`PROD_ID`),
  ADD CONSTRAINT `review_USER_ID_ff47cfc1_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `shipment`
--
ALTER TABLE `shipment`
  ADD CONSTRAINT `shipment_ADDRESS_ID_ae7cd22f_fk_address_ADDRESS_ID` FOREIGN KEY (`ADDRESS_ID`) REFERENCES `address` (`ADDRESS_ID`);

--
-- Constraints for table `supply_inventory`
--
ALTER TABLE `supply_inventory`
  ADD CONSTRAINT `supply_inventory_ibfk_1` FOREIGN KEY (`PROD_ID`) REFERENCES `product` (`PROD_ID`) ON DELETE CASCADE;

--
-- Constraints for table `user_vouchers`
--
ALTER TABLE `user_vouchers`
  ADD CONSTRAINT `user_vouchers_USER_ID_5cc96c17_fk_auth_user_id` FOREIGN KEY (`USER_ID`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `user_vouchers_VOUCHER_ID_e1d17255_fk_vouchers_id` FOREIGN KEY (`VOUCHER_ID`) REFERENCES `vouchers` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
