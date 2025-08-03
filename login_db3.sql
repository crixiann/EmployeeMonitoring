-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 03, 2025 at 02:52 PM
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
-- Database: `login_db3`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `time_in` datetime DEFAULT NULL,
  `time_out` datetime DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Present'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `user_id`, `date`, `time_in`, `time_out`, `status`) VALUES
(26, 13, '2025-07-13', NULL, NULL, 'Absent'),
(27, 14, '2025-07-13', NULL, NULL, 'Absent'),
(28, 15, '2025-07-13', NULL, NULL, 'Absent'),
(29, 3, '2025-07-14', NULL, NULL, 'Absent'),
(30, 10, '2025-07-14', NULL, NULL, 'Absent'),
(31, 11, '2025-07-14', NULL, NULL, 'Absent'),
(32, 12, '2025-07-14', NULL, NULL, 'Absent'),
(33, 13, '2025-07-14', NULL, NULL, 'Absent'),
(34, 14, '2025-07-14', NULL, NULL, 'Absent'),
(35, 15, '2025-07-14', NULL, NULL, 'Absent'),
(36, 3, '2025-07-15', NULL, NULL, 'Absent'),
(37, 10, '2025-07-15', NULL, NULL, 'Absent'),
(38, 11, '2025-07-15', NULL, NULL, 'Absent'),
(39, 12, '2025-07-15', NULL, NULL, 'Absent'),
(40, 13, '2025-07-15', NULL, NULL, 'Absent'),
(41, 14, '2025-07-15', NULL, NULL, 'Absent'),
(42, 15, '2025-07-15', NULL, NULL, 'Absent'),
(43, 3, '2025-07-16', NULL, NULL, 'Absent'),
(44, 10, '2025-07-16', NULL, '2025-07-16 21:29:24', 'Absent'),
(45, 11, '2025-07-16', NULL, NULL, 'Absent'),
(46, 12, '2025-07-16', NULL, NULL, 'Absent'),
(47, 13, '2025-07-16', NULL, NULL, 'Absent'),
(48, 14, '2025-07-16', NULL, NULL, 'Absent'),
(49, 15, '2025-07-16', NULL, NULL, 'Absent'),
(50, 3, '2025-07-18', NULL, NULL, 'Absent'),
(51, 10, '2025-07-18', NULL, NULL, 'Absent'),
(52, 11, '2025-07-18', NULL, NULL, 'Absent'),
(53, 12, '2025-07-18', NULL, NULL, 'Absent'),
(54, 13, '2025-07-18', NULL, NULL, 'Absent'),
(55, 14, '2025-07-18', NULL, NULL, 'Absent'),
(56, 15, '2025-07-18', NULL, NULL, 'Absent'),
(57, 10, '2025-07-22', '2025-07-22 20:07:12', '2025-07-22 20:07:13', 'Present'),
(58, 3, '2025-07-22', NULL, NULL, 'Absent'),
(59, 11, '2025-07-22', NULL, NULL, 'Absent'),
(60, 12, '2025-07-22', NULL, NULL, 'Absent'),
(61, 13, '2025-07-22', NULL, NULL, 'Absent'),
(62, 14, '2025-07-22', NULL, NULL, 'Absent'),
(63, 15, '2025-07-22', NULL, NULL, 'Absent'),
(64, 3, '2025-07-23', NULL, NULL, 'Absent'),
(65, 10, '2025-07-23', NULL, NULL, 'Absent'),
(66, 11, '2025-07-23', NULL, NULL, 'Absent'),
(67, 12, '2025-07-23', NULL, NULL, 'Absent'),
(68, 13, '2025-07-23', NULL, NULL, 'Absent'),
(69, 14, '2025-07-23', NULL, '2025-07-23 11:02:05', 'Absent'),
(70, 15, '2025-07-23', NULL, NULL, 'Absent'),
(72, 18, '2025-07-23', NULL, NULL, 'Absent'),
(73, 10, '2025-07-24', '2025-07-24 10:22:41', NULL, 'Present'),
(74, 14, '2025-07-24', '2025-07-24 10:23:13', NULL, 'Present'),
(75, 11, '2025-07-24', '2025-07-24 10:23:42', NULL, 'Present'),
(76, 18, '2025-07-24', '2025-07-24 10:23:59', NULL, 'Present'),
(77, 3, '2025-07-24', NULL, NULL, 'Absent'),
(78, 12, '2025-07-24', NULL, NULL, 'Absent'),
(79, 13, '2025-07-24', NULL, NULL, 'Absent'),
(80, 15, '2025-07-24', NULL, NULL, 'Absent'),
(82, 20, '2025-07-24', NULL, NULL, 'Absent'),
(83, 3, '2025-08-03', NULL, NULL, 'Absent'),
(84, 10, '2025-08-03', NULL, NULL, 'Absent'),
(85, 11, '2025-08-03', NULL, NULL, 'Absent'),
(86, 12, '2025-08-03', NULL, NULL, 'Absent'),
(87, 13, '2025-08-03', NULL, NULL, 'Absent'),
(88, 14, '2025-08-03', NULL, NULL, 'Absent'),
(89, 15, '2025-08-03', NULL, NULL, 'Absent'),
(90, 18, '2025-08-03', NULL, NULL, 'Absent'),
(91, 20, '2025-08-03', NULL, NULL, 'Absent');

-- --------------------------------------------------------

--
-- Table structure for table `event_logs`
--

CREATE TABLE `event_logs` (
  `id` int(11) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `event_type` varchar(50) NOT NULL,
  `initiated_by` varchar(100) NOT NULL,
  `geoip` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_logs`
--

INSERT INTO `event_logs` (`id`, `timestamp`, `event_type`, `initiated_by`, `geoip`) VALUES
(1, '2025-07-11 04:52:47', 'User_password_expired', 'Jake', '::1'),
(2, '2025-07-11 05:16:19', 'User_account_expire', 'Jake', '::1'),
(3, '2025-07-11 05:16:55', 'User_login_attempt', 'Christian Dacles', '::1'),
(4, '2025-07-11 05:29:32', 'User_login_attempt', 'yanyan', '::1'),
(6, '2025-07-11 06:05:04', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(8, '2025-07-11 06:22:19', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(9, '2025-07-11 06:42:28', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(10, '2025-07-11 07:04:15', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(11, '2025-07-11 07:05:38', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(12, '2025-07-11 07:06:10', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(13, '2025-07-11 07:08:45', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(14, '2025-07-11 07:21:43', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(15, '2025-07-11 07:25:15', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(16, '2025-07-11 07:25:44', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(17, '2025-07-11 07:31:48', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(18, '2025-07-11 07:36:31', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(19, '2025-07-11 07:44:00', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(20, '2025-07-11 07:44:54', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(21, '2025-07-11 07:45:04', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(22, '2025-07-11 08:05:37', 'User_login_attempt', 'Jm', 'Localhost (No Location)'),
(23, '2025-07-11 08:05:51', 'User_login_attempt', 'JM', 'Localhost (No Location)'),
(24, '2025-07-11 08:06:09', 'User_login_attempt', 'JM', 'Localhost (No Location)'),
(25, '2025-07-11 08:08:03', 'User_login_attempt', 'Bernz', 'Localhost (No Location)'),
(26, '2025-07-11 08:08:32', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(27, '2025-07-11 08:16:02', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(28, '2025-07-11 08:54:14', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(29, '2025-07-11 09:24:04', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(30, '2025-07-13 13:25:33', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(31, '2025-07-14 05:20:15', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(32, '2025-07-14 06:40:38', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(33, '2025-07-14 06:49:46', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(34, '2025-07-14 15:09:39', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(35, '2025-07-14 15:21:15', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(36, '2025-07-14 15:55:29', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(37, '2025-07-14 15:55:43', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(38, '2025-07-14 15:56:58', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(39, '2025-07-14 17:13:39', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(40, '2025-07-14 18:31:57', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(41, '2025-07-15 01:36:31', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(42, '2025-07-15 01:43:15', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(43, '2025-07-15 07:44:23', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(44, '2025-07-15 07:45:38', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(45, '2025-07-15 07:47:20', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(46, '2025-07-15 12:12:53', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(47, '2025-07-15 12:16:02', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(48, '2025-07-15 12:17:06', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(49, '2025-07-15 13:28:23', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(50, '2025-07-15 13:32:03', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(51, '2025-07-15 13:34:57', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(52, '2025-07-15 15:11:38', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(53, '2025-07-16 12:41:14', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(54, '2025-07-16 13:29:14', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(55, '2025-07-16 13:32:53', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(56, '2025-07-16 14:54:32', 'User_login_attempt', 'Christian', '::1'),
(57, '2025-07-16 14:55:25', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(58, '2025-07-18 03:04:40', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(59, '2025-07-18 03:18:18', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(60, '2025-07-18 03:25:08', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(61, '2025-07-18 04:21:08', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(62, '2025-07-18 05:11:25', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(63, '2025-07-18 05:39:10', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(64, '2025-07-22 12:07:29', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(65, '2025-07-22 12:24:14', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(66, '2025-07-22 13:29:42', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(67, '2025-07-22 13:40:43', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(68, '2025-07-23 02:45:40', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(69, '2025-07-23 02:53:02', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(70, '2025-07-23 02:59:52', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(71, '2025-07-23 03:05:44', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(72, '2025-07-23 03:06:23', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(73, '2025-07-23 03:09:09', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(74, '2025-07-23 03:09:28', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(75, '2025-07-23 03:10:16', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(76, '2025-07-23 03:14:47', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(77, '2025-07-23 03:30:53', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(78, '2025-07-23 03:39:45', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(79, '2025-07-23 03:43:50', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(80, '2025-07-23 03:43:57', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(81, '2025-07-23 03:44:08', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(82, '2025-07-23 03:48:04', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(83, '2025-07-23 03:48:53', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(84, '2025-07-23 04:03:59', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(85, '2025-07-23 04:04:35', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(86, '2025-07-23 04:04:55', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(87, '2025-07-23 04:05:28', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(88, '2025-07-23 04:05:58', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(89, '2025-07-23 05:48:34', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(90, '2025-07-23 05:51:31', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(91, '2025-07-23 06:07:22', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(92, '2025-07-23 06:36:10', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(93, '2025-07-23 07:41:28', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(94, '2025-07-23 07:41:51', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(95, '2025-07-23 07:54:33', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(96, '2025-07-23 07:58:51', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(97, '2025-07-23 08:01:22', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(98, '2025-07-23 08:02:01', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(99, '2025-07-23 08:09:14', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(100, '2025-07-23 08:33:13', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(101, '2025-07-23 08:33:42', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(102, '2025-07-23 08:34:26', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(103, '2025-07-23 08:42:01', 'User_login_attempt', 'bernz', 'Localhost (No Location)'),
(104, '2025-07-23 08:42:09', 'User_login_attempt', 'bernz', 'Localhost (No Location)'),
(105, '2025-07-23 08:43:09', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(106, '2025-07-23 09:06:12', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(107, '2025-07-23 09:09:24', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(108, '2025-07-23 09:10:55', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(109, '2025-07-23 09:11:02', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(110, '2025-07-23 09:48:33', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(111, '2025-07-23 12:22:14', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(112, '2025-07-23 12:22:32', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(113, '2025-07-23 13:44:57', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(114, '2025-07-23 14:07:03', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(115, '2025-07-23 14:25:27', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(116, '2025-07-23 15:22:15', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(117, '2025-07-23 15:32:00', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(118, '2025-07-23 15:32:40', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(119, '2025-07-23 15:33:12', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(120, '2025-07-23 16:08:05', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(121, '2025-07-23 16:25:52', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(122, '2025-07-23 16:28:37', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(123, '2025-07-23 16:39:11', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(124, '2025-07-23 17:46:49', 'User_password_expired', 'Crixiann', '::1'),
(125, '2025-07-23 17:46:49', 'User_account_expire', 'Crixiann', '::1'),
(126, '2025-07-23 17:47:26', 'User_password_expired', 'Crixiann', '::1'),
(127, '2025-07-23 17:47:26', 'User_account_expire', 'Crixiann', '::1'),
(128, '2025-07-23 17:54:59', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(129, '2025-07-23 18:09:54', 'User_password_expired', 'Crixiann', '::1'),
(130, '2025-07-23 18:09:54', 'User_account_expire', 'Crixiann', '::1'),
(131, '2025-07-23 18:59:30', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(132, '2025-07-23 19:13:39', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(133, '2025-07-23 19:24:42', 'Admin_login_attempt', 'admin', 'Localhost (No Location)'),
(134, '2025-07-24 02:22:38', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(135, '2025-07-24 02:23:10', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(136, '2025-07-24 02:23:40', 'User_login_attempt', 'Mary Ann', 'Localhost (No Location)'),
(137, '2025-07-24 02:23:55', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(138, '2025-07-24 02:24:15', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(139, '2025-07-24 02:32:41', 'User_login_attempt', 'Mary Ann', 'Localhost (No Location)'),
(140, '2025-07-24 02:33:42', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(141, '2025-07-24 02:58:57', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(142, '2025-07-24 02:59:16', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(143, '2025-07-24 03:03:21', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(144, '2025-07-24 03:15:55', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(145, '2025-07-24 03:22:47', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(146, '2025-07-24 03:23:34', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(147, '2025-07-24 03:25:22', 'User_login_attempt', 'Mary Ann', 'Localhost (No Location)'),
(148, '2025-07-24 03:26:18', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(149, '2025-07-24 03:28:41', 'User_login_attempt', 'Yanyan', 'Localhost (No Location)'),
(150, '2025-07-24 03:29:06', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(151, '2025-07-24 03:30:04', 'User_login_attempt', 'Yanyan', 'Localhost (No Location)'),
(152, '2025-07-24 03:30:23', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(153, '2025-07-24 03:34:00', 'User_login_attempt', 'Yanyan', 'Localhost (No Location)'),
(154, '2025-07-24 03:34:16', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(155, '2025-07-24 03:37:02', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(156, '2025-07-24 03:37:15', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(157, '2025-07-24 03:39:18', 'User_login_attempt', 'Mary Ann', 'Localhost (No Location)'),
(158, '2025-07-24 03:40:23', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(159, '2025-07-24 03:43:49', 'User_login_attempt', 'Yanyan', 'Localhost (No Location)'),
(160, '2025-07-24 03:45:11', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(161, '2025-07-24 05:47:08', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(162, '2025-07-24 05:50:20', 'User_login_attempt', 'Crixiann', 'Localhost (No Location)'),
(163, '2025-07-24 05:51:17', 'User_login_attempt', 'Christian Dacles', 'Localhost (No Location)'),
(164, '2025-07-24 05:52:19', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(165, '2025-07-24 06:12:17', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(166, '2025-07-24 06:13:06', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(167, '2025-07-24 06:13:15', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(168, '2025-07-24 06:25:19', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(169, '2025-07-24 06:25:32', 'User_login_attempt', 'yanyan', 'Localhost (No Location)'),
(170, '2025-07-24 06:28:38', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(171, '2025-07-24 06:34:39', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(172, '2025-08-03 10:55:13', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)'),
(173, '2025-08-03 12:51:05', 'Admin_login_attempt', 'Admin', 'Localhost (No Location)');

-- --------------------------------------------------------

--
-- Table structure for table `geo_logs`
--

CREATE TABLE `geo_logs` (
  `id` int(11) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `region` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `isp` varchar(255) DEFAULT NULL,
  `platform` varchar(50) DEFAULT NULL,
  `logged_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leaves`
--

CREATE TABLE `leaves` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `leave_type` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `reason` text NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leaves`
--

INSERT INTO `leaves` (`id`, `user_id`, `leave_type`, `start_date`, `end_date`, `reason`, `status`, `created_at`) VALUES
(1, 14, 'Emergency', '2025-07-12', '2025-07-14', 'need to check up my lola', 'Approved', '2025-07-11 07:19:23'),
(2, 10, 'Vacation', '2025-07-14', '2025-07-18', 'we will go to in Boracay', 'Approved', '2025-07-11 07:26:09'),
(7, 10, 'Sick', '2025-07-16', '2025-07-17', 'sick', 'Approved', '2025-07-16 13:30:07'),
(8, 10, 'Vacation', '2025-07-23', '2025-07-23', 'sick', 'Rejected', '2025-07-23 02:59:28'),
(9, 18, 'Sick', '2025-07-26', '2025-07-28', 'I have a fever', 'Approved', '2025-07-24 03:15:39'),
(10, 18, 'Vacation', '2025-07-25', '2025-07-25', 'I will visit my family in the leyter', 'Approved', '2025-07-24 03:23:23'),
(11, 11, 'Emergency', '2025-07-25', '2025-07-31', 'may sakit po papa ko', 'Pending', '2025-07-24 03:26:10'),
(12, 10, 'Vacation', '2025-07-25', '2025-07-25', 'adada', 'Rejected', '2025-07-24 03:28:54');

-- --------------------------------------------------------

--
-- Table structure for table `login_history`
--

CREATE TABLE `login_history` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_history2`
--

CREATE TABLE `login_history2` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `platform_name` varchar(100) DEFAULT NULL,
  `login_time` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` varchar(255) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `task_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `message`, `is_read`, `created_at`, `task_id`) VALUES
(1, 14, 'Your leave application has been approved!', 1, '2025-07-11 07:22:09', NULL),
(2, 14, 'Your leave application has been approved!', 1, '2025-07-11 07:22:15', NULL),
(3, 14, 'Your leave application has been approved!', 1, '2025-07-11 07:23:38', NULL),
(4, 14, 'Your leave application has been approved!', 1, '2025-07-11 07:23:41', NULL),
(5, 14, 'Your leave application has been approved!', 1, '2025-07-11 07:25:04', NULL),
(6, 10, 'Your leave application has been approved!', 1, '2025-07-15 07:45:24', NULL),
(7, 10, 'Your leave application has been approved!', 1, '2025-07-22 13:29:56', NULL),
(9, 3, 'Task \'Find Record\' has been completed by yanyan', 0, '2025-07-23 16:07:41', NULL),
(10, 14, 'Task \'Find Record\' has been completed by yanyan', 1, '2025-07-23 16:07:41', NULL),
(11, 18, 'New task assigned: Website (Due: 2025-08-04)', 1, '2025-07-24 02:27:44', 7),
(12, 18, 'New task assigned: Website (Due: 2025-08-04)', 1, '2025-07-24 02:27:54', 8),
(13, 18, 'New task assigned: Website (Due: 2025-07-31)', 1, '2025-07-24 02:28:38', 9),
(14, 18, 'New task assigned: Website (Due: 2025-07-31)', 1, '2025-07-24 02:31:28', 10),
(15, 3, 'Task \'Website\' has been completed by Crixiann', 0, '2025-07-24 03:10:55', NULL),
(16, 14, 'Task \'Website\' has been completed by Crixiann', 0, '2025-07-24 03:10:55', NULL),
(17, 3, 'Crixiann Dacles submitted a leave request.', 0, '2025-07-24 03:15:39', NULL),
(18, 18, 'Your leave application has been approved!', 1, '2025-07-24 03:22:32', NULL),
(19, 3, 'Crixiann Dacles (@Crixiann) submitted a leave request.', 0, '2025-07-24 03:23:23', NULL),
(20, 3, 'Mary Ann Ragmac (@Mary Ann) submitted a leave request.', 0, '2025-07-24 03:26:10', NULL),
(21, 3, 'Christian Dacles (@yanyan) submitted a leave request.', 0, '2025-07-24 03:28:54', NULL),
(22, 10, 'Your leave application has been rejected.', 1, '2025-07-24 03:29:20', NULL),
(23, 18, 'Your leave application has been approved!', 0, '2025-07-24 03:36:37', NULL),
(24, 11, 'New task assigned: Portfolio (Due: 2025-07-31)', 0, '2025-07-24 03:38:47', 11),
(25, 10, 'You have received a new performance rating for task: Find Record. Rating: 5. Remarks: GOODJOB', 0, '2025-07-24 06:11:48', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `performance`
--

CREATE TABLE `performance` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `task_name` varchar(255) DEFAULT NULL,
  `status` enum('pending','in_progress','completed') DEFAULT 'pending',
  `time_spent_minutes` int(11) DEFAULT 0,
  `rating` int(1) DEFAULT NULL,
  `date_logged` date DEFAULT curdate(),
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `performance`
--

INSERT INTO `performance` (`id`, `user_id`, `task_name`, `status`, `time_spent_minutes`, `rating`, `date_logged`, `remarks`, `created_at`) VALUES
(1, 3, 'Find Record', 'completed', 45, 4, '0000-00-00', '', '2025-07-23 14:40:12'),
(2, 3, 'Find Record', 'completed', 45, 4, '2025-07-23', '', '2025-07-23 14:46:14'),
(3, 10, 'Find Record', 'pending', 45, 5, '0000-00-00', 'GOODJOB', '2025-07-24 06:11:48');

-- --------------------------------------------------------

--
-- Table structure for table `performance_reports`
--

CREATE TABLE `performance_reports` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `month` varchar(20) DEFAULT NULL,
  `days_present` int(11) DEFAULT NULL,
  `total_working_days` int(11) DEFAULT NULL,
  `tasks_completed` int(11) DEFAULT NULL,
  `tasks_assigned` int(11) DEFAULT NULL,
  `behavior_score` float DEFAULT NULL,
  `attendance_score` float GENERATED ALWAYS AS (`days_present` / `total_working_days` * 100) STORED,
  `task_score` float GENERATED ALWAYS AS (`tasks_completed` / `tasks_assigned` * 100) STORED,
  `overall_score` float GENERATED ALWAYS AS (round((`days_present` / `total_working_days` * 100 + `tasks_completed` / `tasks_assigned` * 100 + `behavior_score`) / 3,2)) STORED,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `performance_reports`
--

INSERT INTO `performance_reports` (`id`, `user_id`, `month`, `days_present`, `total_working_days`, `tasks_completed`, `tasks_assigned`, `behavior_score`, `created_at`) VALUES
(1, 10, '2025-07', 5, 5, 0, 1, 0.14, '2025-07-15 16:02:12');

-- --------------------------------------------------------

--
-- Table structure for table `platform_usage`
--

CREATE TABLE `platform_usage` (
  `id` int(11) NOT NULL,
  `platform_name` varchar(50) DEFAULT NULL,
  `user_count` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `platform_usage`
--

INSERT INTO `platform_usage` (`id`, `platform_name`, `user_count`) VALUES
(1, 'Windows', 9),
(2, 'macOS', 0),
(3, 'Android', 0),
(4, 'iOS', 0);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `manager_id` int(11) NOT NULL,
  `deadline` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `role_name` varchar(100) NOT NULL,
  `permissions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `role_name`, `permissions`, `created_at`) VALUES
(1, 'Admin', 'create,read,update,delete', '2025-06-22 14:26:30'),
(2, 'Employee', 'read,update,delete', '2025-06-22 14:27:08'),
(3, 'Manager', 'update,delete', '2025-06-22 15:16:21'),
(4, 'staff', 'view', '2025-07-10 14:42:39');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `two_factor_enabled` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `two_factor_enabled`) VALUES
(1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `system_logs`
--

CREATE TABLE `system_logs` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL,
  `timestamp` datetime NOT NULL,
  `user_created_at` datetime DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `account_status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_logs`
--

INSERT INTO `system_logs` (`id`, `username`, `status`, `timestamp`, `user_created_at`, `action`, `description`, `ip_address`, `account_status`) VALUES
(1, 'admin', 'Success', '2025-07-04 17:46:24', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(2, 'admin', 'Success', '2025-07-04 17:46:36', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(3, 'admin', 'Success', '2025-07-04 18:08:45', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(4, 'admin', 'Success', '2025-07-04 18:08:51', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(5, 'admin', 'Success', '2025-07-04 19:16:40', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(6, 'admin', 'Success', '2025-07-04 19:17:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(7, 'yanyan', 'Success', '2025-07-04 19:31:44', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(8, 'admin', 'Success', '2025-07-05 05:58:54', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(9, 'admin', 'Success', '2025-07-05 05:59:07', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(10, 'Admin', 'Success', '2025-07-05 06:13:02', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(11, 'Admin', 'Success', '2025-07-05 06:14:34', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(12, 'Admin', 'Success', '2025-07-05 06:15:56', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': role from \'\' to \'manager\'', '::1', 'Active'),
(13, 'Admin', 'Success', '2025-07-05 06:16:55', '2025-06-22 18:08:22', 'Create User', 'Created new user \'Christian Dacles\' with role \'manager\' and permissions: read,update', '::1', 'Active'),
(14, 'Admin', 'Success', '2025-07-05 06:23:06', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian Dacles\': role from \'\' to \'manager\'', '::1', 'Active'),
(15, 'Admin', 'Success', '2025-07-05 06:27:08', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian\': no changes', '::1', 'Active'),
(16, 'Admin', 'Success', '2025-07-05 06:27:21', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian Dacles\': no changes', '::1', 'Active'),
(17, 'Admin', 'Success', '2025-07-05 06:27:29', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian\': no changes', '::1', 'Active'),
(18, 'Admin', 'Success', '2025-07-05 06:28:10', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'JM\': no changes', '::1', 'Active'),
(19, 'Admin', 'Success', '2025-07-05 06:28:44', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': password updated', '::1', 'Active'),
(20, 'Admin', 'Success', '2025-07-05 06:28:53', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': no changes', '::1', 'Active'),
(21, 'Admin', 'Success', '2025-07-05 06:29:05', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(22, 'Admin', 'Success', '2025-07-05 06:29:57', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Mary Ann\': password updated', '::1', 'Active'),
(23, 'Admin', 'Success', '2025-07-05 06:30:52', '2025-06-22 18:08:22', 'Create User', 'Created new user \'Bernz\' with role \'employee\' and permissions: read', '::1', 'Active'),
(24, 'Christian Dacles', 'Success', '2025-07-05 06:33:08', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(25, 'admin', 'Success', '2025-07-05 06:34:01', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(26, 'admin', 'Success', '2025-07-05 06:34:17', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(27, 'Admin', 'Success', '2025-07-05 06:35:05', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian Dacles\': no changes', '::1', 'Active'),
(28, 'yanyan', 'Success', '2025-07-05 06:55:21', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(29, 'admin', 'Success', '2025-07-05 06:56:04', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(30, 'admin', 'Success', '2025-07-05 06:56:13', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(31, 'admin', 'Success', '2025-07-06 06:37:19', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(32, 'admin', 'Success', '2025-07-06 06:37:25', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(33, 'Admin', 'Success', '2025-07-06 06:37:39', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': no changes', '::1', 'Active'),
(34, 'Admin', 'Success', '2025-07-06 06:38:20', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': no changes', '::1', 'Active'),
(35, 'admin', 'Success', '2025-07-07 09:32:08', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(36, 'admin', 'Success', '2025-07-07 09:32:27', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(37, 'yanyan', 'Success', '2025-07-07 09:53:17', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(38, 'admin', 'Success', '2025-07-07 09:53:39', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(39, 'admin', 'Success', '2025-07-07 09:53:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(40, 'Christian Dacles', 'Failed', '2025-07-07 10:03:41', '2025-07-05 12:16:55', 'Login', 'Invalid password attempt', '::1', 'Active'),
(41, 'Christian Dacles', 'Success', '2025-07-07 10:03:54', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(42, 'admin', 'Success', '2025-07-07 16:56:58', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(43, 'admin', 'Success', '2025-07-07 16:57:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(44, 'Christian Dacles', 'Success', '2025-07-07 17:13:32', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(45, 'admin', 'Success', '2025-07-07 17:13:57', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(46, 'admin', 'Success', '2025-07-07 17:14:17', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(47, 'Admin', 'Success', '2025-07-07 17:38:47', '2025-06-22 18:08:22', 'Create Employee', 'Created new employee \'Christy Gin Dedil\' in department \'IT\' with role \'employee\' and username \'Christy\'', '::1', 'Active'),
(48, 'admin', 'Success', '2025-07-07 18:17:56', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(49, 'admin', 'Success', '2025-07-07 18:18:22', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(50, 'admin', 'Success', '2025-07-07 18:31:28', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(51, 'admin', 'Success', '2025-07-07 18:31:40', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(52, 'admin', 'Success', '2025-07-08 03:59:06', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(53, 'admin', 'Success', '2025-07-08 03:59:12', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(54, 'admin', 'Success', '2025-07-08 04:00:35', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(55, 'admin', 'Success', '2025-07-08 04:01:00', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(56, 'admin', 'Success', '2025-07-08 04:02:17', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(57, 'admin', 'Success', '2025-07-08 04:02:36', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(58, 'admin', 'Success', '2025-07-08 07:03:37', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(59, 'admin', 'Success', '2025-07-08 07:04:05', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(60, 'Admin', 'Success', '2025-07-08 07:05:58', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christy\': no changes', '::1', 'Active'),
(61, 'yanyan', 'Failed', '2025-07-08 07:32:53', '2025-07-03 23:07:22', 'Login', 'Invalid password attempt', '::1', 'Active'),
(62, 'yanyan', 'Success', '2025-07-08 07:33:02', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(63, 'admin', 'Success', '2025-07-08 07:33:44', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(64, 'admin', 'Success', '2025-07-08 07:34:10', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(65, 'yanyan', 'Success', '2025-07-08 07:45:05', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(66, 'admin', 'Success', '2025-07-08 07:46:02', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(67, 'admin', 'Success', '2025-07-08 07:46:16', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(68, 'yanyan', 'Success', '2025-07-08 07:53:51', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(69, 'admin', 'Success', '2025-07-08 07:54:11', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(70, 'admin', 'Success', '2025-07-08 07:54:23', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(71, 'Christian Dacles', 'Success', '2025-07-08 08:16:16', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(72, 'admin', 'Success', '2025-07-08 08:16:59', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(73, 'admin', 'Success', '2025-07-08 08:17:07', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(74, 'Admin', 'Success', '2025-07-08 08:33:19', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(75, 'Admin', 'Success', '2025-07-08 08:37:34', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Mary Ann\': no changes', '::1', 'Active'),
(76, 'Admin', 'Success', '2025-07-08 08:38:43', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'JM\': no changes', '::1', 'Active'),
(77, 'Admin', 'Success', '2025-07-08 08:39:40', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': no changes', '::1', 'Active'),
(78, 'Admin', 'Success', '2025-07-08 08:39:56', '2025-06-22 18:08:22', 'Delete User', 'Deleted user \'Christy\' (ID: 16)', '::1', 'Active'),
(79, 'Admin', 'Success', '2025-07-08 09:04:41', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': no changes', '::1', 'Active'),
(80, 'Admin', 'Success', '2025-07-08 09:05:43', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Christian Dacles\': no changes', '::1', 'Active'),
(81, 'yanyan', 'Success', '2025-07-08 09:23:02', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(82, 'admin', 'Success', '2025-07-08 09:28:08', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(83, 'admin', 'Success', '2025-07-08 09:28:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(84, 'yanyan', 'Success', '2025-07-08 09:28:47', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(85, 'admin', 'Success', '2025-07-08 09:29:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(86, 'admin', 'Success', '2025-07-08 09:29:25', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(87, 'yanyan', 'Success', '2025-07-08 09:44:00', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(88, 'admin', 'Success', '2025-07-08 09:49:59', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(89, 'admin', 'Success', '2025-07-08 09:50:04', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(90, 'yanyan', 'Success', '2025-07-08 09:50:27', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(91, 'Mary Ann', 'Success', '2025-07-08 09:50:44', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(92, 'admin', 'Success', '2025-07-08 09:51:07', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(93, 'admin', 'Success', '2025-07-08 09:51:16', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(94, 'yanyan', 'Success', '2025-07-08 10:12:21', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(95, 'yanyan', 'Success', '2025-07-08 10:19:42', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(96, 'admin', 'Success', '2025-07-08 10:20:02', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(97, 'admin', 'Success', '2025-07-08 10:20:19', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(98, 'admin', 'Success', '2025-07-08 11:23:29', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(99, 'admin', 'Success', '2025-07-08 11:23:38', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(100, 'Mary Ann', 'Success', '2025-07-08 11:29:22', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(101, 'admin', 'Success', '2025-07-08 11:42:58', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(102, 'admin', 'Success', '2025-07-08 11:43:09', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(103, 'yanyan', 'Success', '2025-07-08 11:50:02', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(104, 'admin', 'Success', '2025-07-08 11:59:43', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(105, 'admin', 'Success', '2025-07-08 11:59:56', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(106, 'admin', 'Success', '2025-07-09 08:38:52', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(107, 'admin', 'Success', '2025-07-09 08:39:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(108, 'admin', 'Success', '2025-07-09 10:56:58', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(109, 'admin', 'Success', '2025-07-09 10:57:21', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(110, 'yanyan', 'Success', '2025-07-09 11:39:51', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(111, 'admin', 'Success', '2025-07-09 11:40:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(112, 'admin', 'Success', '2025-07-09 11:40:35', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(113, 'admin', 'Success', '2025-07-10 08:50:06', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(114, 'admin', 'Success', '2025-07-10 08:50:17', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(115, 'admin', 'Success', '2025-07-10 16:02:15', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(116, 'admin', 'Success', '2025-07-10 16:02:22', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(117, 'Admin', 'Success', '2025-07-10 16:39:55', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(118, 'Admin', 'Success', '2025-07-10 16:43:03', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(119, 'Admin', 'Success', '2025-07-10 16:44:09', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(120, 'Admin', 'Success', '2025-07-10 16:50:00', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(121, 'Admin', 'Success', '2025-07-10 16:50:15', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(122, 'Admin', 'Success', '2025-07-10 16:52:49', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(123, 'Admin', 'Success', '2025-07-10 16:58:57', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(124, 'Admin', 'Success', '2025-07-10 17:02:30', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': role from \'\' to \'staff\'', '::1', 'Active'),
(125, 'admin', 'Success', '2025-07-10 17:05:50', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(126, 'admin', 'Success', '2025-07-10 17:06:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(127, 'Admin', 'Success', '2025-07-10 17:07:17', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': no changes', '::1', 'Active'),
(128, 'Christian Dacles', 'Success', '2025-07-10 17:14:54', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(129, 'yanyan', 'Success', '2025-07-10 17:15:24', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(130, 'admin', 'Success', '2025-07-10 17:22:17', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(131, 'admin', 'Success', '2025-07-10 17:22:25', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(132, 'Christian Dacles', 'Success', '2025-07-10 17:29:53', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(133, 'admin', 'Success', '2025-07-10 17:40:19', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(134, 'admin', 'Success', '2025-07-10 17:40:38', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(135, 'admin', 'Success', '2025-07-10 18:10:51', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(136, 'admin', 'Success', '2025-07-10 18:11:13', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(137, 'admin', 'Success', '2025-07-10 18:17:07', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(138, 'admin', 'Success', '2025-07-10 18:17:19', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(139, 'Christian Dacles', 'Success', '2025-07-10 18:23:47', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(140, 'admin', 'Success', '2025-07-11 06:11:48', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(141, 'admin', 'Success', '2025-07-11 06:12:11', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(142, 'Christian Dacles', 'Success', '2025-07-11 06:35:35', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(143, 'admin', 'Success', '2025-07-11 06:38:05', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(144, 'admin', 'Success', '2025-07-11 06:38:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(145, 'Admin', 'Success', '2025-07-11 06:52:47', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': no changes', '::1', 'Active'),
(146, 'yanyan', 'Success', '2025-07-11 06:58:52', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(147, 'yanyan', 'Success', '2025-07-11 07:03:14', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(148, 'Christian Dacles', 'Success', '2025-07-11 07:03:38', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(149, 'admin', 'Success', '2025-07-11 07:03:57', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(150, 'admin', 'Success', '2025-07-11 07:04:10', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(151, 'Admin', 'Success', '2025-07-11 07:04:21', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(152, 'yanyan', 'Success', '2025-07-11 07:04:38', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(153, 'admin', 'Success', '2025-07-11 07:04:54', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(154, 'admin', 'Success', '2025-07-11 07:05:04', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(155, 'admin', 'Success', '2025-07-11 07:09:00', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(156, 'admin', 'Success', '2025-07-11 07:09:07', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(157, 'Admin', 'Success', '2025-07-11 07:16:19', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': no changes', '::1', 'Active'),
(158, 'Christian Dacles', 'Success', '2025-07-11 07:16:55', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(159, 'admin', 'Success', '2025-07-11 07:17:03', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(160, 'admin', 'Success', '2025-07-11 07:17:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(161, 'Admin', 'Success', '2025-07-11 07:20:15', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Admin\': no changes', '::1', 'Active'),
(162, 'yanyan', 'Success', '2025-07-11 07:25:34', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(163, 'admin', 'Success', '2025-07-11 07:26:03', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(164, 'admin', 'Success', '2025-07-11 07:26:12', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(165, 'yanyan', 'Success', '2025-07-11 07:28:22', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(166, 'yanyan', 'Success', '2025-07-11 07:29:32', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(167, 'admin', 'Success', '2025-07-11 07:33:16', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(168, 'admin', 'Success', '2025-07-11 07:33:32', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(169, 'Christian Dacles', 'Success', '2025-07-11 08:05:04', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(170, 'admin', 'Success', '2025-07-11 08:05:11', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(171, 'admin', 'Success', '2025-07-11 08:05:30', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(172, 'admin', 'Success', '2025-07-11 08:21:58', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(173, 'admin', 'Success', '2025-07-11 08:22:19', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(174, 'Christian Dacles', 'Success', '2025-07-11 08:42:28', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(175, 'yanyan', 'Success', '2025-07-11 09:04:15', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(176, 'Christian Dacles', 'Success', '2025-07-11 09:05:38', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(177, 'yanyan', 'Success', '2025-07-11 09:06:10', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(178, 'Christian Dacles', 'Success', '2025-07-11 09:08:45', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(179, 'admin', 'Success', '2025-07-11 09:21:26', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(180, 'admin', 'Success', '2025-07-11 09:21:43', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(181, 'Christian Dacles', 'Success', '2025-07-11 09:25:15', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(182, 'yanyan', 'Success', '2025-07-11 09:25:44', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(183, 'Christian Dacles', 'Success', '2025-07-11 09:31:48', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(184, 'admin', 'Success', '2025-07-11 09:36:09', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(185, 'admin', 'Success', '2025-07-11 09:36:31', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(186, 'yanyan', 'Success', '2025-07-11 09:44:00', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(187, 'admin', 'Success', '2025-07-11 09:44:51', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(188, 'admin', 'Failed', '2025-07-11 09:44:54', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(189, 'admin', 'Success', '2025-07-11 09:45:04', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(190, 'Jm', 'Failed', '2025-07-11 10:05:37', '2025-07-03 23:08:19', 'Login', 'Invalid password attempt', '::1', 'Active'),
(191, 'JM', 'Failed', '2025-07-11 10:05:51', '2025-07-03 23:08:19', 'Login', 'Invalid password attempt', '::1', 'Active'),
(192, 'JM', 'Failed', '2025-07-11 10:06:09', '2025-07-03 23:08:19', 'Login', 'Invalid password attempt', '::1', 'Active'),
(193, 'Bernz', 'Success', '2025-07-11 10:08:03', '2025-07-05 12:30:52', 'Login', 'User logged in successfully', '::1', 'Active'),
(194, 'Christian Dacles', 'Success', '2025-07-11 10:08:32', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(195, 'admin', 'Success', '2025-07-11 10:15:26', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(196, 'admin', 'Success', '2025-07-11 10:16:02', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(197, 'admin', 'Success', '2025-07-11 10:53:55', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(198, 'admin', 'Success', '2025-07-11 10:54:14', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(199, 'yanyan', 'Success', '2025-07-11 11:24:04', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(200, 'Admin', 'Success', '2025-07-13 15:24:30', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(201, 'Admin', 'Success', '2025-07-13 15:25:33', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(202, 'Admin', 'Success', '2025-07-14 07:19:56', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(203, 'Admin', 'Success', '2025-07-14 07:20:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(204, 'admin', 'Success', '2025-07-14 08:40:23', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(205, 'admin', 'Success', '2025-07-14 08:40:38', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(206, 'admin', 'Success', '2025-07-14 08:49:31', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(207, 'admin', 'Success', '2025-07-14 08:49:46', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(208, 'admin', 'Success', '2025-07-14 09:05:02', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(209, 'admin', 'Success', '2025-07-14 09:05:12', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(210, 'admin', 'Success', '2025-07-14 09:07:53', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(211, 'admin', 'Success', '2025-07-14 09:08:04', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(212, 'Admin', 'Success', '2025-07-14 09:08:25', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': role from \'\' to \'staff\'', '::1', 'Active'),
(213, 'Admin', 'Success', '2025-07-14 09:10:39', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': role from \'\' to \'staff\'', '::1', 'Active'),
(214, 'admin', 'Success', '2025-07-14 17:09:26', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(215, 'admin', 'Success', '2025-07-14 17:09:39', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(216, 'Admin', 'Success', '2025-07-14 17:10:45', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(217, 'admin', 'Success', '2025-07-14 17:21:01', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(218, 'admin', 'Success', '2025-07-14 17:21:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(219, 'yanyan', 'Success', '2025-07-14 17:55:29', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(220, 'Christian Dacles', 'Success', '2025-07-14 17:55:43', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(221, 'admin', 'Success', '2025-07-14 17:56:40', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(222, 'admin', 'Success', '2025-07-14 17:56:58', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(223, 'admin', 'Success', '2025-07-14 19:13:19', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(224, 'admin', 'Success', '2025-07-14 19:13:39', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(225, 'admin', 'Success', '2025-07-14 20:31:48', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(226, 'admin', 'Success', '2025-07-14 20:31:57', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(227, 'admin', 'Success', '2025-07-15 03:36:22', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(228, 'admin', 'Success', '2025-07-15 03:36:31', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(229, 'admin', 'Success', '2025-07-15 03:43:06', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(230, 'admin', 'Failed', '2025-07-15 03:43:15', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(231, 'admin', 'Success', '2025-07-15 09:44:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(232, 'admin', 'Success', '2025-07-15 09:44:23', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(233, 'yanyan', 'Success', '2025-07-15 09:45:38', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(234, 'admin', 'Success', '2025-07-15 09:47:07', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(235, 'admin', 'Success', '2025-07-15 09:47:20', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(236, 'admin', 'Success', '2025-07-15 14:12:30', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(237, 'admin', 'Success', '2025-07-15 14:12:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(238, 'admin', 'Success', '2025-07-15 14:14:45', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(239, 'admin', 'Success', '2025-07-15 14:16:02', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(240, 'admin', 'Success', '2025-07-15 14:16:54', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(241, 'admin', 'Success', '2025-07-15 14:17:06', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(242, 'Admin', 'Success', '2025-07-15 14:38:43', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Admin\': no changes', '::1', 'Active'),
(243, 'Admin', 'Success', '2025-07-15 15:03:44', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Admin\': no changes', '::1', 'Active'),
(244, 'yanyan', 'Success', '2025-07-15 15:28:23', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(245, 'admin', 'Success', '2025-07-15 15:31:49', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(246, 'admin', 'Success', '2025-07-15 15:32:03', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(247, 'admin', 'Success', '2025-07-15 15:33:47', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(248, 'admin', 'Success', '2025-07-15 15:34:44', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(249, 'admin', 'Success', '2025-07-15 15:34:57', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(250, 'admin', 'Success', '2025-07-15 17:11:12', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(251, 'admin', 'Success', '2025-07-15 17:11:38', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(252, 'admin', 'Success', '2025-07-16 14:40:57', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(253, 'admin', 'Success', '2025-07-16 14:41:14', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(254, 'yanyan', 'Success', '2025-07-16 15:29:14', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(255, 'admin', 'Success', '2025-07-16 15:32:44', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(256, 'admin', 'Success', '2025-07-16 15:32:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(257, 'Christian', 'Failed', '2025-07-16 16:54:32', NULL, 'Login', 'User not found', '::1', 'Active'),
(258, 'admin', 'Success', '2025-07-16 16:54:56', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(259, 'admin', 'Success', '2025-07-16 16:55:25', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(260, 'admin', 'Success', '2025-07-17 08:52:36', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(261, 'admin', 'Failed', '2025-07-17 08:52:46', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(262, 'admin', 'Failed', '2025-07-17 08:53:17', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(263, 'admin', 'Success', '2025-07-17 08:57:45', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(264, 'admin', 'Success', '2025-07-17 08:57:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(265, 'admin', 'Failed', '2025-07-17 09:01:59', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(266, 'admin', 'Failed', '2025-07-17 09:02:09', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(267, 'admin', 'Success', '2025-07-18 05:04:28', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(268, 'admin', 'Success', '2025-07-18 05:04:40', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(269, 'yanyan', 'Success', '2025-07-18 05:18:18', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(270, 'admin', 'Success', '2025-07-18 05:22:29', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(271, 'admin', 'Success', '2025-07-18 05:25:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(272, 'admin', 'Success', '2025-07-18 06:21:01', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(273, 'admin', 'Success', '2025-07-18 06:21:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(274, 'admin', 'Success', '2025-07-18 07:11:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(275, 'admin', 'Success', '2025-07-18 07:11:25', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(276, 'admin', 'Success', '2025-07-18 07:38:48', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(277, 'admin', 'Success', '2025-07-18 07:39:10', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(278, 'Christian Dacles', 'Success', '2025-07-22 14:07:29', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(279, 'admin', 'Success', '2025-07-22 14:23:21', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(280, 'admin', 'Success', '2025-07-22 14:24:14', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(281, 'admin', 'Success', '2025-07-22 15:29:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(282, 'admin', 'Success', '2025-07-22 15:29:42', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(283, 'admin', 'Success', '2025-07-22 15:37:39', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(284, 'admin', 'Success', '2025-07-22 15:40:43', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(285, 'admin', 'Success', '2025-07-23 04:45:24', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(286, 'admin', 'Success', '2025-07-23 04:45:40', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(287, 'yanyan', 'Success', '2025-07-23 04:53:02', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(288, 'Christian Dacles', 'Success', '2025-07-23 04:59:52', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(289, 'admin', 'Success', '2025-07-23 05:05:29', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(290, 'admin', 'Success', '2025-07-23 05:05:44', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(291, 'admin', 'Success', '2025-07-23 05:06:23', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(292, 'yanyan', 'Success', '2025-07-23 05:09:09', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(293, 'Christian Dacles', 'Success', '2025-07-23 05:09:28', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(294, 'admin', 'Success', '2025-07-23 05:10:00', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(295, 'admin', 'Success', '2025-07-23 05:10:16', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(296, 'Christian Dacles', 'Success', '2025-07-23 05:14:47', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(297, 'admin', 'Success', '2025-07-23 05:30:43', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(298, 'admin', 'Success', '2025-07-23 05:30:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(299, 'admin', 'Success', '2025-07-23 05:37:27', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(300, 'Christian Dacles', 'Success', '2025-07-23 05:39:45', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(301, 'admin', 'Success', '2025-07-23 05:43:37', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(302, 'admin', 'Failed', '2025-07-23 05:43:50', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(303, 'admin', 'Failed', '2025-07-23 05:43:57', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(304, 'admin', 'Success', '2025-07-23 05:44:08', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(305, 'yanyan', 'Success', '2025-07-23 05:48:04', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(306, 'admin', 'Success', '2025-07-23 05:48:38', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(307, 'admin', 'Success', '2025-07-23 05:48:53', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(308, 'admin', 'Success', '2025-07-23 06:03:45', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(309, 'admin', 'Success', '2025-07-23 06:03:59', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(310, 'yanyan', 'Success', '2025-07-23 06:04:35', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(311, 'Christian Dacles', 'Success', '2025-07-23 06:04:55', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(312, 'yanyan', 'Success', '2025-07-23 06:05:28', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(313, 'admin', 'Success', '2025-07-23 06:05:46', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(314, 'admin', 'Success', '2025-07-23 06:05:58', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(315, 'Admin', 'Success', '2025-07-23 07:48:09', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(316, 'Admin', 'Success', '2025-07-23 07:48:34', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(317, 'Admin', 'Success', '2025-07-23 07:51:19', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(318, 'Admin', 'Success', '2025-07-23 07:51:31', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(319, 'yanyan', 'Success', '2025-07-23 08:07:22', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(320, 'admin', 'Success', '2025-07-23 08:35:44', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(321, 'admin', 'Success', '2025-07-23 08:36:10', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(322, 'admin', 'Success', '2025-07-23 09:41:04', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(323, 'admin', 'Success', '2025-07-23 09:41:28', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(324, 'admin', 'Success', '2025-07-23 09:41:50', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(325, 'Admin', 'Success', '2025-07-23 09:54:17', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(326, 'Admin', 'Success', '2025-07-23 09:54:33', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(327, 'admin', 'Success', '2025-07-23 09:58:41', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(328, 'admin', 'Success', '2025-07-23 09:58:51', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(329, 'admin', 'Failed', '2025-07-23 10:01:22', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(330, 'admin', 'Success', '2025-07-23 10:02:01', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(331, 'admin', 'Success', '2025-07-23 10:08:48', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(332, 'admin', 'Success', '2025-07-23 10:09:14', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(333, 'Admin', 'Success', '2025-07-23 10:31:31', '2025-06-22 18:08:22', 'Create User', 'Created new user \'bernz\' with role \'manager\' and permissions: read,update', '::1', 'Active'),
(334, 'yanyan', 'Success', '2025-07-23 10:33:13', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(335, 'Christian Dacles', 'Success', '2025-07-23 10:33:42', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(336, 'admin', 'Success', '2025-07-23 10:34:16', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(337, 'admin', 'Success', '2025-07-23 10:34:26', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(338, 'bernz', 'Failed', '2025-07-23 10:42:01', '2025-07-05 12:30:52', 'Login', 'Invalid password attempt', '::1', 'Active'),
(339, 'bernz', 'Failed', '2025-07-23 10:42:09', '2025-07-05 12:30:52', 'Login', 'Invalid password attempt', '::1', 'Active'),
(340, 'admin', 'Success', '2025-07-23 10:42:46', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(341, 'admin', 'Success', '2025-07-23 10:43:09', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(342, 'yanyan', 'Success', '2025-07-23 11:06:12', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(343, 'admin', 'Success', '2025-07-23 11:09:14', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(344, 'admin', 'Success', '2025-07-23 11:09:24', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(345, 'yanyan', 'Failed', '2025-07-23 11:10:55', '2025-07-03 23:07:22', 'Login', 'Invalid password attempt', '::1', 'Active'),
(346, 'yanyan', 'Success', '2025-07-23 11:11:02', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(347, 'admin', 'Success', '2025-07-23 11:48:07', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(348, 'admin', 'Success', '2025-07-23 11:48:33', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(349, 'Admin', 'Success', '2025-07-23 11:49:52', '2025-06-22 18:08:22', 'Delete User', 'Deleted user \'bernz\' (ID: 17)', '::1', 'Active'),
(350, 'Admin', 'Failed', '2025-07-23 14:22:14', '2025-06-22 18:08:22', 'Login', 'Invalid password attempt', '::1', 'Active'),
(351, 'Admin', 'Success', '2025-07-23 14:22:22', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(352, 'Admin', 'Success', '2025-07-23 14:22:32', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(353, 'yanyan', 'Success', '2025-07-23 15:44:27', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(354, 'yanyan', 'Success', '2025-07-23 15:44:57', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(355, 'Christian Dacles', 'Success', '2025-07-23 16:07:03', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(356, 'Admin', 'Success', '2025-07-23 16:22:52', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(357, 'Admin', 'Success', '2025-07-23 16:25:27', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(358, 'yanyan', 'Success', '2025-07-23 17:22:15', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(359, 'Admin', 'Success', '2025-07-23 17:31:41', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(360, 'Admin', 'Success', '2025-07-23 17:32:00', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(361, 'Christian Dacles', 'Success', '2025-07-23 17:32:40', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(362, 'yanyan', 'Success', '2025-07-23 17:33:12', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(363, 'Christian Dacles', 'Success', '2025-07-23 18:08:05', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(364, 'yanyan', 'Success', '2025-07-23 18:25:52', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(365, 'yanyan', 'Success', '2025-07-23 18:28:37', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(366, 'admin', 'Success', '2025-07-23 18:38:49', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(367, 'admin', 'Success', '2025-07-23 18:39:11', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(368, 'Admin', 'Success', '2025-07-23 19:11:19', '2025-06-22 18:08:22', 'Create User', 'Created new user \'Crixiann\' with role \'employee\' and permissions: read', '::1', 'Active'),
(369, 'Admin', 'Success', '2025-07-23 19:46:49', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Crixiann\': no changes', '::1', 'Active'),
(370, 'Admin', 'Success', '2025-07-23 19:47:26', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Crixiann\': no changes', '::1', 'Active'),
(371, 'Admin', 'Success', '2025-07-23 19:47:41', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(372, 'admin', 'Success', '2025-07-23 19:54:45', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(373, 'admin', 'Success', '2025-07-23 19:54:59', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(374, 'Admin', 'Success', '2025-07-23 19:58:05', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'yanyan\': no changes', '::1', 'Active'),
(375, 'Admin', 'Success', '2025-07-23 20:07:06', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Jake\': no changes', '::1', 'Active'),
(376, 'Admin', 'Success', '2025-07-23 20:07:29', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Bernz\': no changes', '::1', 'Active'),
(377, 'Admin', 'Success', '2025-07-23 20:08:03', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Mary Ann\': no changes', '::1', 'Active'),
(378, 'Admin', 'Success', '2025-07-23 20:09:54', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'Crixiann\': no changes', '::1', 'Active'),
(379, 'Admin', 'Success', '2025-07-23 20:10:05', '2025-06-22 18:08:22', 'Edit User', 'Updated user \'JM\': no changes', '::1', 'Active'),
(380, 'Admin', 'Success', '2025-07-23 20:59:30', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active');
INSERT INTO `system_logs` (`id`, `username`, `status`, `timestamp`, `user_created_at`, `action`, `description`, `ip_address`, `account_status`) VALUES
(381, 'Admin', 'Success', '2025-07-23 21:13:39', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(382, 'admin', 'Success', '2025-07-23 21:24:42', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(383, 'yanyan', 'Success', '2025-07-24 04:22:38', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(384, 'Christian Dacles', 'Success', '2025-07-24 04:23:10', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(385, 'Mary Ann', 'Success', '2025-07-24 04:23:40', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(386, 'Crixiann', 'Success', '2025-07-24 04:23:55', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(387, 'Admin', 'Success', '2025-07-24 04:24:15', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(388, 'Mary Ann', 'Success', '2025-07-24 04:32:41', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(389, 'Crixiann', 'Success', '2025-07-24 04:33:42', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(390, 'Christian Dacles', 'Success', '2025-07-24 04:58:57', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(391, 'Admin', 'Success', '2025-07-24 04:59:16', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(392, 'Crixiann', 'Success', '2025-07-24 05:03:21', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(393, 'Admin', 'Success', '2025-07-24 05:15:55', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(394, 'Crixiann', 'Success', '2025-07-24 05:22:47', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(395, 'Admin', 'Success', '2025-07-24 05:23:34', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(396, 'Mary Ann', 'Success', '2025-07-24 05:25:22', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(397, 'Admin', 'Success', '2025-07-24 05:26:18', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(398, 'Yanyan', 'Success', '2025-07-24 05:28:41', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(399, 'Admin', 'Success', '2025-07-24 05:29:06', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(400, 'Yanyan', 'Success', '2025-07-24 05:30:04', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(401, 'Admin', 'Success', '2025-07-24 05:30:23', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(402, 'Yanyan', 'Success', '2025-07-24 05:34:00', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(403, 'Admin', 'Success', '2025-07-24 05:34:16', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(404, 'Crixiann', 'Success', '2025-07-24 05:37:02', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(405, 'Admin', 'Success', '2025-07-24 05:37:15', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(406, 'Mary Ann', 'Success', '2025-07-24 05:39:18', '2025-07-03 23:07:48', 'Login', 'User logged in successfully', '::1', 'Active'),
(407, 'Admin', 'Success', '2025-07-24 05:40:23', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(408, 'Yanyan', 'Success', '2025-07-24 05:43:49', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(409, 'Admin', 'Success', '2025-07-24 05:45:11', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(410, 'Admin', 'Success', '2025-07-24 07:47:08', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(411, 'Crixiann', 'Success', '2025-07-24 07:50:20', '2025-07-24 01:11:19', 'Login', 'User logged in successfully', '::1', 'Active'),
(412, 'Christian Dacles', 'Success', '2025-07-24 07:51:17', '2025-07-05 12:16:55', 'Login', 'User logged in successfully', '::1', 'Active'),
(413, 'Admin', 'Success', '2025-07-24 07:52:08', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(414, 'Admin', 'Success', '2025-07-24 07:52:19', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(415, 'Admin', 'Success', '2025-07-24 07:55:43', '2025-06-22 18:08:22', 'Create User', 'Created new user \'Jasten\' with role \'employee\' and permissions: ', '::1', 'Active'),
(416, 'Admin', 'Success', '2025-07-24 07:56:38', '2025-06-22 18:08:22', 'Delete User', 'Deleted user \'Jasten\' (ID: 19)', '::1', 'Active'),
(417, 'Admin', 'Success', '2025-07-24 08:00:29', '2025-06-22 18:08:22', 'Create User', 'Created new user \'Cedrick\' with role \'employee\' and permissions: read', '::1', 'Active'),
(418, 'Admin', 'Success', '2025-07-24 08:00:47', '2025-06-22 18:08:22', 'Delete User', 'Deleted user \'Cedrick\' (ID: 20)', '::1', 'Active'),
(419, 'yanyan', 'Success', '2025-07-24 08:12:17', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(420, 'Admin', 'Success', '2025-07-24 08:12:49', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(421, 'Admin', 'Failed', '2025-07-24 08:13:06', '2025-06-22 18:08:22', 'Login', 'Invalid OTP attempt', '::1', 'Active'),
(422, 'Admin', 'Success', '2025-07-24 08:13:15', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(423, 'Admin', 'Success', '2025-07-24 08:14:45', '2025-06-22 18:08:22', 'Delete User', 'Deleted user \'Cedrick\' (ID: 20)', '::1', 'Active'),
(424, 'yanyan', 'Failed', '2025-07-24 08:25:19', '2025-07-03 23:07:22', 'Login', 'Invalid password attempt', '::1', 'Active'),
(425, 'yanyan', 'Success', '2025-07-24 08:25:32', '2025-07-03 23:07:22', 'Login', 'User logged in successfully', '::1', 'Active'),
(426, 'Admin', 'Success', '2025-07-24 08:28:12', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(427, 'Admin', 'Success', '2025-07-24 08:28:38', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(428, 'Admin', 'Success', '2025-07-24 08:34:31', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(429, 'Admin', 'Success', '2025-07-24 08:34:39', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(430, 'Admin', 'Success', '2025-08-03 12:55:01', '2025-06-22 18:08:22', 'Login', 'Password correct, OTP required', '::1', 'Active'),
(431, 'Admin', 'Success', '2025-08-03 12:55:13', '2025-06-22 18:08:22', 'Login', 'User logged in with OTP', '::1', 'Active'),
(432, 'Admin', 'Success', '2025-08-03 14:51:05', '2025-06-22 18:08:22', 'Login', 'User logged in successfully', '::1', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `assigned_by` int(11) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('Pending','In Progress','Completed','Overdue') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `user_id`, `title`, `description`, `assigned_by`, `start_date`, `due_date`, `status`, `created_at`, `completed_at`) VALUES
(4, 10, 'Compile Papers', 'Compile Papers for Election', 3, '2025-07-23', '2025-07-31', 'Completed', '2025-07-23 09:03:26', NULL),
(5, 10, 'Find Record', 'Find Record of the Clients', 3, '2025-07-23', '2025-07-31', 'Completed', '2025-07-23 09:10:35', '2025-07-24 00:07:41'),
(6, 18, 'Website', 'Website for our company', 3, '2025-07-24', '2025-08-04', 'Completed', '2025-07-24 02:26:39', '2025-07-24 11:10:55'),
(11, 11, 'Portfolio', 'Your Portfolio', 3, '2025-07-24', '2025-07-31', 'In Progress', '2025-07-24 03:38:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `picture` longblob DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','employee','manager') NOT NULL,
  `manager_id` int(11) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT 0,
  `created_by` varchar(255) DEFAULT 'System',
  `created_at` datetime DEFAULT current_timestamp(),
  `permissions` varchar(255) DEFAULT NULL,
  `failed_attempts` int(11) DEFAULT 0,
  `last_failed_login` datetime DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `deactivation_date` datetime DEFAULT NULL,
  `otp_secret` varchar(255) DEFAULT NULL,
  `password_expiry` date DEFAULT NULL,
  `account_expiry` date DEFAULT NULL,
  `suspend_at` datetime DEFAULT NULL,
  `suspend_end` datetime DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `picture`, `department`, `email`, `contact_number`, `username`, `password`, `role`, `manager_id`, `is_deleted`, `created_by`, `created_at`, `permissions`, `failed_attempts`, `last_failed_login`, `status`, `deactivation_date`, `otp_secret`, `password_expiry`, `account_expiry`, `suspend_at`, `suspend_end`, `profile_image`) VALUES
(3, 'Cian', 'Dacles', 0xffd8ffe000104a46494600010101004800480000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc20011080280028003012200021101031101ffc4001c0001000202030100000000000000000000000607040501020308ffc4001b01010003010101010000000000000000000001020304050607ffda000c03010002100310000001b38000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000034e6e30aa78596f4720224b81a919bd31466e76904ce43558bf77df326ccfa25574f8d980000000000000000000000000000000000000000000074c2a5c94d6de60000000000077e827567fcedec7d2caeec339000000000000000000000000000000000000000023bde8832700000000000000000160d7c3e9c4266c0000000000000000000000000000000000000034a54918e7800000000000000000036bf42fccb7712e00000000000000000000000000000000000002b1b3a8134200000000000000000004ee099e7d1ae3900000000000000000000000000000000000030be71bea840000000000000000000002ff00ded7762000000000000000000000000000000000000119a26fea0401dbdee9a5e8d4ae2b6af026000072719d26b272d22723d830db53a8968a9e2bf416935ce9667e06d904c013cb828dbc8000000000000000000000000000000000000c1f9c7e9bf9a4f2049eddaeec4e6e86877ca5ea18d7d0787a6743addf1bd2a8ef706ea26ab9fef19e814b80001ada5efa87e99d563a79c0915f5425f60000000000000000000000000000000000003e7afa168e2280b6259819fc7d41160000000000000293d3dad54f57305e928bd299b9800000000000000000000000000000000000054965c5f2d29bdbeb25d7ada4393a8000000000000003ad27776aef4a3dbbd574f3d8d68442414be78d3300000000000000000000000000000000075edd61a91c7d705c5b0a19a526a33d00000000000000000aeb6bd267a66e78e73bedb93b39024000000000000000000000000000000001aae9958bc7d4d5ed1120900000000000000003033c43d7cb32d1983af940000000000000000000000000000000000f3d66df1b2d301cf1cfd000000000000000000039473b4f1c8e8c035cc000000000000000000000000000000000003c30f67d33bea9cf1cdd20000000000000003ba3d32fd79e9e70d28000000000000000000000000000000000000001818db4d673747033d0000000000000066e2ed35cb91d1800000000000000000000000000000000000000000c1ceeb5b6a5dfa727482400000000001ed319195c73d5ca168000000000000000000000000000000000000000000f1d76df5b8ebe230dc0000000000edb2c2d8ef806d900000000000000000000000000000000000000000000d36e74f9df1b275597cbd3942400000003138c686df6daadaf573069400000000000000000000000000000000000000000001c73c9a6d5cb71f2d743998d8fcfb6c9e1ee90001e07b61796523136db0f7e8c3af3cf1ae60000000000000000000000000000000000000000003839d7c1a0f68fa084006b764ada2893e9b9f7f0f4c165a66f9e30efce7ee35cf0762747385a07535fb1f9de7d2b29c73590000000000000000000000000000000000000069cd9d47ab8ee90165ed22a96dacc10000c4d249b5d96dabddf4cd406b900023127a8e5031a25b707ce5b4abe8344a5b9c8000000000000000000000000000001c47c90ab38cda2eed2d17e52b763d034b6da92c000c9befe7bb358596d6ecb3d022e020f2facb9bd5924caabb3e6bea3a3cc006ae69d686b22aed3306e0371a713f90540aafbdd7cd5ef0fa414849a164b45bcacf200000000000000000000057c4ca015e78e91b1d71600000000024b1aeea5d9b6d17bdbcf94b57b4c7d01d2348a453dfc3cefaa4ca1b988b35c73e8fcb0d54e7cea9d36f3ebe8a6463d7d005c00000006d7542ce9efce99357d1c83ce3390000000000000000078105aa7231f58090000000000005892bab2d3bf9eda6ad19ca759d30f3ec8575c7f0f33ed73d81c574b43730dde7a5f1dceacdfcb6837f5d4da2a29e90000000000007370d3bb087d0eebdb2900000000000000043665544abf1ac00000000000001cdc34ecea79e6a2dc03c9780753cbfd0022d2cdd47a43e8fc4869c1d29ab1eb1af684750000000000000179496b5b2b290800000000000000a2af5f9c6f18c2e00000000000001b3d615bbda9db5fcc6166eaebbc34799f7806fa510f9877fc80e9b7955e45bdbc69e982e00000000000004bee8f9f7e82cc159000000000000030be75bde88bc05c000000000000001319f537715b87b68f791ba6f1d1e77da819f3780cfbb7e5d1d9156fd1e446053d1000000000000000edf497cd7f4251b3149000000000000021f4c5b153e90160000000000000002d0abe513858f1495c332df58387eb80e6c4aeac0eaf9eed4d58b5a74f9011d4000000000000000bce8cb96a990ce40000000000000ad2b3b02bfd6024000000000000000f5f222ea856cb4b8f5f98e3fa40139834b7a3c587c67d7cbabc805c0000000000000016c54f66d5650ce40000000000000a7a132e88eb012000000000000000037d9f139d63ddad1c7f4003371f13a7c68e0e9f2800000000000000005875e4ea16e8ca40000000000000a3a33208feb012000000000000000012e88eda1b364e379ff56117dbc0e630aeff00970be200000000000000002670c9642eb19480000000000001416976da9d602400000000000000000138c0e39e4f71e9e7b2cfaf4d1df4f3eff97048000000000000000093c62470bd065200000000000007cf7acd8ebb6800000000000000000003364f0b99e5d78bedd30b2ecd00eaf20000000000000000001208fefa17c8ca40000000000000f9e75db2d6ed0000000000000000000024b1af744da0b3c8056e16a80000000000000000037da1df42f919480000000000001f3f6a779a3d60240000000000000000000646388048000000000000000002451d9442ef194800000000000015de92df4a9f5c098a7fadc429d5c429d5c429ee6e014fae014fae014fae014ff6b78544b74544b74545dadb1522db1512dd1512dd1512dd15175b7c53eb8053eb8053eb8053eb8053eb8053dc5c429d5c429d5c429de6e114fae014fae0150c8a7889080000000000000000000000000000000000000000000000000000000000000000007fffc4003010000005020503030402020300000000000102030405004006101113161220501430352122243123253260157090ffda0008010100010502ff00c0172e906c0e712b5252d899c9a949c903d1a45e1a85d381af50b503a70149cabe4e91c46f894df141069b4bb171fe86fe45b312bfc42e57a398c737b6d5f396b4cb13885337cdde079d31808596c4547398e6f7ca6129a3f112e85317cdde93cd3d788b2465a59690359a4a1d1522310154f332d2a947a6f5dacf16b6c3d30289bcb4cbf08f68aa87554b8c3121ea9b795c42f3d5c8dcc63a164f4a2062f939873e923aef0c39f5119e4f18b8bcc22e36dff939c71ea64eed8ade9de79278aecb4bd845fd445f91c406e987bdc1caeadbc8e24f86ec1010f71a3559d28ce0514c01935003c7333d2d02d4f4ee0dca3420203dd83d4e990f233a5ea88cdb27bce1d316ee52908559bfb51b06a2d48229a09f6c8c6a2f4af1aa8d16edc326e998f22f89b8cb3c3a9f5c9e4fa29bbba790ce9bd08683994a2616908e57a6318dd9fb2fda26f507089dbadd987c7498f23fb050bd0a658513fbbb176c8af4783646aff806949c33225248a6887b788996f37ec80f98f252c4db93cb0d27d11d6b2ad7d23dcf0d06b33e4b1393a2632608ec32b5c48d779a678489d529e4b18a7a3ba8a477e42d8c0062c934166eb2c189fdde44e71119c6467e81ca2436172753eb7906493d4a4d81981d24ccaa910d058344ce3af8f37eb2c48c3a8984c3eeb8c59fe78798ec21e447f5918a062c221e95fdc4a37f592fe4cc1a1b2509d12170927f959261a9fc82e1f5be403c89c3a8b7a01a894340f22a935bd4c9d3e50e981a8c412dc82661a2100be58c1a85b943a8de6162e86b640be64e1d45b5286a21f40f32b16d512e81e68435030748d9265ea1f38a17a82c40351217a43ceb8102a960d47a87cf3eff0024cfefa87a61e7df7ee9353dd50f931fd79e1001059ad7ea88a6941f5f64474a39f5a00d4516b401a07fa02a9154a5503274530968aa00f799400a3088d228194a4d22a61e78aed133bed59b01a8c512081842815add0add0a15684c2344209c516c05eef5887acf33373ba5463916b21dc7201c166c25ed45a88d14a050ed1100078e0577b0d3fad07d43caa872a649a9b33ace01cfa98cef5902a94a2464c5248ca5248953f6311b8f4f17943cca8ca9b2e9b94bc9bd916cccb2d28ac81f3c24eb6dd7b0fd6d96ccd5059bfb18b5cee3bcd83e598ab1d38d9df8e398a405a5d8a54ae256a5a71895c1a9c48bb71dcdd5145768e0142f7cc2dd6bc2ada1fbdd38e9072a8acbf6b69278dc1be265cb49624686a46558ad4530183c20fd01ccc326f4e313d2f36f96a5143a83ed412fbac9bafaf738541144c226326714d448e0a27dae17a9a5b698fb492aa24284e3e469be270a6d2cc9c78076ed06847b89469d3d70e87de815b6de5375fb66d6fae50ab6a4ec70be58856eb73ef349074d6996250a6ce51724bb999ed932aa1d63d810c243a0a02a8d375f33980845941555c9a2bb0b87d43270be4610295c282b2f60dd751ba90d3857437389254c85a61e5badb64dd7c9f1bf884341ce29413b4a70be736b6d31b3c3b282f096eba808a2baa65d6b3875b65f66dd7a58fd6a38507d46e9ab74d5b86a8553445c2fd98816eb7566c1c0b476510316db14afb5196acd6df6bd861d4d9c50fe3e663014aba82aad698797df8ab6c60aeaead70eadf6e6a8e8976440fdb9ce2db4c6d7072bf4b6c40a6ecb5ac72de9de66f0746bd9123fcb9e205badd5ae1653a256d9c9f75c5b45adbecb2921d1af6460e8e723980845941555b58a536a4ad5e9f6d9dbe1d5b4572961fe1ec603a3bca756da656c51e93147a8b693c7e888b76aaec3801d42a5c7b5b8e8be53eb6e3bb78c3f5c75a62a374c55c42adbcc6a547f9fb00741a50c0422a71555b7c3c6ea87b4c606fc3b8805b6ddd490eaefb511d529d5b6d95c61436b17698c8d7291c5351238289bb1d5cf6b31d5acfadb8f2e3079bf0ed3188fe55cc02db8d141d54ed64a01182a71514b8c1a3f4b4c5a3ac95cc2adb4f542090fdaf0e2844dce0e1fc8b4c523acbdc80e82e87753ec489b8a4eabd6eee7080ff616988c7598ba8b36f32ec8fd094a1c5452e70a0ff69693c3acbdd45adb0f5ca7b4be6f8db1157585c7fb7b49af95bb50dbed324cbd679c57ade5d61bf98b496f93bb8836e25931d0a63984e7bac3df316927f2576c96f4ee9d136d7a786d98cbb81f97b491f90bc29b7e3c85ea34ca9d4eaee0be5ed247e42f214faa8d036cc7309cf7705f2f6925f23788a8292b34b10acaf20be5ed257e9277aa2a650b7987fe5ed2703496f358683598b4978359dbee34eeb8dbcae36f2b8dbcae38f6b8e3dae38f6b8e3dae38f6830dbcae36f2b8dbcae36f2b8dbcae36f2b8dbcae36f2b8dbcae34eeb8d3bae34eeb8d3bae34eeb8d3bae32eab8cb9ae32eab8d3bae34eeb8d3bae34eeb8d3bae34eeb8d3bae36eeb8dbcae36f2b8dbcae36f2b8dbcae36f2b8dbcae36f2b8dbcae36f2b8dbcae38f6b8e3dae38f6b8e3dae38f6b8e3da0c36f2b8dbcae36f2b8dbcae36f2b8d3ba8486558bbffbebffc4002c110002010204050304030100000000000001020300110410125005132130403141512022617123327080ffda0008010301013f01ff009d956f445be954bd0515a4518fe3cf8fd288bd18eb9668454100fa5d6fe72fa76dc58f97cb3eb4a3af71d6f56ae59f206447dd7ee81d6fe529b8efb1b0f251addf76bf94af6ee9727cc4371db90fb79aa6dda26d44dfce8dbdbb321f6f3e3f5ecbfaec0b27cd037fa49b5349f1b102452c97cda4b7a5124ecb1962748a909bd8ec7292bf70a470c2e33e190ea6d67dab89c3a1f58f7cddc20b9a8896fb8f9ee350b52b98cd23871715eb5858b95185ac643cd888c9dc20b9a672e691748b6c13ad9a91ca1b8a33f4056a19352026b5562650246fdd3b9737350addb61c42dd6f9462ec0520b28197125d3886cb0cbd2fb091714c2c6d5845d5328fce7c616d88c906916d8b10b637ae18bab12b9f1c5fe406a15bb6c73add6b832de7cf8eaf4535865e97d8cd7068ed2b1cf8d2de207f348348b6c9c3a4d12dbe73e2b27f58f650da4ea1ed51beb50c32c4c9cd999b66e1926a8f47c56264e5c45a86cd81979737eeb8a49d047b3fa7514f399db59ff0cfffc40026110001030303040301010000000000000001000211031230103140202132410413515080ffda0008010201013f01ff003b39f6a067a5d523645c4ab8a6d5fde7d4dd030855fd5f6846aa2f27a69ba3b739c7be36191cbfb04c271ed918eb54fb5f6098e41d03a5b194ba1b1ca70839d824f26a327be7a6d8e53980e56b00e6541071d36fbe6b8485b610253440e7546fbc34dbef9f53c70d3f1fe03a97e2208e90253697ef3c3752d053a946ada53ba02352de606e87a1ec1ba6300efd0342de3daad56f444a2235f90eed0a83a446a04a88e8b55aad3c00106e1225111a5475ce954dd6bb402501184b56d940c41112ac4e6775614c6f608084711190631a1474a5e3a1c671b72bfc75a1e395d8db902ade1afc7d91c8fc6dc817c8f1d7e37b4723b18db2fc83db5f8fe595db63196b8913ad01ef29c632912111074a621b94e319ab08329824c663b726b365aa837de63ca6b6d1198e31cd3b63b95cae571571572b95cae572b95cae572b95cae572b95cae572b95c55c55c55c55cae577f3bfffc400401000010202040a0806010303050000000001020300110421314010122032415051617191132223303352a1b14262728192c1731460d14363822434709093ffda0008010100063f02ff00d00cdf7508e2624ca16efa08ec9a6d1eb1ff00712e004574a7bf3315beefe463c573f28a9f747fc8c554a77ee671d7e8dce298ede8ea1bd2671d47d20ec5d5fd87dbafada102d305347ec51bad8c659254749ef3b079491b347280296d4fe647f889d1dd0a3b34ebe2a510122d260b540ffe87f5054b51528da4dc0149208d2202693db236fc518d475cf68d235df48faa4340d26247a8ce840ba05b4a2958d220354e9257a1cd078eb9afacf1b1105c7d533ed774d1a94aec8d4951f875b95dae2aa40852dc5152d55926f3d03a7b56bd46b65c8f66df5537a6de16035ef100a4cc1d68f3a33a524f1be252739aea7f8d68c51c7d66f8a64d8e27d46b47d63341c51f6be32f79153d66f3be44137e617a42714fdb5952784afcfb5e556373d6548fb7be4d63bcc46513dfb201a49e915b2c1121476bf1115d1dbfb0947678ed9dc67136e4f2775b1236e5b88f323595287cb3c86db1f12a5010e362a12045a20a9aed5bdd68ee82e9536d1e5d26021a484a468195d618aee8588e8dd1c0edca677823d3595213b5b23d32107c80ab0951188e7993134a7a546d4c48e4492093b044dc1d123e6b62694e339e757725b72dd0ad90a69c12527268dc7f5acd49f299617dce09c9ed9a42f888a92a4f0545ae738f0b1bea31269b4a07ca25de74e81da376ef19346fab59d293fee1c38de7513765b7f05a9e190c6e9fb6b377e600e165bd294d7c6edd2a4759af6c82af2a0eb3657e644b0308d18d3377214260c29b39b6a4eec3497382759556427155da37589e9829509285a216af2a2f188e5a2c50d1090a5858559284a1b1351b047478d35138ca9448eb0387faa6c75939fbc4520f0bcd1f818e9dc1da3966e1ad4a54260d46298c1d122385e68ad1cd4a7195c27ad0e169df3a4b67def2f3bc10308d633bf93ac657f96b298b6fb5dbad37def7eb695e25ae67779eb995da5aee7759ebc97f686fb9cb5f0df7156ed7e9891efe4217afd38247bd90c0ad7f23644dbe515c57dd5715591211373944859fd835dbb6368db15457565d515c6c11d5e7afcd192b9ba04c8ca9a2a312509455158c3508ae249113556728d1b1c74c04e5ae8b141557a5c1fa869e26a0aeb70cb92844d158c99aea1b224912ca24d821c7e64152a63740669c7839fe62ad6c56e282522d260b3469a58d274ab0b44e723a87eddc6c3b62b156d8aacdb1b4edee1c96739d418436e4dc636694f080e32b0a41d69db3831bca2b312cc64588c85b0a35382638f72a569b042163b9430935362be3918ecab8a4d86025cec5dd8ab0eae9ad41237c75a9083f4d71d9b6eafd23b16d0df1ae3b5a42c8d9390ca4383e13384ccdb61dbdc7462c4429a3f1563b8201b2d30e387e233ca01a7d78a341ac476ed217c2a8ed10e23ed38ead251ff2aa269208dda96b8eb3c14ad88ae3fe9d8fbacc78d883622a89b8a528ef33eec24e7375462aeddb94a59d1049b4c2569b442562c3958a8e70adabeaf773696a41f94ca3c5e907ce2712a4312de831d479215b1556a0c6a43811053436e5f32ffc476ef295bb477f886c72ac18abe792964713854d1d158c9c5473c09685881ebdff0060f280f2e8809a6372f99118ec38958dd7c53343915d857a0415baa2a51d26e29526d067087136284f062af9e12a360852ce9c295f3c8c5473c049b042dc3f119dc42d95942b6880cd26487b41d0abd7f4b4732591d756cba29a36a0e1c55f3c189e6891b720055a9ab062a3ee70a8695f56e8597cf6c816f985e16eaf350270b7579cb3337444f355d53918abe704c392f364239462a3ee7212d8b103d6e8d3c3e13e9008b0ddf105ae2b16ecdb9b457924e41fab20a8d82b85b86d519dd5a9da8ea1fb5dd96bca99f3bb38c9d1d6190b3b064b8320816afab76a433c15777f71c5e5766d7a2723c321ce192b1bb20362c40bb253e7494dddd73cca26eedab48a8e156f393c4612a55804e16b36a8ceed4657ce2ecfafca827d2f0b64fc558c291bf25bc2522d72abb850b45701434d775a49f965786dc1f09898b3036325b3f30c21b16205e28caff6c7b5d48f3280bca41b51d5c091f2e483814a55804cc2d6ab546778a3ee98f5bab29dabfd5e4b66c707ae056520ee8c516accaf32d8b375a2a7ea3794ad36a4ce12b4d8a138738e537c231058d8bcbe9d8bfd5d584ec44fd6f45b36b67d214769cac755889c296ab546779a527e9fddd5236362f4906c5f561493a32827e274fa5ea903e51755ee48bd022d10d5207fa89af8e4a523498e8d39ad895e9c1b5bfd8babff006f6bdbcc7c48eba725c7959ada614b55aa33bd7141bad278feaf6da8e69ea985a77e4251f13c7d2f6dfd27daeb4afacdf187f4cb155c70a52349947469cd6c62ded8fbfb5d695fc87def8fd1ce918e9c2b7959ada670a52ad2677ba3f13ed75a57f2abdef8db9b0d7c21405968c013f13caf4be51b8dd693fc8af7beb4e7c48ea2a0245a63a34e6b4316f946faaeb49fe457bdf5ca3aac7055c61c75cb1a1eb054ab4d77ca37d575a4ff002abdefa87136a4ce006ffd738d7da37d575a57f22bdefcda55620485f68fc7f575a4fd5aed9dc0fb5d56fb2b6c255a0c67b3ccc67b3ce33d9e719ecf38b5afca2d6bf28b5afca2d6bf28b5afca339ae719ecf38cf679c67b3ce33d9e719ecf38cf679c67b3ce33d9e71e233ccc788cf331e233ccc788cf331e233ccc788cf331e2b3eb1e333eb1e2b3eb1e233ccc788cf331e233ccc788cf331e233ccc788cf331e233ccc67b3ce33d9e719ecf38cf679c67b3ce33d9e719ecf38cf679c67b3ce33d9e719ecf38ce6b9c5ad7e516b5f945ad7e516b5f945ad7e516b5f946735ce33d9e719ecf38cf679c67b3ce33d9e705e79683d590c5ff00cf7fffc4002d10000102020709010101010100000000000100112131404151617181d110205091a1b1c1f0f130e1607090ffda0008010100013f21ff00c0165b6a9c72ad3a955bad1e88b303bdcd4c486ede14eee429c8c54493e711d7c315329ee9a988185d9310f6518a6d0577dea817008883fe09e6175a32916c4711e68a225091c9fd0f86b5b7f026270cf4ada2194329f1e1534721805d0845d9e519b0390e4d00d9d9c11884d4fa6675a619313618838d9873f0d8022521098aea6d3448e1741588475f2848f03b29871c61acc1211ea6c088d4f215058051df686749acc3b7171d1a2ad66dc0222607089349295c898133abd38b1e32e9533ce94ec9043693410813822be28e81b9d2035a63a3733b0fe3b7148c55bd91e698e12adccecfc51cc3e478298719209615a05c382e38935d307880a65e9af717ce1078e24e0158f31029cfc9901807f38903fa65dd988090f11fa3a91d75311478b662cf92a1b350483f5490f2ec00e45092d9c3c88880404c1dfb0239cc11c4aea3a45f70b3b0b9d10304a40dc544d86307387e201258072ad047d505203b03789082a8473b51f3335120b46f7b2a7712fb2d16e3b12f01e76c6c7ba7c4569c39a1e5344200822a3b82e7b901c94d405b7813636af0e567e2321a6ae3b53e6931bf77304757122010191473732721db84803bf8dd0f10b6273475f17bca01312e5d11378d7a561451fd157624f584f745f147a1e27092b4604bf9db29f84878a2900820c419a38811739eb6e67c7ab89ba2ae86de3698c8603c9d68cc2f231bce7b908a6b9903cf13b2fe80ff00763c81f9008d1c2102620d69ef3996d64b1753c48e5c45c507a7036953a2de3589514f8d7366690cb48893883b9249034ad47ea7b013d20ec5abb921848e0dbc4098d76d059e807316471ef49cde8a1821677fbc768e1e2e62eda2501306b08cf46c46263d692c29cdf72e6403086c9f11606d001ee193b1a4b87cc8c000fdcf4dac0bf88b236b690f4c8b93c45d2b2218906aa690004d04615712f587a60898268fc508849073995244830015eb6b8b3da10c63476ce32842468ec0275f19744302d456704000071a6cb6b9d162199971b010191472950f0513e3b2d911a090004ca032cf8f0064ca084b02a0078ff4a9fb7a8feefd9d6a4c9c7c63ddb3c09fd5db1aceced78fb6d04ad451582d2209100c51a1882200e23f8801c991e183b9100024d8149e490040002a1fe043c380a36d72442256c1bf0c88a2ae4a2d9e54288d75b8f8fc33cabfb76f3b60d527e8253b22e82b928d8944b053927282533f87de042c403b5bd9c64c0464a6a24f739a38c985e9a1110de620213bb9655ee4d31f7426f80de3b6c07250764133c42ae8ca42ccbddd5100120418b8af8b07c1b90c004f724a4688bb6b927166ff000df83b1c92e548922f0b5a28f817afc1964dd4a7d1f697c497a2e55b79055c50d8d891dc93f4e542ee6fdc8466517f3b7e206804a01b505001c440a8fe217a9f627f1b725546d81bd3e272b225c7875e9909827b74b34d3c0e4009cc0eb62e89c9c953a01bd3970e2412718f64fc1b896d8a7f50e63f0137401ecd4c68bbc0a148335914c002da64d36827803a2646a4d45e681c95224fc1481090004c94fc00bdb529c3dd5413d446a8ef9abc759bf338889cb528435cb5bd547514372392a700ba92cae37a71b146b82d0d9cfa7e77acc2f626e0401503aa68d62f10e8534838bff553a7b30d50333809a298431b921311768c194bf78bd0b9aad8f31a355add748cbf9ed7f71e537671b1d870130717a3f72218f58bf218228fa2a61623452c4554c011876bb816953c8f15c9a09da6180de1484006c946c368c2b0092a73e6fb4a1e40f2220022463b671b1d8286c07254d14b828208d6b13ce18061a0694f12a84c4d42fa23a09a181feed946c362304c418e08c680103b966a0bc6c79cdb4674d5b0afa50c120b82c53b11e0f446905f224f00118d7273a891f1bab4baee34c6c12c224304e72839602c044d5a8b0c0925cd3ce686e0f0ab58bf8d4476b8648b6b0e48a1b89c1ba8ef0660b2089a282410440856d7cf57bb7dc5f71c0d85e370ceb0091b94f54515189deec3a351d9b3039e25fca33e6bc0af72fa03d3773103b8e9a3b30ae8d141ac23a1f1477dbc04391bbbd19f22dce50dc7ae1e7bad5a9fd771df56b13e8a345c874a7f147faa69a3bb05c59e36e02075dd6916a369066388e0a7364b3a346560047025a8df192a41fa403386d62dde3bae0b4b74dae218dcb33473ce8310e5c06516fa3aa40f3483d4a49bc57d10864720e0ec898e7b6edd77736be896ccd22d20bb457ab347c525f057b0ab63d64dd5d2175308ad31d8014f0a167487e58e495158bf3c8b5a4be294c9e9d980401d37af304f44f46edb5d27036ec68be816524af42064a4390334f7be396f3d7072510a533313e292f5e1e7fc515db71cdfc529f14a66f4abcb0f5de30ac0728a9ae42ce939a0a8af560e694ee986ec4c94e68db79e3b49fac39d29bb79b91fed159161e8fe6946386880a10bc0191ba69b9a400c8622fa5336a28a6126f4d2dd48f24afdbf7409360a240e61674a69b63ed45ca51d14b7411324ab011061b8ca41e9f5952d8bc0d144f85532be4f26da59e8480a838635d2cdbdb3d14de99ead566036d6651a8ed1c589a5937a91514dca2bee2984a875855ecf20ec6721d02986d8dec68befad536bbb9354893e000430921471ae99ed5c68befad534469d3810c598a27c110673bb3a67b571a28b04cfc8a6ca6082aa342bc43f94df6ae3451a7387a5f273bd341f1ddd4566da679f1bc7c7aa8a3e0222970406b2e46a4de962fb1d17d8e8bec745f6da2fb6d17db68bedb45f6da22661cfa2fb1d17d8e8bec745f63a2fb1d17d8e8bec745f63a205983d2c5ed1e17b4785ed1e17b4785ed1e10fe9e85f77422c40f9e85ed1e17b4785ed1e17b4785ed1e17b4785ed1e17dc68bec745f63a2fb1d17d8e8bec745f63a2fb1d17d8e8bec745f63a22191f3e8bedb45f6da2fb6d17db68bedb45f6da22661cfa2fb1d17d8e8bec745f63a20498b36887437088cce3ff007bffda000c0301000200030000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416db4df6de4000000000000000000000000000000000000000000000006df7df7df7df6d344000000000000000000000000000000000000000000f7df7df7df7df7df6d200000000000000000000000000000000000000135f7df7df7df7df7df7d34000000000000000000000000000000000000007df7df7df7df7df7df7da4800000000000000000000000000000000000097df7df7df7df7df7df7df4800000000000000000000000000000000000057de39f7df79ecfbc9fbdf6900000000000000000000000000000000000067d56d7b3cfdf3cf3cabdf4100000000000000000000000000000000000057ddfcf3cf3cf3cf3cb34f690000000000000000000000000000000000005a5f3cf3cf3cf3cf3cf2cc60000000000000000000000000000000000017f46f3cf3cf3cf3cf3cf3c3298c00000000000000000000000000000000005fff003cf3cf3cf3cf3cf3c7e8000000000000000000000000000000000000c74f3cf3cf3cf3cf3cf3ce4a000000000000000000000000000000000000035f3cf3cf3cf3cf3cf3f68000000000000000000000000000000000000000067cf3cf3cf3cf3cf30000000000000000000000000000000000000000000537f3cf3cf3cf3ce2b000000000000000000000000000000000000000000001f3cf3cf3cf3c6800000000000000000000000000000000000000000000137bcf3cf3cf2f080000000000000000000000000000000000000000000002a13f3cf38ae58800000000000000000000000000000000000000000044d5f5ef8ffd2bfdb6f0000000000000000000000000000000000000001b5f9cf7df483fdf7dabef0a000000000000000000000000000000189fde73ef8bd7df636fdf79dbefbcbab14600000000000000000000008d73efbefbefaf0fde1dab4ec6fbefbefbefac64a000000000000000000dbefbefbefbefbe013e75fdd0c5fbefbefbefbef98000000000000000016fbefbefbefbefbe3830620820fefbefbefbefbefbea00000000000000015fbefbefbefbefbebca40208809efbefbefbefbefbe2c000000000000003ff00befbefbefbefbefa61020a813efbefbefbefbefbeac000000000000001efbefbefbefbefbefbf1c20b63fefbefbefbefbefbee4000000000000001cfbefbefbefbefbefaf042087ffefbefbefbefbefbee80000000000000036fbefbefbefbefbefbee8208cfbefbefbefbefbefbea00000000000000016fbefbefbefbefbefbeec209cfbefbefbefbefbefbeb8000000000000003efbefbefbefbefbefbef80116fbefbefbefbefbefbea8000000000000003cfbefbefbefbefbefbefb94fefbefbefbefbefbefbeb80000000000000034fbefbefbefbefbefbefa9dbefbefbefbefbefbefbef8000000000000001efbefbefbefbefbefbefbe7fefbefbefbefbefbefbeb80000000000000022c61041471c71841041841041071c71c71841041c71080000000000000000000000000000000000000000000000000000000000000000000ffc4002811010002010401040104030000000000000100112110303140204150517181606191b170d1f1ffda0008010301013f10ff000457957b057b387babda3f492988b3e2b930114f485cc2234eaf64d055e00ccb78d04f5f283166af64d0503751ece08b08ee53c450d440bec7221c4a40ddb5c3c479ec50312f7425c766f53bcb52f51da55539c9b6b45cc477319b7594eebbb82259b202d972fbd9adb2abec053cc273f7ed324731002cf10c98ee22d79ef2ebc6c2c198982161195751ee2e83e06725c1ac55e0a71a0f5ee5f8d2f8022f4b114bc1fdbc0032f8972fa1751762d6311d00058083eb9eb03d64c9111a748173654ec2f79ced65fe7480673173d4724454b7714b401477b43b8edfd234fb209f401a50b4a13db36ddbb81964a7d4481456970fc840b4256ed8db773ef5291ad5fb794fb875ff000f333f03aff33942dc9d70224fdaa35af2297d900eff00ecd49a7edfc761dd42e6ca070874f880c1f8dd39ecdaae7fa43f8a21a33ba73d9a81e30ff531ef5cff001bc73d9569c846ff0056f1cf68038de39dba952a54a952a54a952a54a952a54a952a54a952a54a952a54a95eddffc4002111010002020300030101010000000000000100112130103140204150715180ffda0008010201013f10ff009d81541c8f89611da302fb9f440de4f73bac4e91cc7047e8f96dab7bac4fe33122a69b2f6601206f41d18f72c3690043b21d7a2e0835b56e50fa7a09d6def04a76fa8cb27587585b532becca1aee6ded3aa22ab4a2a261bdc7d74907bc7416747be87b84e650a7e28a884662abaf7255f24d31b338cb1b2833471dcc167ac1655df069f83cfa43bedf036f1775111f282c17dc240400e6984455cd34ccefeb9452987283111310889bd1609dc00f98d300c4598b45b1122b19dc5500c5bf9a0c07a88ec55ca0d4ac8260ad18e30841508022c6ab8d86dd6b8c062b578767879ad669d673aceee0d91d27977c573ace6f59c6c5152e5e6458d8317ac6362a62ae6b223cec38f4571397488b7e73136ff15ce776faebe9b6c065c1c531b7aebe9bbfba94f1fcf4075bb25fe4b9777a3aceb725950ea6ee8ebe9f90082a5e5f90bcbcbcbcbcbcbcbcbcbcbcbcbcbcbcbcbcbfc402f2f1495f9dffc4002d100100010106050403010100030000000001112100314151617120408191a11050b1c130d1e1f0f1607090ffda0008010100013f10ff00e00c96214083a5ed84d9325dd11b59b07c8b727b850f1669926113a5256598e6f007618f16515f6b55f76485715269ed5b16557c8be1b2831170de33b2406af89bd63659a5a231bd043ab6423b8a9338175769b0382a04c4719ffc0a3105307a05c6aa163407904059ae83b0266d91ce4ad9aad57f223558bdf75576b2546629035553b26d62b0754f5efcaef7e79ca200099568119d9e5b43f6c8f23e9b49e3c6639ad6790a89088062254decd36145a03e1d7573b282e0de96095329a8fbd958aa0430297a5f05ec15b4c51cc430d14fd0797935909e580c34bb3b3b9104256581ebe16124044bc6ff007868ebd8e59c5fe8dc62da81663a5fb001e71ab5e5d249179aa0973d0fa5deec6334d425c462157b63672d858a315faba29ccb002d0c8ace4a2766f5f76009eb1b46505b8bf20e694f441e88c670b1ac361c827a40d44d213dd1a39a64c4573a2f40d9acadfcdbded9b5624ada51ee8cb1c23afdf8e72932a84e83dd119561304ab34617af38aa240f89607652c46240446666b47dc99c06e514f2165512aaccdf5e769920f339d754975f724924f4cfb479e79693b39063acfafb92086e1743857009044246a24e159d4fc9025f489c6e03cb85af9135c8cbfa039589197616bb36256cf0db2faecd17d8a06f523492d0da0ac5135757a4b6736900844f23c6c8b7126f5be17dc940254edbe0704b555460289f96c0a88040502f02852a38cda2fce4a81e43527362c90c25d7fe004e4600bd5c0316c84d345cde9bbe76bec0ee350cd6f5cdab9f10bd040d042e183cdb1b775d3a24cb3c70789c530275cdbe43dca252528d41c046a5a69043c8f59c3c0625dadcd75b291b4b1c835bae926b66c6d08222615a8f02981841190156cd3eaae0b4bfde2c5634001745c36277fc2672a8818341999989d11b1a01864472690f0c86b5a4d43efdc8c31084719b5e177de0faf591e5e8dd51e1c377b111d06978ef6612ac1476958a21651585250c7c14c78b2d642a486f1f90e22ce82a15473c0d2786f644760dee71c4000c923c0f579106e8c21f35ca9320902519a426259150b2e758358656dc0b1ca05d23f97b9c5240dd64af2bd015a6c6b68872cea27c8f2d5c64c77dc1d18742781aa036da87b9a272a53abfd1f42949057cd5f483976582af01bc8c486c5726acb9ee6732e751f5652504b793e0f72183542513bb603051400825e0684374f7b27389288511ed601d494c903e279800a684aee24e14bae74611df1854082060d75b067f932abf0639455b37823282604624015a67a5909ba2a985d7dc104bc5f1ea986002680f5292e55c2c344484effc7328861a8f369928202a950326f6d07a0c22351b290749f6f89af51ea9c0f71208899552cff29638cadc81d7992e83202a754755800000500c32f40501d2c1052e88f70a53414ff74f5104051986af41f1cc90baeb19e475675f564341ed5f71416e15dcf5084931a63cc804c0559bbd6b0347b88a1188724b31045426bce92729a5ae9c1e73f72ac3a2f327eecccd44c2b87361002ab06ada9b13f07ba32875a2fe9681239867fbccc604022b60a4b8bc7c1eec2f6246d64404235df9788a616bb582080ba9ef10019ba3cbc08ad074fefbc9a513868d828a44a72a98d1aed6a210106def50654a3772b4d29f41ef649c856dba00e6726d5f3ac285022ef7c1986558228888f2249ca52c0a09c59fbf300255753905899c2fb0e28ea0ff001eff00e7ad104d437e8ebf9eb53533d0d2de47dbdfda9189131b58b480f5bbf20d265bad5eff0023434f42cb0c4818beff007f4c34a8266d22ede2d536fd59ea0b51221d4b404f9b89fcb09503727e16641ada566ff0ad9b13b8255dac9554be6f94f8b0c3480208f7e3d5891dc2f0eb896615930bb730f8b48201bcc3b5a1c86a34766d4492ee158158a55b7f09cfdda56170d36b2a31bd8af34cfe2d12195e5575cbc7abef8bbf55f08842dd7a7117bc2822308d1b4a216b9dfaf8b3831cf1db3b3b54326a76b12e9ecf161af1e93611457b596306a6b66eaa65876b1ec727037c22d4225508a3f76c2971c096bb18ef88984d162a97c56e9f794228062d20cdb0472a3d2198f3ed30ced08a01159a6f785772c80508d466fd78b2ba5387dcdbe08b3a63f3669323ea0a0055622f96d22d7a989be5f362443805ee7c44c5c63402f5d206c5a08c8034895105810cbdb7384657b338bec311809207192f35f76a5b3342c55b2337dac05d5c7ba71c8f4cf6f1960017564ddfc00c3e71d73b46af90545fa6c62f18429630a22a15e991f82b02cc1d7edeaf592f2c4e5237acb746d5b5c7657bd92351d289ee918488508345dbb0590d51bb13171f030c57d483e0e5cfa1ab2fc27d0f87915424c73b21044340178767f08a8763d3a3b0eee09731e2813019eb472b404d174a2eefb861cbdb9700de7eb2d2d02174517395f27ada74dc14575593b58551c84df5f8368649533cec8f6b2cded785396981880d4ed4b0a22736f013ac7fa7f057682e37b3e8f96dbb94dc2f3b7c7e03a4e6405fff006d311081c05a1da38a14b81403025034a5a0f6c0f5cca9e0b3570e540eaa53a5a21744d72e011ad80314c21d928fb288469400462ce166e9b88aa72928774b351f4f37fb59b0dd21c361f6b4d5ac71ddafe349350fc9ec1436b6d44cf62e7f3c513b1284c4adc77b3ac5338b67e20a6be3b536b34b256e286f2b8b0d07eed55e46dd5f21f8f525f09b1e822c39d9e566dab138df08ead99b951e7d302ed361049089263273f3b90674c780d5d0b277082b9d428692b67a1d922d4c0c0e87e78e80dbf86ab7bcebe9b1033d8ebf3c3b2407b3fda7adf03c2b7abfcfcf0e715426ed0fb7d2bb10c9c97e3f3815426a3d2e9bc0eb69b1ee674dd6bd9742c0685cb5a7825568c3ce2c2f530d306e92f6a0e782cd7977accb2c0e474a011208f7b2e98f53125dbde3afa497dd066fd173f59443ac806bd8b380cd8645c1dbd54c69866eff00dee59d7100233324facd73dc4f83edf427cf3b0015f036952a626e2d0ed1c8a75fa2c9324b933112c49e308f20f0dce15839a62b45700a36086ade1756bca557a02b8f3f6efea26d4cf87f7e924211a108f98b0daa50732fe09b49267a0fd74f4c31540c743f7ea505395f17c209d79324e044461132d6c4e845811b12e8627bf311c0cef90c1ad20d6d3f1c13729636ac0607298e43817aa7b3a7042a15ccf85b30eccfa2ff004d8554c613014f80b6af65b57b2c1240d80b34b9a8f9a4b6d4818e87ef82be14ed95f0e5084d0137d4eb4ac7bcb3d450426910f2f810b4ff00aa01df9566d4088dd15bec642246181a790f05c2ac45a71c7ef57ef82bdfee1c02cd9790257b5a4e65b59816edb0e55d709c55e8f2f2eb8822ca07c1e5afee41ce2821d8efc1567e925c354b70fa89f47052b0fb8aada29d79666ed49b3ade397c2f2d38851d9d5cb6aac882f0bde77382ba44af11f7c35c6ea1b0fdf014a0704ebbe21cb4a10495bd01faf2cc0337169f99a9e72bf7cbe2bef32ddcbab47afac686a1763f070ce9fa087e9f53919010157b0d92fd76855c695e5a6290fdc3c2f2d1430cfea8fd7318273e7490d619e9eb1a359f785fce1ab179dc8fbf558554d771b453af2eb4c0d3519b3c34fb093f0f2b003117309370d246651e45867140664713bfa5f8c23ecfdf0eba076f554406fbcf883989ad9577007cf2b08b573585f98e66b98dd35eed0747d23a685dd57862cbcbb19b0808d1a9ada5e84b2097e2cf462d62969a7313c32a9a428edcab96df3d407cf32a65206950f10dfd211343bfcdde2ddbedeca6e08570d56d70efccc6b6a5e827d8f2bfe832f33142de3535d29658e760c4f7b570a407747d71570b8fc165192064ff00a2474e66446a1d21fb72b92ddd039a570e02b989e6caf9f6cbf7c4b84137497c2cd54d5bc52bf3ccbd653e8b95ac170eebcd4c8bd5aea9d52075b0335ae913173b4471385c91720557680734ff00a1dbca9117c7cf34163302521199de4b0ea291c292788e9c33b502790b57a55b2d5488d050be20e9cd3615e1272b3d928ec8f372b6405aae074efc20bef4eb186b0275b4c215e6a5fbe6a7dba0622fe9e5592cd2f9907d73607855175dcec28f4b402239dea9e382586853046768075e6d0c4d6bb9eb772b3c8fd0ff009ce464d40dd25d585dbd6e28075a4fdd8225112ec5d570edcdcbe2f0f71e545c3247d91ce4ec921ce5886a91eb0d2bf5d2c41d62635b2452473497e5e6c10cdc771e54a75093679c844b1e8c550765b1c0a69cb9ac466563d260549ce9bda43a3ce4d11a9535f72a657597d242fb4756c1cceed2da6edb22256f50e9ce791f72a60f517560d477bde859cc8fdc82755fd6d38815cd52be79cf23cac92404ba73b6dd194c373a44d955050144c52f58f3a2621bef2b465c5fba7ef9e93ca6f977543639da5db9fb2f2b277e943f7ef6e9c1bd833cbcaa09d5102ab908eab154033fc341020562c58b163a2356fc20408102040810231929cef8e289122448950292df57d28ce953287e7f044891224489129b46307f1f04081020408102040a324b1a7f3c6b162c58b1610eadc381020408a9ea9da41e310c84ac002075ff00df7fffd9, 'IT', 'yanyan12ros@gmail.com', '09085881051', 'Admin', '$2y$10$DZjbVjkmjT3oteId.SSEFuRrkCGC1t2I04X6x/Yh5my1rsYrjbtFm', 'admin', NULL, 0, 'System', '2025-06-22 18:08:22', 'create,read,update,delete', 0, NULL, 'active', NULL, 'VV2DCNSQNRSJFZHTEUFTAINNX77CINIU', NULL, NULL, NULL, NULL, NULL),
(10, 'Christian', 'Dacles', 0xffd8ffe000104a46494600010100000100010000ffe1008645786966000049492a000800000001000e010200630000001a00000000000000427573696e6573732070656f706c6520666c617420617661746172732e204d656e20616e6420776f6d656e20627573696e65737320616e642063617375616c20636c6f746865732069636f6e732e20566563746f7220696c6c757374726174696f6e0000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc2001108018e017603012200021101031101ffc4001b00010002030101000000000000000000000004050306070102ffc400190101000301010000000000000000000000000102030405ffda000c03010002100310000001ea8000000000000000000000000000000000000000000000000000000000000000000000000000000000000afe7d5b744d779bf94d77387ac22db27deb086e971ccd31dc2470cde2f9ef6f3dbe6000000000000000000000000a2b0e3b4bfce033e8080000006ebd0f84763d70b417cc0000000000000000000007873ad36545c3a8cb8a2400065312ce544d1364c70d7edabb15e3b458721ebdaf305aa00000000000000000002bac68a279259d66dbcdd77945b339efa87bb7263599d70898d24ac80055e83d4b40da959d9b8cf53e9c7651ae0000000000000000000028ef2ba278cefba0f45e4ec9a39ee0000000357da296d1a3f4fe61d5bb79f621ae0000000000000000000031651c1fa473ee81c5db2c617000000015b6502639e764e3bdcbbf9b20d31000000000000000000010a6ebf8e9a95dd7cce3ecb01500000000833aba6293a2e8bb3eb4d80777180000000000000000000d7f60adc75d7e64499c1dbe09a80000000f3d10ecabafed1643d2e000000000000000000001f3f485060d96978faa20c36000000004a9afc5efbef77206b40000000000000000000005758e1a5b5f7be79ddc00000002d6aeff007c730ede5000000000000000000000000aaaed969f93a210e6e8000004db57eedbcf7bf8c2f500000000000000000000000079ef86b1f52ab3ceee92f8f73b7d3e47d3e30a73ecf4975ddc7f437c8000000000000000000000000061cd126bf31e411471367f8e5ead6df3b367a535a487572b3e0fad72962ba0000000000000000000001e6246644c531371454d7279f098cac7f67b4779c969b56751e5d6b8f5f583ce9f3bdf9f9f0c99a289ff0075bf516b044cb1399e7b1600000000000001f31e3cd2562c4b54260000003de73d1749cf7d3765d6b78c7af71f0eaf34000001971226566af44d922caadc120000000226783340bd0000000003ce4bd139761d8b9a6f73eaece8d27abca098000000019f0226c98f25340480000043c3ef97c826000000000347d3ecab797d40adf7fda79bf48e8f3834c400000000334caeb1a5c22e00003e7eb12210d3200000000062cb5916e54393d5032f61e33d575e5b31bf10000000002c2be6d6d94574000011a4c29ae217cc0000000014f71495bf321cbea00ea1cbfa6e9cf763a38000000000126365899a29a80000af9f5d6a05a8000000000a2bdd7eba7371cbe980e95cd7a3e9cfb08e8e00000000007d7c8b279ee7b000018a14b896cc2d50000000006b9b1eb35d39e8e5f4c0744e77d074c3671d1e7800000000013b260cf9ea090008b1e7f96a414e220a70829c20a70829c20a70829c20eadbb448bf1575b63d9c91d6c724dfaf67db2f94e6bcb0538414e10538414e10538414e105386195f1f75b8240000000000000000000000000000000000000ffc4002d10000005030203090101010100000000000001020304051230114013202106101522313234355014236070ffda0008010100010502ff00d39f94c470f5758485d7dd075b9663c66602adcb208afba19ae475865e6de4fe24c96d4444cac3ef83ea7cedad6daa9d5ad4cbafe1552a0984dbceade731d067dabfc0992131a3c8796fbd969b23fa61effb4726f7f3419ef4354294dcb677a624b9c6901685367cc96d6b0983214134c7cc7852c2e96e90710a6d62932bf965ef6a2be1c114e6b8b29f65b7d2ba510f0a7015296134a48453a3a4218691cd508dc767ba9aef1a0ef2b9f5628a8f265a8b7c2963b3ead69bbcad16b4c14c4db0b2d6d1ddd9cfafde54537c010ba44cb572d618a0a74a66f1c4dcd88bf1b2d48b5842968b29fbd7cad7a27c5cb3fe1915c684da8de4876c2aab68e0c2f899677c3a4b6834c776f2de4c3f3cd4dd169e7ac2cb513d215393a45867e7de4d2f3a7d4ba663ea15eb08bcfbc988d4b4d159f4d550d1a16f0cb5275bb0f3b4ddea22d0b7a65a890924b9963a6e708b4fc0985d32c32e9f80ea6e465693623f064b7a1e38cdea7f86fb3662619bff00194aff004e74abfd3f14fa14866e04a348b886a42e21a90b881a8d423b3682ea5f88e7738d25c0b6169e4430b506da4b7dcdfe29f53ef524943fae3f8892493c85d0ff0004d4440dc06b331af255a67f2c714999fd51fbf504b3204e02511ef0dc206e183333c152756ecd14c716dcde7233204e18270b6a66440dc06b3c95d6ac9a282d5f2f192cc13808c8f60a5e7ed0b85a8ecf2cb87992bcce2b6135ee3ca14877853b3b6ac8b3d0b3d55ee0c1ee2e8719de347ce83d4b13a7e6cfda177cfdf4076e8d9da3f3623f5cf52738b3bbe86ef0e7672f5c2af4ceeaac6bd791a5f0dc23b8b3a7d303bedcf523d2072d355740ced7b703db0ab7d772d23ebb3b385df767acfd772d1bebb3b5eec0af767adfd772d13ebb3a7ddce7e9b0aefd7f2d0bebf605e9cce7b7615ef81cb41f83b06fdbccefa6c3b41f0b97b3ff000f60d7a733db1ed0fc5e5ecf7c5d833ce692316245891624589162458916245891624589162458916245891624589122233213e1108784421e1108784421e11084788cc74d89162458916245891624589162458916245891624589162458916241248bfe8fffc40026110001030303040301010000000000000001000211031230042040102131321322414250ffda0008010301013f01ff006034942985605685f184ea71e384c6cefa8dfde0b440db0a1109ed8ce3ca0a1428d8e553c671e53779553c701b82ae7a4db9c888382a325939e89872760aae86f029d4bbb1de4c094f7dfc06183beb1ed1c2a553f0ed7380f29ceb8f0e9b83c76eb0ab3c38c0e1941c5bdc26ea8ff49da9b7f13ebb9e870255caeeb4597395665cdeb2ae538cb94eed39fbaac61877dc81dee3834adfe93848847b6f1bce0a4db5a3a576c3f0372b7b9ebaa1e0e06ed76067b0eba9f5c036bb053f61d753eb95d8297b8eba8f4c23610ad56ab55aad56ab533eae95f3b57ced556a07b602b55aad56ab55aad56a1cbfffc4002411000103040300020301000000000000000100021103122030103140214104134250ffda0008010201013f01ff00609857ab8a92ae283bc4e319b4f849c6e0af0a534cef29e6020e217ec2af2a79a47e93379557acd9da677e0ab9b7b4cdf59d6b54cb736f69950fecdf5c4b50d1444bfc15695bf23368930a9d3b3c0f12d8ce8365d3e2ad4bfa18b5a5c602632c11e3a8c2c3f3850616893e309cd0ef829df8a3f94dfc527ed53a0d678a1472f30130c1e61428d70a32a9d26779c68034553f4818f3b8c9e29991a0ed3cd2d0ec468775cd2ef41c5ba1dd734bbda343fae69f7a4e12a55cae572b95cae4e32158558535b055cae572b95cae572b91f5ff00ffc4003b10000102020509040903050000000000000100020331101121304012202241505161717223323381041342526282a2b1c191a1d11460709293ffda0008010100063f02ff002776d11ad5d9b1effd9684160e66b567ab1f2aef33fd55beacfcab4e0b0f2352ed1af87fbaca84f6bc703b172a33b90d65110bb26709aaccee32a1b8b5dbc210fd33fe9fcab36159a514c9a8be2b8b9c6f07a3453a27b87770d82f8afd5ab7a744886b73afa1c4f6a479ec06c01dd65a79dff666b66b6992cb87e63763e244f79d5d153c1078e7e8b1c7905e111cd5a583cd78adfd168bd8e592f151a1a6becdda2ec74777c068683dd1a455511b5aece2d5cc2f118ad8adfd169453e415a1cee6568c360f2ceb3c46ca982f332db71b1bcbef4447ef355f3ea91d214378388c6c7e5f9a21f1b6fa13fca8f9ce3638f80d107a6fabdce1443e249fdf1ae6ef15510ba45f45a3d1c7c18e883738a85d22fa374aab7d89addc2ac6d426b2d8c01d9569dea0f4df46e94e7bda0e959c154678d7289cab50b95f45e49bc6d4dc69a2cbeb6818d0ec117636a2ad96fc0592deaa18eb5592beb64acd800df13b048be0361650f3bcca3e5b12b6f76eab7777633871b868e3b1f29bde551a26a6a74541653bbdb22d9ef5bc70ccdc38ab27bf65da015fd3e48c996557ed2b001b1a6acced13dabec6ff0034691ed5963bf9ceb54f1b629dc4431351c9037510bd5eb39246f1713c3daacbdcbd51057417ea862f6d56602cbf850b58d2a22b3daaebbfb6faac04489a89b3950cae4ed1380ab191089bb4453628713de15ecb850b70ca398e87ad87efb2e33b55750cc0dd4f1938a3807bfdd15e6b5e26d35a0448e006263f4e7403f0e246023f2fce741e5f9c01c4c5f2fbe742f3fbe24e01fcc7df399cce00624f50ce1d4710703f38cef9ce04621bd79ceebc40c0c3ebfc6744ebfc604e7daa4a4a4a4a4a4a4a4a4a4a4a4a4a4a4a4808ccca02d9af07ea2bc1fa8af07ea2bc1fa8af07ea28882cc906d9a92929292929292929292929292929292b3fb8ff00ffc4002c1000010202080603010101000000000000010011213110304041516171a120508191b1f0c1d1e1f16070ffda0008010100013f21ff00a70c8be04c7b2831bc59bba34c2f3be8a74d0fd5159d357f48430bcefb26e0631219b2cfcc3dc960d0f263a011a2b5f1ea7e911210929933350162e9158a8400f00018747ca200093837f2214002f74b33929ff089ac2bdd0c97be1c8646030c4b827132739642b41208209044884e4cc3a281e4062b81d77e79af9800bcd3e90d9f23ccf036e20012600229fbee8ba8877a76c1c7bc4854ab51017ca190bf0f520dd02211f1e398341ce44b395c7a5b9b79863b50cf1f644c8d84de3428f310307bc2fe715733a12bf7d10bd44f4a3f1a7080c42f0f1ca9248c3a840f8b69333806ca1b36601e9fdae6c036f94353fb5fb6dd2407651d64ee35d00199f9a3d5d2db9e7e2a01965aed713e287a7f496dcea119a1821619f615da0803bd1a1a3de3f36ec951baf4d85703eb11423326754211215b4614ddf82bc808445c89cd96b8db58882d00f22e27a93bf1b6bdd209a586c278e9debbb4dba73e33b96f42dac74ca885e210006000602b8003002302800300000609ceb9b6e4240a70c1c6c116062a02642da2344051e19ee5807846bc8214002dc00600466a1ab107ae1b40e01d001818720d1e5abb5796e4399f24613acd162bdfc8a19c0d630cc72310e18c9108c6f0aa21085e48000309724324007c00202a004788200a12e4a6e1517aa18a8412bb040f7f75945925944477be8a104eec541e88608983c94a428961b014b467248c68113053d19c92c3e250531c94dc3c1bb605bb08d93e355b760e0360f2299020dc579368862e0731b418a397772f8a85ef061c03815e4faa0dceca456b1204cb2065157200a685c20b205e887a93600283f46478827412c897e192120a60144ce0810646c934320dc745deda225e7544b8506081ea103f143ea267a980f940b0aa05a483bdf541b8ca68b05df7a9ceb8f1002f11bc032141ecc0007de47be6bb4577df5cf164afafd64bf0904a877936fd2ddac0d974ab25f3b03d061758fe3d2440602221004dcf55f60d7eadc661607853036a180e07fccc8d3f4f606198d59b99b03305c3a610e0700c5754c580d84d5131b2b03b17bd811249cccc4f0125f03d10e4a1c5809cd954936bb03dc631c443112d1da16027d352525836cf0e2276f179580a4a927d360f5b27113b573375809b5d493933b3144ecdde7b013133a8262361f4b8f113b375872703c64d618fd39f11c630f82c24fc71c233b09763e0f1138f03f02c271ebc6510b0942bcfcdc45070f82c2510e322e1619249249249247f6060708af77d8bdff62f7fd8bddf62f57d89fc81c1c636192492492492432e1fe8ff00ffda000c03010002000300000010f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3c89eb2f39cd3cf3cf3cf3cf3cf3cf3cf3cf23f3ff00ff00ff00f77cf3cf3cf3cf3cf3cf3cf3ce16dfff00ff00d3db1bf3cf3cf3cf3cf3cf3cf3ca3db5fb9ef3cfeef3cf3cf3cf3cf3cf3cf3ca8cf3cf3cf3cebdf3cf3cf3cf3cf3cf3cf3ce36f3cf3cf3cbecf3cf3cf3cf3cf3cf3cf3cbe2f3cf3cf3cadff3cf3cf3cf3cf3cf3cf3cd08f3cf3cf3cf1af3cf3cf3cf3cf3cf3cf3cf92f3cf3cf3cfd7f3cf3cf3cf3cf3cf3cf3cf2cd3cf3cf3c93cf3cf3cf3cf3cf3cf3cf3cf3c57cf3cf3dd3cf3cf3cf3cf3cf3cf3cf3cf3ce30ff7eb5f3cf3cf3cf3cf3cf3cf3cf3cf3c87e71d76af3cf3cf3cf3cf3cf3cf3cf3dda28bcb62f6a870d7cf3cf3cf3cf3ce2f0610410418d7c410410629faf3cf3cf3ccc1041041041cd0081041041052d7cf3cf3ca810410410412018c1041041041ff00cf3cf2b0410410410408415810410410410fcf3cf2d04104104105604118104104104117cf3cf38041041041042041541041041041474f3cf22041041041041041501041041041056f3cf200c30c30c30cd30c5430c30c30c30f6f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cffc4002311010002010305000301000000000000000100112120303110404151615071a191ffda0008010301013f10fcc71b05cc07c4f9c5626597657ede2056aa1a763406914b404a659f9be6c105b10f32b012ba8f30e0efba1396b18ec323d6f116037ce860506b7883ec1bf4f7395ec153bf753ea35932f11d678ec29dd74fdbb204ff002d20dc358f65752d3ca5329829e9af66e88c594c3605c206599885a22a7b041cc4788a7896f9830f370416f9d160c87bc0bb607116ea430f31906a14e20bcc078d7460d8c2a96ca0b53ad53641b2f52b6f6285d2ebeec2c5695a360527d874c3b0ace958d8fee3a9c7f7b0f3a7d763fbbaf1fef6061a1676e1d970342adcb4b4b4b4b4b4b4342e27ca7ca79012d2d2d2d2d2d2d2d0515ddfffc4002111010002010403010101000000000000000100113120213041104061517150ffda0008010201013f10ff0060728aebc1f68141767d2a546bbf67d1b1b837e54227dcfac3b12973e12c598467d62bdc539f3da8b7ae7c22d86b747d13135e09dde75bcccbdefeebc1014bd9e757aea635c0a5ce97b33e2b5a90ee00fbe85f6b7f21e920b875002a1e955c6e60cb26d2e7695f4c6f00a2e3b75510dc4dc82d8967a00b0703288930ddc5fede02218fe628e33f7006a049137aa8627a895afbb83708b0306cbd69712b5051c170f109df499e0542f95ba700d277e0c9c68db48e0cbc6ba71e0cbc9e5a02152b2929292929292c03cc35cca4a4a4a4a4a4a4a456dfb7ffc4002c100100010203070403010101010000000001110021314151304061718191f020a1b1c11050d1f1e16070ffda0008010100013f10ff00e9d318c493df212bda9142b305eb77b526d0925ed4624799897e557f98fed31234e11fc0a2dae27bde8d29dc19f5bbdab5792087332ebfa508572c69d3ec6035a780d60903d9e50e6d2f04952a715bbb0c77c4bde313836a57af0ba8e058e4b6a18d094148191353f4404ad9ac1df07bb6d5113bcaf0320300320b1b47c2a949fea65a36cedfa0b8dda4c2b60e2bfdab8b40c865a005836acd985108982711a9fa30532f9849ebfa0b03d019958792f76ded6f1575cd3350626971a55823a05bfd0e09bf2b60255c8a78ee1f04d9d083f045ac4686448f2f5286285340dbe2051e2139fc8b3434f3c6bd8a797ae0f4bd68d4af722b055fbf735389f84bc0245a4c73133ca75a2fbea5a02702c0f768200d2d44452452c980eac509185e587d42e7c5305260387547c53230a65fe34b6c5c4bf54247513de15a8e5de247685434e99857bb2d1622c0c8b1e90f7026c732f839718aee54489ada91c9096b70eeb7c697504727f009eba5c04bee3b6d7950d942060188e8cfe19357ec1be9cc0ad8f8256741630cfea7d06d8a1ae2eec3eff0112912c71df0d58b9521c449f14330eb7ac30c5b7127ef6c2d0bf719fb7e19a23b4207c6fb321239d44fba6194cd8f4a68c4fd476d13897b296b0be94ce90cbe625be9c2b00b27c2cca6aeaafd4db41e62f76468875301aa83e6b09b87200fadf50801595e1ad4da39305ccabc586a5a217e18db025c12ef0545649654264d194ed4ca04461935df5c13843da6ad54b17a87e06806542e7247d6d816c126e6310558cbf7381ec14e04b0cbca277d54c5987b4510644611244a1a4780007436cb5ab1013b348682004074a74c5897b46fb0612766e1eff3468110ea4ee0acc8a5d09a98203db31f7f8df4fc0508e951db8e1790ee11cb84c5e4b47e0280df9bb062092a342400c9c1db439348709a2a40c008dfda9c6622ebfe6da15641e98fcfe8473c1dc5cf7a0a4089647680a8055b0568209e66efe89518b5864ebcb68a651847375e5fa3271144239d000ae267ff003c7640021961fe78d1b10040197e900a1247268d1118116960d81a2231b892494200101fa46850c8a6623c579fcd28a1142acd09c23a5951ff005fc44ffd6b29ad2ea50402805da33119be6f3f8a30333f4b86f37f054a65e275d69a58ee67531a4500899367f01002ae45da4867b99d0c68a948ef89d34fc63bccfd23c70ae2ab6e5e80a3948b5c06f1472cc46af85151d247d1c106fca864fd0e7834c68d8af16d56e80d051b6b1f4100048989fa06dc534ae2426ebceb3af1a000240667ec31e23afa0cb5cd46101a0a5629c6eac309d1b6f66c90e2c5622796916e6176b1686936f4bf114024a93360cdd281467c647a01f2b9afe27f1616c820f22f392548dc64c9a017a7e03d383c349b55808d4b56225f128d924e0ee84c8d0565e26d585c1c148a52baacec45192d4b03585298f9182ebf8b97243e65a54b01fe52addbbb145291d462b1b03829965e22e51322edd4055b53ab6cf16a552a55c576c6fea1f20072985791f89a7be4859177384db0511489994e45f3c5e84491b6d559edc5abb7501500bab91ad3cf2ac3a581d81ebf83bf0ae5b5ba0dc086f760e8ed245c4b1b824388b99657a495858c0fc2c52c4d12e3dea0861c34459d11dc2057059d9c41c0fbbb860ec14f800f7f45e3a199e37b0eedc261b63ee6cf8b6aede16c62d5f5053a2f85ebe8b2c3c32ffa04ebb870ad1a363c1c5b81da07771faa50f2d2716efa16c4eae07ea9a3113198927b3b871b06c33a913506e0eba17bc43efd4ef921799fa6e1026a4d8fb9bb8c971f418d1494c0bc1dc0f6076320680fbdc10488613d41494c9b83b8100684d8675ce86e0827424cecf51094a179cdfbdc3950d870285dc501a8291c6ef5183101e723f7b84c571201a3d5ce56dc4802c2c5c6dea124c65f516e3ca56acfd516bb71002b0b0f1f52634ccdeafb8cc5a7ad26905dc489d6086b1fd3d46deccaf5fe1b8f3303eb292108c6bc0b5e05af02d7816bc0b5e05af02d7816bc0b5e05af02d7816bc0b5e05af02d781687ae0e84226c9957034b80a5c052e06970b4b3feba1089bae55e05af02d7816bc0b5e05af02d7816bc0b5e05af02d7816bc0b5e05af02d7816bc0b49202918ff00e8ff00ffd9, 'IT', 'yanyan12ros@gmail.com', '09085881051', 'yanyan', '$2y$10$rUuN7oJf4KEieNMHE9TrU.Nd41t1vMvORKnZ1MpjDOKpE4ZY0OiLu', 'employee', NULL, 0, 'Admin', '2025-07-03 23:07:22', 'read', 0, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL, 'emp_688122ad69a257.02531115.jpg');
INSERT INTO `users` (`id`, `first_name`, `last_name`, `picture`, `department`, `email`, `contact_number`, `username`, `password`, `role`, `manager_id`, `is_deleted`, `created_by`, `created_at`, `permissions`, `failed_attempts`, `last_failed_login`, `status`, `deactivation_date`, `otp_secret`, `password_expiry`, `account_expiry`, `suspend_at`, `suspend_end`, `profile_image`) VALUES
(11, 'Mary Ann', 'Ragmac', 0xffd8ffe000104a46494600010102002500250000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc20011080200020003012200021101031101ffc4001b00010002030101000000000000000000000006070304050201ffc400190101010101010100000000000000000000000102030405ffda000c03010002100310000001b50000000000000000000000000f27a71b9d2ca915dd3bac792c00000000000000000000000000000000031c22597f0211e71d24f8a3a9653d0832cb4fa34df42cb535e2318b24f18c0c6f060def8ba0cb89334aa1eb2e9dba4ac6d624e3590000000000000000000000000000183356d2e1e59cfb00000000000d6d91cf66c28fbf058134a32c6de25a358000000000000000000000000006123307cf8397605000000000000696ef8349f7e23df816e7629db7f7cfd8d640000000000000000000000011097d539d688c75000000000000000d6c1bfa29f009e40f3597735f63a72000000000000000000000000e55613286f3ea1340000006cc8b3629f6c2dce76b06e69f5c8500035b67c9a21009d4ea96b9f7cfd0d64000000000000000000000792b5e3e4c7cbb800003d9e64bd1ecf0df9f471d01158cd875efa71f074c80001a78f6b55005a3574aae6ca1d3980000000000000000000039bd28e4b5f0e7d80000fb37d292f0d871d00020d39d0dcaf9f7e7ab980001f343a1a47808d8d7179fde4f5ba710a000000000000000000010d994073a8c8c7500074b9d3ee77a23cdd0000002291ab3e0bdf1ca1db2000d5dac06b0402c49857562ef906a00000000000000000000ad6caab33be70c74000eb4eb87dcf2f40c500000063c8203cdb3615e8c71c75c80c597c1a4100eedaf4ddc9be61ac80000000000000000000a92dba771bf233d007df9b7160653c7d400000000008cc5ecee5f5cc0dbda3df2f9f5673c2019aeea32f1d63d0de00000000000000000000c350dad54e3a067603a7ccea66cf0793a00000000000c39b0cbe383df2d778fa5cdf671d0f9ebceb202e9a5ae1d63a637800000000000000000003955858f5c73ea13403a9cbea66cf0793a00000000000c39b0cbe467509e6f4b9beee1a5e3263d6405b35359facc946f9800000000000000000011bafe7107e7d4268075397d2cd9f0f274000000000018736197c8cea13cde9737ddc3570e7c1ac80b22b79f5ccd874e600000000000000000004321d298b73ec1280dbd4fb167b1e4f1f500000000001833ebca3c67505d4fbf3dfe7d7d7d9d6b004de112eb2c61d39000000000000000000015ec77b5c5e5d8140026dda844dfcbd0314000000003ce1f7e33a727ad0fdce38f671c3abb9a68024b1aeed96b8e9c80000000000000000000abb99b9a7cbb80001f6c3aefafcece479ba00000000f9f70c7919deac0fabc8f5f10eb9f1a5bda2023a7ccdc2e81d788000000000000000000154e8c863dcbb0280001309056338f3efac396800001e4f988ce9c4d98675cf81eae4079d1dbd4401b9a7202d41d7880000000000000000001c3adee4af71d23a33b00001efc09a772af9e79f7d41cb401f319ef0bee75f391b106ed8f7e0f4730a188c38840166c4ad4d6037800000000000000000001e3d8ae7837245f1d206ded1cec00004e60d39e5aeb8f3ede3d8c5f7225f3e8b391069cc1bd180eb93ce032ea7c20dd34bbb2598eb18b31bc0000000000000000000000034cdce7f0f875268a6869eae5f98da9918c649cc0a79e7e9d81e0f400001c8834e207eff3fbc7f5e8e7e3efa1d495407732b1fab5bf7329634b760000000000000000000000e2c1352c58ac0fe7475b926a36f53a07c0a0009e40e79e6e9d81f3bd2000071e073c81fd1f307a7980063d4e873d1d6e489e4aa9966deea8e7dcaf78400000000000000309f6bbe571bac0e90001d0e7eec7a0a0009f406c2e3ae9fccdf3c7db1327cc5f0f7f4c7f727ddce1c06c2af7d9c43b64003ef3f77490280f387630e52cb2e86ece2dccc19f9d00000000000056b3fa5373e0ed000006ceb7a375f7e4a000b0abdb0b0ec0e540000e3d7b6157bd606c00fa60d6f5e6c00063c9e2310cd975a340de1cdbc33400000000008e5576855fd60748000001b39b4b7a5f80016157b6161d81ca80001c7af6c2af7ac0d8061cfa279160003c7bf118866ad8a9ed2ca5a39d000000000023157da157f681b800000f467cc4a000b0abdb0b0ec0e540000e3d7b6157bd606c030e61a0f5e6c00078f7e2310cd5a556da594b473a0000000000462afb42afed037000006ce0dd8050005855ed85876072a000071ebdb0abdeb036000c3adbfa49e4500f1efc46219ab4aadb4b2968e7400000000008c55f6855fda06e00001f77b436633050005855ed85876072a000071ebdb0abdeb03600068ec6b20500f1efc46219ab4aadb4b2968e7400000000008c55f6855fda06e00000fbf06fb067940016157b6161d81ca80001c7af6c2af7ac0d80180c1f0b0001e3df88c43356955b69652d1ce8000000000118abed0abfb40dc000000fbbda1b119c280b0abdb0b0ec0e540000e3d7b6157bd606c03473eba050003c7bf118866ad2ab6d2ca5a39d000000000023157da157f681b8000000fbf06fb5f625016157b6161d81ca80001c7af6c2af7ac0d86b987e1600000f1efc46219ab4aadb4b2968e740000000000d1e0cb15134b09134b044d2c1134b044d2c1134b044f3498b1849c463b3bc3132a31328c4ca31328d1e349d51849c4670cb044d2c244d2c1134b044d2c113f32e1104bcb10ef7440400001fffc4002e1000000404040603000203010000000000010203040005203006113440101213153135213250162414226023ffda0008010100010502ff00a13180a0accda27033c6b1df1b42735667821caa07e7aee5142159c9020d395e3bbb982ce5684e7298c22f5babc56593408ea706185953ac224810cb8a6a1d33349da8486ce52724fcb50e54c8f66a73c08888d483b5d08ef26e92ca9d63f110ce0c5ca84553a2a4b26a473f94b2a54537cf0ee94d81cb953279a73fe408e4133782e95d91cb9532598f5c3f1a78eb94bb430643c4a6121a56f01e37fc459404925941555da18330a183a334724301c9f873f5f22ed940a70ebbf8fc37ab75dced87e428454324ab754aba1f833457a4cb70a053871cfe162052e228a8b0a32b084daa04800ca1da7d27360c19850d5616ee0a60317f026ca751f5a692ece0a502978ce53ff6b270c8d44857eab1df98794a73731ec14a263316408052f12eb37b2af8a30f2dc8f37f323f231b01f22c1a0205ae648f49c5837c850dd4e8ae03986fa7a6c99d89535c82c3d43ae80fc59379a252a7565fbec426b0c1bf5d6b5356d90d853ed461a5336fbe9f1b3775b143a085a100107cd45b9eb569c367c9defa7039cc2a96a5d573714215423c6a66e7a94fad124372ccb7d301cdf55284f95bdd390a72bd64642a3fd68978e4fb7ce0799c54913a695f792e810101e26f14243caaef87e469685e673b174d88bc386ca20360a399778b8e48d52ed6ec4de47e61ccbc0d072890d5331cda6f1f0e4cea96eb7626f3c263ac81f344b0dcd2fde4d47297d52dd6ec4de784c75907fb5125f9966f2743930aa5badd89bcf098eb20ff006a30f8e72fde4f87fa754b75bb1379e131d6429f6a30d8ff004b798807ff002aa5dadd89bcf0986b215f346191ff004de6211f9a9a9b95cec47cf0763cce615a70c9bfdf798807fb35a46e74f647372907e4615a70deb3793d1cdf5729539db5f378e1325391b7057c5187cd94c779381ce615cad5e9b9be6f3c266af3afc14fad1241ca67bc990e6fabf10d16eba17478b957a2888e63c0ff005a25a394c378f07377625ce3a0b5d30f1982fd55789beb4331e577bc7a1caf2ccadd7396d9878cc5cf4cb41beb4332f33bde4ed3e47964044a2c5d8382d911cb8bc720814c2261a14fad1234bab30de4ddbf5dada28894cc9f02b60478bc7854a0c6139a938e634481b745aef66ccfa0a5b96184cd2911e331114da5473654ca188bb5b7c7215424c25e66c36a55a3e3f31ca31cb19709ae8e931b2a65b2e51e1914888a7f80f252452176ab216655a3b135d1f11100831e86ed56702ca4a524000007e1a8c9b290a4b1a14ae0591444d1cd1cd1cd1cd12ad1d89ae8f9a33e1ca11ca10dc8c4c2949d9981297b44bf157748210b4f1b96149db8505772b2f5ca745626da2a9072b2109cedc2628cf1b9a117482ff80e5e20da1c4fa17983a5f8a61916b94e8ac4db455a81997821307484379f4377addc6edecc9bb58773772bd5e2c4a745626da2bad26ce9b4319ab777b75542a4498ce0eb581f9b1290fe9589b07f4ab0f8a8784b672a2108aa4593d9aca1514e64f8ef54b051ccb5ca743194651946519465c26da1acdf05a87cc4b5fa8c9541522e96ca7ef3aabd9486c4a743626da1ad51acdc70f3de8b8d8bb57a0d84731b251c86b94e86c4db43598731a8dc43e058adfe434d84fcd94b6da635ca743626da1a941b06a30e1b9a5bb0c45ebed8066354a743626da1a84321acd4619f5fb0c45ebeda41f154a743626da1a950f8acd4619f5fb0c45ebed006635ca743626da1ac4321a8d4619f5fb0c45ebed241f15ca743626da1ad50f8a8d4619f5fb0c45ebec806636253a1b136d0d810c869351867d7ec3117afb20390d894e86c4db43604731a4d4619f5fb0c45ebed2436253a1b136d0d6a8d66a30cfafd8622f5f683e06b94e86c4db4358fc8d46a30cfafd8622f5f6d21ae53a1b136d0d4a8d8351867d7ec3117afb7e23cd529d0d89b6869f11e6c1a8c33ebf6188bd7dc486a94e86c4db434aa364d4619f5fb0c45ebee80e6144a743626da1a04720b26a30cfafd8622f5f7521a653a1b136d0d0a8da351867d7ec1e3523b47b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68ec4da3b2b78ecade3b2b78ecade1bb6220972047204720472047204720472047204386c45d2ecade3b2b78ecade3b2b78ec4da3b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68ec2da3b0b68190b58fe3ed63f8fb58fe3ed618b423247fe23fffc40023110001030403000203000000000000000001022030001131400310121321415051ffda0008010301013f01d1b1ab1d802f5e055857915e282280b776a29d502f2286a0169542da4813117d24e1d6af30286b01d97ab1a032d01875d3960710f56674303c872a7449e5ab9d1d884511762a7463b108e8e7b56274e3b108e8e7b56274e240d389c6182014a3f4c3a62151be98682f52b5107f0e05aa53947402bfad4f77e94d2ad2bd7a35e8d7a35c64ddbc87eebd1af46bd1abebf165bcb9db49b50e5af9057c828f2d28df6c34e918434e918434e918434e918434e918434e918434e918434febbfffc400251100010206020203010100000000000000010002031112203031104004411321325150ffda0008010201013f01e8cd4fb04c954a6a6aa555a0f54996407a87283d277f806e2e017cb81bd67c4fe730ccc5e3a06d88ff0042c63a47aeeb1ee90ba1bfd5e33bac88666f63e7f46e6e77646c596d033b1b9ddcbb584a6b8b7481989f2dceee5dac2786fe472dce77cbb584f0dd0e467390f03919cd91048e02a189bbaf11b318613691d888cf62f84c9fd9ea385d1192fb16c3873fb3701d02db62eb99710b5681d2a094218f6a86aa1abc9680cb7c6682c543550d4618f4a823a01a4a0c17795f8b7c5fc5b2458116cb2359fdc119b536451807d2f85cbe172100fb505b4b642f28b7130617ead66af3c386187ac2fd5acd5e7876b0c3d617ead66af3c3b5861eb0bf56b3579e1dac30f585fab59abcf0ed6187ac2fd5acd5e7876b0c3d617ead66af3c3b5861eb0bf56b3579e1dac33215455455455455455455455454e76ce4aa2aa2aa2aa2aa2aa2aa2a654edfffc4003a100001020302090a070100030100000000010203001130204012213132518191b1d1041322234150617182c1103352627273a142436092f1ffda0008010100063f02ff00b0cd4401a4c637813f6e38cd77608cc7760e31f3704fdc226da8286907bc3ad581e11d536a579e28e8a1b11fe364749b6cc758da93e58e3a2e89e838be384ea82444b93a65f72a26ea8abce3158c26d452748312e5239c4e919630995857b776152cc923b60a793f413f576c4ce336fab70cb41c91f2c739a7b2309c5151a216d28a5434406de921efe2bba8adc32488c78903226e38ac863949e97f9569ee899c9124fca4e4b9f859e61e3d68c87eaee7e61071ab3af214932232189ffc89c4a1dcaa715912214b5e555e92e0c991434880a499a4e31dc886076f48dde764f2659f1477238e76138af897119c933843a8c8a1dc4e1ed3d11799d95f2757e49ee269af51a926d338eb973f04c745b4ebc718a1c4f8d66dd1fe4c05271838fb85cf0e8d3c2e51ff00989244858439a711ae12739be8f701272082a39499d1012264c612f1b9bad2d3dbd95cb7d8e0fef703c7c2546423097f30ff00281233578eb36e0ff26713192fe07d4aa3cf2c7e344a7fd0c6231d136593a060ecbfb29f334247306334f9e46439d59d6fe954f6ff00f2fe91a1140039c719a72392317cb39280b2e234a2fee784b75b13cd4e3aa52b130634a0e4351af198fe5fdefcade1f6acd629589831849e937bad1b3c9ff317f74e951b694e812b815f27ff00cc48e2360d941d06fe4da687dd72e9625698e9634e91441d37d70e849b6ddcf1c4d9e89d1052a1222db27ec1bafaff00e06db7af75d5cd5bbe06cb07ec02faf795b6f5eebab9ab77c0d9675efbeabc48b6debdd757356eb7e4a22fa9f15db6f5eebab9ab75b58fbfd85f5a1e36dbbab9ab75b7c788beb03cedb47ee17570f8fc0597d3a4037d6c7db412ad227732a3d827f1165c1f67b8bef92450c1ed4995cc8ed562a00694917d7356ea182722f15cf0464450675eebebdf9514abb7b6e2a5ec899f89b3c9ff00317d78fde68c9598acb71c14e626c1b2c9d0b1befaf0fbcd2e6967a43278d7e6d07a672f85936594e958bee1762c4e94c622224ac4e0fed5c58d672082558c9a483d88e95f669cf46314c149911180ef457be9e0a31b9ba0a94664d3e7143a6e63d57ee7103aa57f2a2708ce8a8a4c8d4c258ea5397c7c2fe52b13498c244d4d69d14d3e668abcc5af1b333d167b55c212db62491dc384c1c0568ec8eb1040d3d9453e668abcc59c563a96d4af1ec8c2e5470cfd2324480901dc9d2653ab14152a684fe512643abf19c8462488c823208c8232084f99a2af311905993dcf23c6731ba0292a5ad3f9474584ebc7dcbd6ba94f84e3ab4adcfe449a4211fd8eb5c52ada7ccd15798b7d538a4c49d4a1cfe475895b7fd8ea9d42bc27dc1d6b801d1db12e4ed6b5c74dd54b42717c7ce827ccd15798a1e5f1e83aa968563897286b5a23aa7524e8edbdc94ac273e94c49279a4684f1b52a09f33455e6284ad48ab9d4685c04cf01cfa55772b7141291da60a3934d0de9ed3427413e668ab5509d008e51371ad3da202da50524f6dd14e386494c686c66a688a0debdf45cd5be81a334e36ce72612e3666955cf9841e83797c4d222837af7d17356fa0052e6167ab732781b938e7d222672d29d06f5efa2e6adf4274b1434efd49c7e7715f8902a4adb7af7d17356fb72a807d2a22e3ea15315b6f5efa2e6adf7357ec3ed71f50a93b6debdf45cd5bedcea2bf61f6b8fa8539506f5efa2e6adf4254d5fb0fb5c7d429ce837af7d17356fa13a6afd87dae3ea14a545bd7be8b9ab7d195257ec3ed71f50b9b7af7d17356fa33a4afd87dae3ea14e541bd7be8b9ab7d095357ec3ed71f50a93b6debdf45cd5bee6afd87dae3ea15256dbd7be8b9ab7db95457ec3ed71f50ab3b4debdf45cd5bed4eaabf61f6b8fa85595a6f5efa2e6adf6a5555fb0fb5c7d42b4ecb7af7d17356fb33acafd87dae3ea15a565bd7be8b9ab7d995657ec3ed71e6dc2a0273e8c67bdb4708cf7b68e119ef6d1c233deda38467bdb4708cf7b68e119ef6d1c233deda38467bdb4708cf7b68e119ef6d1c233deda38467bdb4708cf7b68e119eeed1c233ddda38467bbb4708cf7768e101b4154869a25b59548e88cf7768e119eeed1c233ddda38467bbb4708cf7b68e119ef6d1c233deda38467bdb4708cf7b68e119ef6d1c233deda38467bdb4708cf7b68e119ef6d1c233deda3847cc7b68e11f31eda3847cc7b68e11cdb45444e7d2ff00a4ff00ffc4002a1000010105070403010100000000000000011100202130314041516171a1f0108191b150c1d1e160ffda0008010100013f21ff00424e23a910062e4015c07708304607d3f6607b9689b517106f46d7b7a1f20362fdc7c3162334361140cc13f6d95cf560b6050dbe347e191c77a5bf5d6145fa32826ea1f0cb67e6a30da42423a89647a2c680ba10fd164042f17ea1f1800f18498aabf29f8c44524a92fa6a1d7783478cbabd18b0e3797000858f188872f70b3300007d19e5f177c0b2d9afed86aa870428ca7099761cfe20042001124b28422871cec6b143a306098f73f7e1d1e1253170c2c842842d0670d48a505c5820d077163dfe16ff00d8589b2994d975e76302d00f702a0bc7c22818f83759d328bdd52241fd87df9f83a37f0c0bace0a02c42142e1144001afd0da65f048e141f9386d319d565ca2399fc14701c7d03ee62ece2370eec22121763cb6e2815bb001000193610850d0c64a8876b12a1188bc7863288d0711f02a3b8d1dbfab28024a0892c74ac05c35eec2c30e8007130451f94a58ce2ea9252785df9dbe003410a5895a2292648520018113dbd0f24a295d42504070756c34bd911f7f0199bbd0fb92040052600064dca28fd24278ba6b7c90543a5a807ad0b0004528836fcbd47b3250238d07dc94a311cd809100845d24104eaaf555b3eadfbb9b7f6421838a8c000000100950eb0181c648d58bb918782deca73d990933dee12ccc2090420b2c566ab0ca40409d8c105931208fd36fedd363eab0bdfd4dbf48837241b8cce33283d85bd7b9c7883eae42a3b0e19c2615c0b182ae2dfaa5a5b65ef6fcf15bbc0294156103ba9e20108620b2c82353f96320905417364ee5aa77b718063cd0abd81a42c4a48c01a86861814ba9a3c013405b6e668d9f15d53e8d8aab000200106a0b291f3343f8c7e5540f43577328fb2daa6c8d9fe766b155ebc4c9d37cef0a021f56d52641b87f9d9ac557af1323e0fc36fb6a6f01babfcecd62abd78993a57753c7317eeda90b03d17f9d9ac557af13274f53a237a066da6b733b7f5f24d53e8d8aaf5e464e9474774b97dfe5b74a83f4fad341ecb156ebaa51e1f12fe625fdb6e805ee5f050a8ab047dd58c0a50c4c4484c498f4a1d1eb0cdb48060bdc8888fa4b017524862ff005d68eaef0a88fd5b749a36484c27dcbac06bd51ba0277be43115e8dd6d53e8f1201240828430b458e7389075010a8806258842293126465e647985b730bdb26385de438ce50f58f1723338b9b47734decb6f3223291a1a8cdc9884075518062171dda3b91477b6aea60bb84250c9c90a086866aa1ec25779d53e8ec8ccb14a242925d34462eae81444feb722dab805eec2f1cc259524502187820b93748a74af50a53dad4c681544bda4874a54de15dfdb71cf14f9e1309c4204852e9205595a74009a3123aa0287d220a97562158f1300408296e10c15082c6ab3eed72f98c5c3a7a03116023a7318bc3844584a952e00ac2ee64c0331d001f0040208214162442c6d7f8c6cf9e7ca4f318c9e63172a858a700710da2103bd18f0178e38b098c02000407c19888b1955b887d18f80912681e58f8b710fa180b00352dc4adc4adc4adc4ac6b093f49269097f46e25639406216a4f482b1048d58595f00b02d41105087c0628ab79d5800000020177c2542b145e2acbe0c6288de3b327366f310e68c800288a1a2e947f90c64f218bea00098a0a2e9464e705f51e68c9e0c6288da3b3262a1b9178afc006d3d8f830e3c5603f597004790dbac42ff00491c8632790c64442ff4ea980a1ca6ed4fbabe8feb27821be53c0dad45259c7be0cb2bcd5eec2492a625d4a974247218c9e431908b05f074c58e84ce7783564817f7b437d9e25822c16b92e68355f251c519055f1f6492af81f6904ac917854742f735c716a1f1c2c81a23292cad2a77f539c951649237dece886475d0c8e9bef448255923e29d11986649cf5644be506c66ad2e5ca540ee091bef649df7a2440ee17eef520e234d8f9a78b163b948d6e63188a4549948781b4a3fbef649df7a1fd68ca789fa475220248450b62f00fb375b09861fdc5fa98b85f67f7dec93bef43e984f7914870a5ae5f7f761e36b30c11531abdbef649df7a1e1563141ac8a439cc616171b598811df00fefbd9277de87d401ba064521ce630b0b8dacb3082f68080a07f7dec93bef43f030342c6315cfd21ce630b0b8dacb408ef8091bef649df7a242803740bf487398c2c2e36b28c20bda02028246fbd9277de891030342c6315cf521ce630b0b8daca2008a8681008a191bef649df7a2440024d03188552f521ce630b0b8dacb501ef1237dec93bef448400ef2fd21ce630b0b8dacb22022a1810400a17f7dec93bef43e48009340c4484d4bf487398c2c2e36b32a7787f7dec93bef43f43bcc8a439cc616171b598092045430200050bdbef649df7a1e24012a06249126a64521ce630b0b8dacdaa7a87b7dec93bef43d447532690e7318585c6d6682854559002f777dec93bef43a0215cc492493532690e7318585c6d67455df4d5ddf7b24efbd0ec54dd5d65521ce630b0a12c4a200ce78f1e3c78f1e3c78f1e3c780660ef142850a0ee0b2120ad9c5b38b6716ce2d9c5b38b6716ce2c3704949057542850a09cc6571e3c78f1e3c78f1e14e7162c58686d3590257b0cbfc4ff00ffda000c03010002000300000010f3cf3cf3cf3cf3cf3cf3cf3cf34d3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf66f9d634becfdd7fcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3df3df7df7df7db77bf4f3cf3cf3cf3cf3cf3cf3cf3cf3ce37f7df7df7df7df5cdffebcf3cf3cf3cf3cf3cf3cf3cf3ce7df7df7df7df7df7df7ff0074f3cf3cf3cf3cf3cf3cf3cf3cdbdf7df7de2dff00df7df3ff00fdf3cf3cf3cf3cf3cf3cf3cf3c53df7de6c7be63df7df77febf3cf3cf3cf3cf3cf3cf3cf2cf7df7dd3efbee3df7df58ffedfcf3cf3cf3cf3cf3cf3cf3af7df777befbef93f7df7cfff005fcf3cf3cf3cf3cf3cf3cf3cf7df5efbefbefae5bdf7dfff00f7cf3cf3cf3cf3cf3cf3cf23f7dbdefbefbefbeb89f29fff005bcf3cf3cf3cf3cf3cf3cf1cf7dabefbefbefbefae41e7ff00bfcf3cf3cf3cf3cf3cf3cf1ef7dabefbefbefbefbe0bdfff00b3cf3cf3cf3cf3cf3cf3cf1df7dbbefbefbefbefb80b55ff00afcf3cf3cf3cf3cf3cf3cf1cf7dbf6fbefbefbefb90bdfff00abcf3cf3cf3cf3cf3cf3cf1ff7df7efbefbefbef8053dd7fa7cf3cf3cf3cf3cf3cf3cf14f7df6bfbefbefbefc21fd53ffbcf3cf3cf3cf3cf3cf3cf1ff7df7d6befbefbca42f7d77ffbcf3cf3cf3cf3cf3cf3cf3af7df7db5afbee5137ff7d7ff00afcf3cf3cf3cf3cf3cf3cf2c534f7df6afbd39c5bde1ff00bb73cf3cf3cf3cf3cf3cf3cf3ce2e7af3cbfbefbe1df3db9bcf3cf3cf3cf3cf3cf3cf3cf647ebf3cf29fbefbe57cf3c5efa32f3cf3cf3cf3cf3cf26f7df7ff003cf2a4b7ee25bcf3cffdf7b274f3cf3cf3cf3cff00df7df6dd3cf2904104157cf3877df6bf97f3cf3cf3cf3cfbdf7df7dc3cf2904104157cf30f7df6bfadf3cf3cf3cf3cf3df7df79f3cf2904104157cf3cd7df6bfbdf3cf3cf3cf3cf3df7df77f3cf2904104157cf3cefdf6bfbdf3cf3cf3cf3cf3df7df7bf3cf2904104157cf3cdfdf6bfbdf3cf3cf3cf3cf3df7df7df3cf2904104157cf3cf7df6bfbdf3cf3cf3cf3cf3df7df7d2fcf2904104157cf07f7df6bfbdf3cf3cf3cf3cf3df7df7db5cf2904104157cb1df7df6bfbdf3cf3cf3cf3c30f3cf3cf3eefac30c30c73e78f3cf3df31cf3cf3cffc40020110002010403010101000000000000000001110010203031214041615051ffda0008010301013f10e8fca7cbb05d2006e7ca12790ff0613d80d22a103b861c8eabd005c0c7ea3a7b8a2c46ac74985e4344174855c0468361aa8be88082b7d4d451b4d01f402c2df63603169a908ace36059bbd8586a19db58285e9e45dbe7f790b6a104706cf19f435db0ed01b421155d7a46c30ed4d9d5adb0ed4d90f44d1984b30d3767d561b1803888a0d3439c6ac346f01d1ca1a1d672601b5dc1b7700515c0a9a1283cfeab9dc1a804c0144702ef2e879c02ecda80c68dcdadf11d209a33ed3e93e90e526d38e267d27d27d272df41c74197cd1c7909b058736203d1044c41e087366c360388f5c1f8007e001983286d1983286d1f800670c61b87e00189451451451457a8a28a28a28aeffc40023110001040105010101010100000000000001001120311021304041615171a181d1ffda0008010201013f10e0b13390042453bea7a1f488748926f209149dbe2b457b7d47884e5f75e1c2260dbc0b17e11b995e9447a08170f32d1b82758bba67a6fc99b1e01308b90bf2b60171bf48555c9c0f9d77eb0ff165483f44a9bfd724b0744bebb04d15400710edbf6cdbf9b34441c9347d66dbf6cdbf9b34c7f20cdb855bf9b34c7f30cdf7ef921c323a6cc0740c00cdb7ec60ebeec1394dde405ef986a42c4c96c6aa6cc06f90c62c7c2348974ebaa2353bfd9206612022494294eee07c2690989a4fd785d8184f25e09e00771302476bc178610f4156fd620af5400148c2afd8ddfbff0020110368aa44dc006b01807d85da223e903f4bb441f620321da7b51b4f173130aa3740669868bef86f3546ec8b853891546e9d381061546e80cd38107ec2a8dd01f734e24551ba74e0c1cd51bb23ec29c48aa374e9b70d202bdd7baf75eebdd7baf45e8895a20a8bd17a2f75eebdd7baf45ec891b8ff00ffc4002b10010001010507040301010000000000000111210031415161203040718191a110b1c1f050d1f1e160ffda0008010100013f10ff00a1236320730b6cd9b0de40f95a040e7f20d9e8754fc1646a4c8a779c1f2b17646214dcca7e42431b9252f212f8b61e1028ec4bed66de6e2f67b581665d2563046f3fe56cb86b82f9b1d0af12b64109e93eae304655590bd795952eee01752e1d6795b17944c9c85c74b3aaa1c9bad2043ea3cedc8ef16bbda1309cbc14e768ba31151b24a9f387e3076ecac07dcad864051dbc9e7959c884a255cd76de04313cca1d22d3acae0bebc5d26d88dc9a064170686c44912ddd072d8bacd0d79925c9a34b5670c584e6bb53a647e246e865715c00c572b4bb514da6a73d5c02490dd6ae2d665b0942912a26165ac787fa5fc1c71adff872f4aa10017ad9ca012ee78b3370c8ebc1352b6a37578d9984d4da8973993b95bc57f0c903488ae0f55ee9cf8426091becceaebc73360867d9841911b50ed878601a4279c987e1531846b641aac1d6d3e45d2c8340a1cb852730546c88a344d8992bb38979ccbcd42c3f97712123f84d10872507797a1c3c0952879ece2d4a2e17fc6fc1940aa01556c928a8349a78070e77492ccf7831b12bbe7848dce8dcd9c4a024caae56a2274fc1277b80a5ec4ba6fc1580574dd4645cd1e7b35b3b95e4178639bf0583a016f0d18b72798a8582e4c2ea557b1614ab3fd049b68428416890868f41e1dce64a539eccb1a323181d449d6c14411dc848f6fc0c18c9b4230ee8242a200255b1139d510b9f0e45795876cc4306c5cfc8da95f05edbaa02ea1b2f299a965c6f9428fc01bf85b6404b66de7980b2fbee608c06956c733099bf4756bdb5d9aba7b9c77bbad9114484dcca5c51b2efd28185547a47afe022a6153d66e65c0e00955c0b1005597c5c1ae6ee1a07923b8c0ef5e49b9d5229b2554c1b2029d4a58bd0405c8dcf1f163548cc0f70372340aa6b8fdf0ef96e4ce97cb261c929fcb29452288472dce9e3b33c86906e5267540f5e3eb0b96ec370478a2b998757b4d89b0200200dd48d590472395c75e7b988646cccd79ae904775df8f881a4ce6a7b46d9560bec51a54f197c0a77ddbad70122378d9f92d9f2cfafb9d771ca8a6cab51bf581bc71e42a6403dc7caed9cc015ee52e778e83bd038384f7326d0e65d75fc1f7db129c91d91bf82d6603bc71f5ae63bb7e9b6119225d23ccbaef89a940a8d87f638674746bb424349d9aaf15ce893e78fc64f26dda40094c06768078a663044efd9080844912c100313a3f7876caca4420108ea6c092d5edb2e5b09ef20f1c84560096cac5edddb408128a6832f838238c650fd073347c59932ac0a573c9d1e93ea65199b23089796b9561e493c6e0c7814ed91dcdecdc18128d0091326d178b55bb4ff001cacb5da305e821193b2abdfde938de5eae6a3e76fcce1c480c16af7d9d32ec3c69aa1dc17cedf99c389008e76cce16a1da1e37e8fe7e1b7e670e24063a7edb2ebb7178e34af751f41ff005b7e670e240239c6cca3ab0d183d9e363ff37c36d3d72bb970a1cc5e8055d93b2a9dc43c6a50623d63f0ed8288927440f8e094f3bd556cb7250783d0d573d90c5fba071a97fad17c6db1240646d0ad1df09e01605cacd59f4f16d004d94354a5c57d0d6d5d97305d93f671b09fd4af9dc08cc52319547ca74e022662d3d6908130d62fe8823afa8ad96c9046feec71a424643e63e7707110cf22faef275e028181ea0122e9cf5f81d3d4cad13649aa05de8fcc71ba20bc47c6e1cb2a44bc6d3a4a22606fef7f5df4bb66acbe8fc914ac5b8f9e4366f0b517ab7bea27a1efb2c4b13dcbf6e364cc579ee4a8f826bb0be0e8e9bea1171ea751a2834c7f81feec09e73665fa8df44e35de2214e4a4f0ee831496b9c399edcb790b11f1ea7ce601fe5f6ae5b2a39cd9e626e5278d732051c2091e07aee885910844b9b147032c1f4930dd08a58aacb7fa4a60b90f63dfbd9fa92f057675428d960993ba11e43a71a8fa8482bfa2af31bb78812508dae6555a72b274ed96e029abd96556565f4452e4e3f29d3beae4925555da9f0700d9540900950f9cbc89971ce5a4b0145bf91c3b61bc19fcd6581a13b26d5167a283cfa3b45964695c20b5876eb77c46c8800cb50be03ae39194960000040171c730700d44b1ea84909d0fdeee5be0198a44eb62ae41a5a46b1decb81d2d834f3b5db6018c19195919256f7604376a958e65eeb71e1f788a99735bd7f004c810892259476ab229a63d126858c8c31024e8a70c00176d39636a09d6c760e91984750703bd8ff664443cd4792873b1aaa0e00b802e3f0604008d11c6ce1477a1bcd84d8e74c9887395832ea76eafbd8b2d640147ded0fa3e6d0fa3e6d0fa3e6d0fa3e6d248600dca490c03643e8f9b4853949fddbe2962da2f7b1c6780836149d4eff5e3b36075b01879859cb398b0e5363a58db0a0040197e10761f807a455dad0a6ee01fad86090809b3969600914163521474387104013092cea4aaea5b1b98226e652c953b7a07d6c22974c03bff000fc0368a9234dd32f5696249b92c79accf8d2a792427acd9555595f42fac0dddfe3891042fac4ddddf7f41444612d771a494f2094748b0341cfe75631779fb6e5e93c5e1b12601d57755746d091412233b9da0d2c8914655655d954209253a11f1c48820a70496bd48f9d900f672b5c99132829a2a104c86564e8589c154a5d54d0a3a70e3d965203f6e98d9b4bdae8f3c3cabae16552aaad55db852e70e4d770434223ccf8b225e6d82dc598e805789f3b8855756e4576ae7bcbbd194250992d16e68d72691630e52da3a388988d4e116905f96466b7062d9caaea943dc5e2e35dc5629492974503b477dd24530b39cda19da19d8ce6c061ba495ca160a5f344ed3db6e6326be809834ed1c990c1e8d8fd42ef22608c8982706f558434c49d2e739d375325bb1ba3f1db89489220b7dd3d0f9efb66f7ab76820dcb44762d747040fc436dcc68eac164bcd21955bd774a156552624c4b51854a2473387489284aa012b91654a92a1330606df91eaa11420c2263609118c0801427470264a06b94778573a959e399f3df4e1d224ae756b1f07cf6dc791b0fdc9a5053def81bffbd378a4b268e5ad90a898cdbde1522440266332f2d5970d5cf5dc791c292bff00bd3788415ec317e3bf0e912420af6183f1db71e470a4affef4ddaf0951cb5b400305072e1d22440464a1e56bc25473d76fc8e1495ffde9bb420af618bf1df8948921057b0c1f8edb7e470a4aff00ef4dd2f0951cb5b400305072e2522440464a1e56bc25473d76bc8e1495ff00de9ba5f364d86e0e93ef8e252245b83a5fbe2d78c93b5e470a4aff00ef4dda50bcff0043e7a3c4a449085eff0081f3d4dbf2385257ff007a6eca1c2496b865934d3a34e1d224b86d975d3e2ca1ca4bb7e470a4affef4de27971ef6276f6d78748921870ee6076f7d371e470a4aff00ef4de1cb8491c9b53242632cce15224ae484c6791672e52573771e470a4aff00ef4deaa2a8f731ee7b1c2a44951543b98763dddcf91c292bff00bd37a62440c8983608800a860e27dc2383489204105071703eeb66655255c5dcf91c292bff00bd37c81b52bfa67ef1c1a449214a57f4cbf7baf2385258d6b2013178915cb7cc993264c993264c993264c84224a8946c5158272d8850a1458aa9254ab3006395bfba7eadfdd3f56fee9fab7f74fd5bfba7eadfdd3f56fee9fab7f74fd5962aa094224489865b050a140119233b450a96aad5dd193264c993264c990a0d2cb610a14296e39940037045187fc4ff00ffd9, 'IT', 'maryannragmac@gmail.com', '09993723824', 'Mary Ann', '$2y$10$dQOUhaeaSMz5uc3RSqvr5e36AbrtYfpNPxbi3ERybBoK8MacYmG6K', 'employee', NULL, 0, 'Admin', '2025-07-03 23:07:48', 'read', 0, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL, 'emp_68812503e79af8.12380588.jpg');
INSERT INTO `users` (`id`, `first_name`, `last_name`, `picture`, `department`, `email`, `contact_number`, `username`, `password`, `role`, `manager_id`, `is_deleted`, `created_by`, `created_at`, `permissions`, `failed_attempts`, `last_failed_login`, `status`, `deactivation_date`, `otp_secret`, `password_expiry`, `account_expiry`, `suspend_at`, `suspend_end`, `profile_image`) VALUES
(12, 'Jay Marie', 'Daculong', 0xffd8ffe000104a46494600010102002500250000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc20011080200020003012200021101031101ffc4001c0001000105010100000000000000000000000602030405070108ffc4001a010100030101010000000000000000000000010304020506ffda000c03010002100310000001ea80000000000000000006a4db399456ce7b16a3943a8e91679ea63a3ec39413dcf61f3e6ef99ed089cb2b9089000000000000000000000000000000000018bafe49df3228878bb909800000049634877ac9e2bd4a8b370b7739900000000000000000000000000000001a3cee2bdf36ec17f000000000000172531244f70d9f01ea35752d15f4000000000000000000000000000229310a8e1a2b090000000002f674eb3ddcce9e8bcf7be6816d6aa91d764dc1fb7d1de48e3a00000000000000000000000001c53a7719b780b791bde7ac598ee6bf376e9233d05cb96d8eb2babe4b77aaa5ccb3a7ee3a89eeb64a6c0abb46e48ef9e3edd697d8f3c3ae5d039fe744f7519ac000000000000000000000000039c40f77a4d158aba8d8f4ac2d8795bc33da000000000069b9c75fe4fe864b036e603b5ee21b32cd60448000000000000000000000031ce1368d5524f18ea19aed80f2f700000000000039c747856aa6283d3c20741e85ce7a367b03990000000000000000000000189976ce0035559fd46053df376864bc000000000001a5dd79dc72064e37b3e684c742e830c99e7b0399000000000000000000000000e17812f8869ae61308bca3cade1458000000000000043225d4f967a98857a68ec5beb5772d8090000000000000000000000008872bef1c22ee277248e48fccdc14d80000000000000399f4c84eaa22bbed0f45f471cf867b00000000000000000000000006244ea7987448b537e6c962b2aa7b0a6c000000000000010e98c2345516eafcf3a1e8a658c7c8eab0900000000000000000000000d6ecb5b5f7a5c1ce63d7189845a53670145800000000000002013f80eaa76dbfa6aaacdee7e0e76bc81df200000000000000000000003172913135cb7836e1ed71f2201cc80000000000000d0efb1fb8f0be6faf9bf084800000000000000000000000359a69669735fadbf66f67d150e400000000000005362fd9ea3cded8db69a034500000000000000000000000000014aa423d4ecf59836871d00000000000bb6b6d67199e54dd8c24000000000000000000000000000000d16f6cd566895538b5840000000015caf6eaddcdd8c2ce0000000000000000000000000000000003174f228d65d153cf735e0000003c955bbd049b4501ab38000000000000000000000000000000000c132233179b57de15db5e62d992b15c2e29f4f5e7854b74172d78924ba884edc7d51839d670000000000000000000000000000000008fcc6572fb56745573acf22eb1ccdac2dbe362d580f7cc9a80007a337dc9d795c9ba9f28dd972fa8724bb31db11f9067b4224000000000000000000000000018067e2c0a21671388763debb80eb974de65d038eb7a29ef1b076f8f9afd7bdf326b1e8ce64ebca1a73ebb99cfe017701df354b2238bcf5dbf33804c69b3a735bb2afa0000000000000000000001a246f755cfa376f32c8ad2b78098b976ddc90213187487999e0a2c031f036f8b9f46167d394068ce044e1d218f5f58750b37a94ebc73d552b89227b5ee3e7c92d7d75e47a4354824000000000000001a9d0f3bb38de684bb8098000bf579ecc00d86bfd4f5c5bb99ac298b737eea1387e51f419b36e79e9d4d15945ff3f516faa39b6bfdf34d63c47a0c3b59544758eaa98901bfd021dab73f3f748abb9c8afa00000000000040f67cbade02eac000002bf291edfa6b9023a36ce23bea2c8ce966b0dcbf4b40afd001bcd1ccecf3f7dabaf43abe6a282fafcc7c9b69b42002cdef2271d5529000e83d0be7cead5772d1574000000000c6c9e7d310fc634d4130000000aa9c83d13006d669ceba257dfbaadaabbb9fb6fa8c7f56116eea4d8f91b3e510b9973cb725b1670058a6fd889000a6c64d989a024064e30ef395ce3a3e6b02240000000a788754e4575616f000000002fd8f4c81300271079273d49455dc4b597ace3faf0e6d986c347bcd9f29ae83c8e397e30eb903cc7ae889000535138cf7c89000caeeff003f763aba900abb0000000213cee6b0ad15077c8000000005cbb8d7e550433f009e9363cc3cfa626317d781b794c265da7e7a1b806cf2010a2ab09f0400000b14d74474000e91cde71ccf4b19ec0000000398c4e451dd35075c8000000003df064acde9022576f597b37a9ae18fe940f77da0f34f8d8e367cf8b65149120000016adddb51d00025f1091f33d8067b00000000e3da6d86bf55213000000000002eda192a6a98f72b12ed1eadc187e900f31eedadbf383cd1e4d3648900000002ddabd663a0006eb4bb089ee6335800000028386da3552130000000000001edfc7a8bf5527792f3df33ecc525aa4f4fe2d8f550e40000000029b17ec4482405cb63e835bb996d0000006166ea2638e0d54800000000000000577b1ae991771f231fd22d5dc74796aab3b7e7020000000001e63e4e344824003ba67e97759ac08900001a0dfc5663978d54800000000000000017b27032abdb771ebc502cc4000000000031f231e27c09000ec123884bf358112000021933d1751c893d5d5c093d1024f44093d1024f44093d1024f44093d1024f44093d1024f44093d102f678207e4f44093d1024f44093d1024f44093d1024f44093d1024f440ac744a13cf1d090e7ae8439eba10c99c47e415761cc81ffc4002f100000050107040104020301000000000001020304050010111216203040061331502114222324333425324115ffda0008010100010502e62d20d12a5279a168dd449d663a2f5112939e686a41eb65fdbbc906cd29d7502c7a5dcacbec349374da98cda0e3d9b85d36c9c84daab579dc8c965598b75d37097af92904d8a6f1d2aed5de8c7c762b124d99e93508a07ac959023145654ebabc121cc43339c708d327c83c2fa97ae48d1bba70772bf11339933c3cb03af5336fbeb1cf0124cea9c40407400880c248fd625e9ba85e7d3b4e03562b38a66d136a490625725394486d0d573b65db2c57087a59573f56f743366a3a14231ba60e235054aac5382519a382d7654aed2940dd61a2b0726a244b835270c5a459374b44bb3ee934f4bbaf9f4936e3e9e3b446b11726214085df956dd873a192df4eefcfa4eaa5af56d60d45d2c42810bc09647bacf4c3abde8df4734a7764ec2809858b706c87047e416276d6d1d2e7bd97a354d8d4b211be357872e5c2ff0047498fa372385bdac11ec35e1cf93f268e94fe4f44f3fa96314fbaef892e9771968e930f46a1712764116f77c410bc1ca5d95ede9625ccbd1bf4fb4f6ba7c38d3c8fdd6c1a7db8bf47d4c8e07d5001fafc57a8f7db5852898c913b697a3ea6471b1a81fea71a4d3ed3da8347bd27e91e240b351f8a82fe9f1a7cbf9aba550fb7d22ea8a86924fb6f207fabc6ea0f3515faa87a3746c28d4e27f6c00fe1e34f8fe78d4bbaee9b9b123e89f7fa53d4fbad7a7c78f3837bd8747037a65fc5e89f7f1d91e4ecc9719f262bcb1400a5a67fc3e89d05e8d824b9ef19b23fb56201852f443f2072e03d7fde4224c6a7a4789de16078e21bc58d13c25f4abb710b0851bb88a14c16376fea04a03421794c184dc24cb8cfff0000003d5ba270db12e2fac1f9a54980dc04098cdeb952632885c3bc528984850217d7ac9630dd00bc524f007b131af3ee14d729ec5638113b0076446d44e0a27ebddba4daa467aa3a7ea277db7d62abc2afabeaf0ac557da9a7457aa357ed1d26e92f5b20f9366472e1472aa63854a513bf6d34eeb141c4a3670a36563df26f09eae4e448d01550ca9ec4871274a277eca69dd62a3852b1250c91e3244aec3d438709372bb9c1351844c36c79b132b1425fad34eeb640d8595a022516b3c2416ce51725f48e9da0d41e4ea87a50e650c4f3a218d8995aa12fd2992ed1326b99685a8873266653caa74d1eb7761e81dc8376b4f26d7568c2261b09a604df6685098ad4c9874cf1bedd0aff00ad8022516538e11a6724d9df35e4a366d4f261c2fa89e34421ae77a5702e1400b874cd9af77a0dfeba594cb96d4ca59b3ae4be7e8b307b28e1d6c17c688f3e079a1d3b4db83972a3833672a37335769b80d0fcf8de6912eb632ae1a547c8a0f438b2b2fdaa3184c6d80f1a006e14cd8c9422000f24a844446c0110167254020214a1b0263f23a4de6842ed453094d1133dce24dc9ddb78aaf1af3416c51f1b13180b524aac657545a8a82a5301aa54f818d83ac435c14afcf0671ffd325ba50d10cadc4a72882c99ca24369688f652a9a56f25a60d63f1ae0643ea52df72b15ba0e163385b70a1a634f85d58f9bf74ba2391c46b248f89d6810bb50eb6eb1dbaed572b96fbdd4ae6f3ee8694cd80e037859249948ada800023423701cd8cfa07e759b5f4bbab94dd30814ae5515dc6e947e34b03e36b6489af736b13626d4fcf81aee1bc6a6cb0b7705301cbb936af6a37783e35441ed58d8d5b62cdf654b9f51877e056eec66e7541ee477ca3a589fb6ea97360474461ae5e9f1fb8eb418764de7574a1c451dcea837e7e000dfa503f7119135cdb43536170b9fb68ef1bceae9537ecee7528deff00801f1a6254bd29537ce99357f06830dfb46d7d2e37486e4f8df29c128e88e5303a7e6c4e74aca09f41876cfafa787fcaee4c1b149f08a3680dc2636336c186edc378d50c7c127b92037bee180df69749ad1f8dd378d51e373fdc54712bc60f3a07cd8237ee9bc6a4c709f6ce6c24e280dd6878b07c5861de1f1ad33634f69e8dccb8c51b0b69ac30f1d87cb0da973618de3946834187910a6c517b53c3745f2006fa2f837811bb93d3e6be2b6ba906e8fe49068e3c31f3aba5c7fc76d7539bf5b92037508dfc3379d5d2a7fd6da948ff00af0cbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd597ab2f565eacbd43d395972b2e565cacb95972b2e544c77fe7eafffc400281100010303020603000300000000000000010002031112301040040520213141223251131442ffda0008010301013f01cb72b955555dba27003b727183bd8e22e524659a83b3768d6971a04c85ad4e89ae5fd61fabfac3f50e1da846d1e068e6dc285385a69a0d99d228ec187886f7aea367036aec538f8ea367c38f8d7138545351b387e831ceda3abb4728bea31ce3e286c80a9a2999f0eca2fa0c73fd140ca824a229b18fec88af651766d31cff005a26b6d144ff00b6c41a1ae806322a8f647beca27fa39657fa1b563ae15c2f75a36f1bed385efb8ee2127c75cc4f8dcc320f1d73483c6e09aa6a8a5f47a6597d04e40d36a5c89ae8dd22969d8eb2cb5ec347680abb625cabd0358a4ff254b27f91a9e9bb2976183877ce68c5c3704c83bf92b89e0993f7f054fc3be0347e107138e10b97ced923b476235e632b5915a7c947083809a626a8a5744ebdaa1944ac0f1ef4e2e63348494ec43add8869032c8dadd38b6593382389bd6ef38e065f235baf356525bbf718eb3e71f2b6dd357f35e703e0d7631d671f2992d96d3ef5e6d2dd2d9f9bd8de637878f498e0f68704f78634b8fa523cc8e2f3ef7dcaa6be2b0fa5cda6b22b07bc2309f197809bf8661f8571f37f34c7f0651d255a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55a55151510d7ffc400281100010302060202030101000000000000010002110312041021303140205133411314322361ffda0008010201013f01dd14cafc615815811a7e9111d96b25011e444a7363aec6ced1129cc8e3a804a02362ae21ace3954aa8a8337b63a74c7de4e706092aa621cfe13310f62fdc3e97ee1f48e2de9d59eee4e4c7961909ae0e12327091d36f1957abf91dff0036706ed0b73773d3c53ed647bdac2987e6fe7a78b74be3698eb4ca0675c9fcf486a1623e43b7857dcc8f591e9533a2aff21dbc23a1f09c607489812b0eff00f4d7ed57f90ede1be40b15520801033af46a7f250306562357cede17fb94f75ee94cfe47448911938cedb5d12809434e955a7f6372152a71a9eabdb698d9a6db8f5eab2e1b34d960ec5768e7ce83473d9af48c4f9d0a4627ae04a6b2d55155a53ab7c69528d5ca9a732e44475053f69ad032a9c655694ea33a54a353953e3270051a7eba112853f6808f07f19d5a53a854a946a736f1e044a34fd288dc6b2794046c17009cf2535e420e0762253991c6d31bf67648d5546c1ce9b64a035d97b7ef61a24ed3d113a2220c64c6da13369c20f9d31f7b4ee327193930cb5378daa83efcd9c6dbb419d1e36dfc79b78dbafa0cf0fcedbb8f31c6de21b2d9cf0ed86ced9e911221111a2024c202047446ee21b0e95876cba774f8b79ddaadb9aa936d6eebb9f16f2af6abdaaf6abdaaf6abdaaf6abdaaf6abdaaf6abdaaf0af0af6abdaaf6abdaaf6abdaaf6abdaaf0af0af0af09dce7ffc4003e1000010103060b0605030403000000000001020003112131344051a304101220223041505261e11323327181b142627291a17392c13363d1f082b2f1ffda0008010100063f02ae69bf47a18b68f68bf20da383a8f9a9a8b79d1b4b0750f253697688f30ddd3e428d91977bf7abd2e14ca5a183a03b16994b77cf56bf33a8d178549e154ac12fbb95f39b79978f94129628c1a2e9ddbf11d6842fbc73659e4c1e3956524ef0d2d2787c286cb7ca8d8360d7c44aecf892d26108f591a2ed4950e463bb6d7aaf0a594f1eab29676d4b290a29368601f77c8e73b45caa5da9338dd4a7af364c2d2ca7af4e91aa85bb514a84c43074fe097fff006dd3049ee512279f3a8e4bb115340881cd889086c879fd744fcf9ee7ec907bc7b27a54745304f116d19546753652647b6dac52a1023350f5df892c87a8f0a847733c5fc3327cb374644ed516d21da1b4b68a7b355a96d1c958e45a572f3ecdfd35fd9bc0afb348e5e7ed691cabd646d2c84f996ef1e93f486d17623699733b5763bc4cfcc672f0651f993b95e11e25680cdcb5c8e87e5825220054347c0b9466ba7bc2772b972360ca3990f80788b04a44122a2ae24690ce70adb9393f6dc8fcd8727ed8c0139608f8a751a94acb4709866bc470af722d7c4638cbe54c89bcea8f39cb9b848fa7f9dc6f4d89398846d9cd51d3cb4433708f21b8dffd07db1ba4f3aaaad46966e127e9fe771a936886352b85355819996ecfc2731e2b897b91fa2c59c4f95e42ac87c36e89cc73cf4b72079b1e27f389e1f9aacb46d8498c244e6464204c910dc81e6d76afc6257d7fc0abbc1b0cb89d589d33e9b95ebb3f1261895f5ff8abba55a2189f3f3b7406e5f9597619597f5d5dc7aff189dbb336df3dc879c989dbcff8967a3e6abbb1f2b26c4e91c493b8d3e789e276c2467e3caafe490dda19d7ed8bd771a7cf1e10ef64222ae5d8e5ecc009862f5dc67ef8dd3c1b4141f7abe10f95395406348dc853656c0dcb96364f5bca339dcd144d66226125541224c594f3edba2501a0c41a9818a41baf2854f28ce77742a3c86ef86d681d7c03406f088f16ba01b9ef251e7ad49e7bc89261b06bc1063b0f9ef0cb7a7c85ace56b91216209b1a235b12cf96895256629b5b2dd1f3166eed2956664b15bd313ecc9361c511ab89c4a36960b74607dda491e09d3bb3211a4facb18ade1ca51db8d06d18a227d4c4cf8966c18c2dd9c950dad90bd17d65bba729f2c2473628c1530f9d4c4a8c49cc727e5863889f3e267c6f8fcb0cc041810d9185a32871a676ca70f02f72f7cf00366d6c9c193d98e233b653c5152ad39c07092332227cd899f308e22066860a76a2950da18270a4f689e21216ee5e027876ee1ef17a5c2994b41c7749fcb45462750f53ce39b113e3899f35d27ccea220c0b04beef91ce7fbb41dae0be05486ba46565af852c420f648b133fdf5653c49ce2a2408365020c7380e14e69ce0147b5458aff002c065766f385559ef0c57b10276223d9bbe14eb5d1e70cd9655f086d3326c0da064da1a4917c2735e9e70d6819596ef814da0725e6d419eac5d60b2af6aec62a51249da75d10c950da238a24c0364e0ffb9a26538e2242d93847ee688946252ac1168eb82924822621839c2cc17b176f9d51583e0e7eb50f6a8bbe5262c959d0d8067e4a4f77b41c4f39c9514e0d849e4851f6a9764e8f7cbfc0a93c77eb8a067d858a5538ce87c467c4ed1eb52ec5e9ef91b7885416f57324329ebcf12aa43e6931e527c63f39bda2a613633f2c95243d77e249643d44ca1af460c9d9a4aa9a55618b4463053f14f988c99a18a2594a3b4c6a6bc19532b493e7ae2a54804acf1eaa7518d511ca4c645821988e52625f392a8edea67498b0524c41946b5edaad1aaad1eb8d6ab4e62d3618e2423d6aaea5951a075ae116a89ff7ef5541b64c4b5583348b46259f4aabf77b0281fbff00e6b5ca6c4c6ac85da1a169866bb3cd96bb0559f23614c75a9163b1fcd5948e12c84fae73b03e396aca16bb3fc6b5e7203daac2c548cae5267263f088559d738fb6b5f9e70ab443155b2d73073f3435b847ea2bdf79e0dfa89f7d6acda779a4d8758a55823bd52ae211d5bf3fdb57b6f5c1bf4d3edabc20fcb0deb839e50d5bde70f7deaeb9447e75639ac6f5572787d86adca6d5c77abf458a8ffbf6d5bbef723223f0c5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9377d5a9577d5a9577d5a9577d5a9577d5a9577d5a9577d5a9577d59ef7bda65c3e18677fffc4002a100001010506060301000000000000000001110020213141104051617181305091a1c1f0b1d1e1f1ffda0008010100013f21bd92005250355fe0a7b3499b4fc960bb102c82fb207c343c7771d959241c647418f371a404fb914dd8c1f55ca3175c82074e017006725f9b318095c51ef4dd8465cc8745635c831fa01e886cc492249526bc4580c598fb5184f2ab0c8f305e40a0189cce018b172848c00e38eaf0b8e31d59190ae3f26cc3508396a821fdd1c98f00952572060ac8a858f23d80eff6d299e0b63951da841528065b01760301753f83521086c8d0321fbcb9490b34fc8b8868d35031994081068e899490a08a32d9421b3c9d280a414afeae2481d8d1fac9ac689963844621f016252290834748521175183121544cb2e4c9a9513b6f577760da390fd60a57d583214543e86250e883ddbe01196219837b024baf69f8dcd2a1b3e4d3a6e9f0c2472a419349e19aeee00f08403d95ea4e3fb8f73e4aa593aa9fc576284afe430290c800a5c168826d18874e26893a57b3020010541e48a2a06d6301f07ab82b188980183f804005c55807a07b3ca815053b3c7248a104dd9684b522002ac1744b506e400822060597baae97cc4d881fbc8cc029629c997a8da93295d0c989ec762ebb91b3557672034bba6e888950f6febbeff13c8e2f6e2b5650a0ace8226eaa501488f3d9d83a6e46ceeed60c13a9f4dd4470290421898501a51cc4d476007ef2487a81268b0ed67ac6376441c3a9a389533125b9fa4e48970803b21f0966a24f6bb62795aa8c613b04ea9503361cb4c761c912f1007743e52c0ebeee22422277b1028a5f03ba72541300ca3434602441986ef7f17723897a0fed88089817b9f1c90940a58e90c120c8d022a7763879be05dce05911a0fb4a7c92109d82a0891f20f2da000f6bbe87577fc64690bda2c502689c8ca0584e42c4d422ddc3f37740182f965a047868b0a3c8b91844b49c40b6cbfb77ace90270085608680402c14d45c8f378b5e82407c1bbc028ad310f1dadd165e460080c8b189556090e179c2f99d392c118f62d35ba892d41df18e4c748d7b5612b49add42105c8b00494014b154034e5024a51cc30cc722118b310b9f7459040906920341cad502940dcfde01cb40010645887a286e337cee5e1e9858c60211c7139e58639842a43bb104120c08e298510961e39ccf32c34245815970c949b618003cc8389532a682c0489304ce1c1464c4acec1c2448a543981b6819964c64600a40ad9cea2d0418621648c5918d91c018919da963d031b1882902b0b6a19967cb94383733f8cb0564281806cb30d99c6a31e1e71a0c2ccc10b241598a06059430c8f31a65cb0a50288519cfd313cc592b72553dacf625e0fc458599e29ed693c96a018750108d19c7d729c0af2a2741565c313a9b062942949332e6843a216fbd2bfed496ea43aa0e1cb14a08310c2c47a022ac8f154098d44c72554d05396cca5ba5fa8eec5e669954bc7ba247cb9ef0ad2b66def08e7be247c3a112695530a843230698f83d99729152501db908b2067dc61bb288b3c44f7a3149858924a936d4eaf830eafe3bee0ac6062c2260dee08eebf3e9d5d05d368c9c08820a10c8a003120fac592559e8576beaaa9f37a990689a753b98633e1187041bcde0aa644940c5053220a87b0f40379ba2a0c9e812f5e3b4cd3e464a9c8c8de67f71897d34f195a7a9af15f4f961e5d4d1e14cfc65d2032641974a1cd9164d1e34cfd77dbe4878784a520c411378d051d4586468c8b4c1f4588bb0c8f12670ca312c6c6ca48a4f0653a404c110c092841bd87610224969bbe7e18c8a49326d12290488693b63e5848a09222c09391ba18890a6636a8712166db478d89948420b04c5489632603743923997c270d4d9cd12604096e6c59edf88c1233c18c114d2847dbf1729a5366010e8d9b123bfe2da0a118c0bc968f9a255fb678b94b88263adaf1920ae1c76207dd8312a54b134208e0160d0908874024a0896004b11a090544d8a6f127e3cb959f053f3e62817535b854076b931ac5229cb2e2a872752b4036e0bc1e8761b7ce36a5e801dac78543e605170fa6a93e4c0d471d7043ada0f71e302047481262600120c45b00220a0e0a851322c11a400a58d3419d0a1f042fab3fe9874f8e315044a38069f83d180e328f17d505ed6e545e5e5cce5619fa1eef12815f057d2a37ab264ac304c47161c2898ef3ecbc7353d1cfa7cf8b73902e2dfd83f96471ebf1e5e58a700c0bf13296d89764e2968bd245c149dc12256f666008f8be09028d9d4067c198fd132762714434e4ea3f97148e081836fc1ab2d60bcbc3bb58eb06dbc35a34dc2502b12a56e11c511e93fbc5182a03d6e225302a1c5a66a0d0b687049d0508226197fca5d51970a70f84b520ea5e38a91c0f65c902864e254e27c36524bc2212045ca438743e80f00f7f172abb400f173a06d20201110c73f33744a07106773b33bba13cf154fe8aba24ced3823a704b490c4a9b9cb23003e27173453dee80a1560545868e8d6c1832ce2cd7d15980f116c91aec5995a4b68d2d292971a770063e41eae1e5113baee840cac3a5a74b280e3991e01a8c7e270fd20585e2816242b692a5590809de08629da2478e1845aa23a2f29336256123126772332f8871333751f3c349e0bb1bc8285972c916254dca63ea0701c312fe503f6f44250c4253739afad80fac70c91ee82a6630e5c888888888888888888888888888888888888888888888a157c666666220ec022e6717bfffda000c03010002000300000010f3cf3cf3cf3cf3cf3cea9b9fb3cf7cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3dbbff00ff00ff00ff00fad3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3c97dff00ff00ff00ff00ff00ff00791f3cf3cf3cf3cf3cf3cf3cf3cf3cf397ff00ff00ff00ff00ff00ff0094fef5fcf3cf3cf3cf3cf3cf3cf3cf3cf27ffc33f7edb1efff00fbfe34f3cf3cf3cf3cf3cf3cf3cf3cf1ee45ff00ff00ff00ff00ff00ff006fff00d7f3cf3cf3cf3cf3cf3cf3cf3ca3dbff00ff00ff00ff00ff00ff00ff00b3ff00f6f3cf3cf3cf3cf3cf3cf3cf3cabf7bfff00ff00ff00ff00ff00ff00a3effef3cf3cf3cf3cf3cf3cf3cf3cf3cf3fff00ff00ff00ff00ff00ff00ff004e57f3cf3cf3cf3cf3cf3cf3cf3cf11d7fff00ff00ff00ff00ff00ff00ff00bffcf3cf3cf3cf3cf3cf3cf3cf3ca187ff00ff00ff00ff00ff00ff00ff00ff00affdf3cf3cf3cf3cf3cf3cf3cf3cbbedbfff00ff00ff00ff00ff00ff00fec73df3cf3cf3cf3cf3cf3cf3cf3ca3d5ff00ff00ff00ff00ff00ff00ff00ff002f7ff3cf3cf3cf3cf3cf3cf3cf3cf3fd3fff00ff00ff00ff00ff00ff00fdff00bcf3cf3cf3cf3cf3cf3cf3cf3cf3c7f6ff00ff00ff00ff00ff00ff00b7ff003cf3cf3cf3cf3cf3cf3cf3cf3cf3cf1ed7ff00ff00ff00ff00f877cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cafff00ff00ff00ff006ef3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3e6f4cf1c62737fbcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf67aa0dbefba41c3f5f3cf3cf3cf3cf3cf3cf3cf3cf3cebf3bfa408f6e9a03dfdefbef3cf3cf3cf3cf3cf3cf3cfe4041f3ffc0020000037ff00afde63ff003cf3cf3cf3cf3cf2f8010415fbf0039994601cdf7b3fff00f63cf3cf3cf3cf3ce01041041854ff00f28209b2ff00f01046dfff00d8f3cf3cf3cf3a0810410414ff00fe20c30a92bfbcb041dfff00ed7fcf3cf3cf310410410411f7ff00a0a80a27bfff00b041037fff002fcf3cf3cf29041041041074ff00c2c208a73fe0104107efff00f7cf3cf3cf200410410410515bf402081ffb841041056fff00fbcf3cf3cf01041041041041477f0209eee904104107efff00bbcf3cf3ce02041041041041053d8019f4c104104105ff00ff00b74f3cf3ce41041041041041041ca00b0041041041077fff00ff005f3cf3ca8104104104104104107d301041041041047fff00ff00ff003cf3ca0d34d34d34d34d34d35db4d34d34d34d35ccf3cdcf3cffc400281101000102050304030101000000000000011100311021304161204051718191b1a1c1e1d1f0ffda0008010301013f10d498a46d52a9d4e8f2a11b7730d2adfa862d40f6f1690a5aa5c9ed1609a59cf41797229086d8cdd9adb1000664b59b447a53b142802eae361350a8b6c143d9a970b8ddd1881df1527679b3634a69f8c6dece05e5a42cb7a4461c2dec921a11a6654df0323b219cea29e7e284bd944503d0a73a628543b832a908f6362802b7a28ada7ef4e481bb44236abdd8c4506492a09e74c50bb5204b4a4bd90c5521a7236a17b4a5a81d1673bd4f6d70b357eb5025aceb6ee142ac759a05bb858a12adfad4836a19ed940969f020f1f4c9867a0892766b1425a916785d8703c781e1760c3951e5d8285ebc34a6f8385f8b89ec53abee637e05f014b51e54336d48b22956fd4610dbd5d8a3fe4bfaf1f747fc9ff7cfdd416f4767d30711c462a5c9d28723adc1494708b80df9ff0079c5580e403f7edf74a0c0c463a369d0813d6e2b28a26b99ff0045035060c9e8320f014b28c4c47a149d6f6eb7170e1c1a1fdc3d679f9cff0074f3c4eb5b6b8e0315cd89f1be307e0faff8a73c0e931bfaef69c7f817f5fbc4fc894f93f9a05b1bbaeed337dae5ea67f538c71b1fcbfc8d0312fd8a55f010d590524f7ab0989f8aba4a5a0eb345b6a254e5e7f86dfba846cdfe0fec7e683505ba6f6ace9f03ef6fcd4e8f01edfd9d13a2ce92a415c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c15c14513a9d4e8419e3ffc40027110100020006030002010500000000000001001110213031416120405171a1d18191b1e1f0ffda0008010201013f10d405c888df28724eb8cfea88a9f6533bb40147900a62acb6f5eddbb6906e23e6d9ea22a200a3409acdf1fccbf193c98d8b36f4f7b0397ca3d4a89910d9dc39c478bf78ad80c4c27227b4e1607a628183e46cdbf9d1b51c6788a47a2619337c9fce965bf4ff0078effa26f8547c1a486788001b382b7e93a18eff00eb8d3ce3be056afa56527ece9fe444b97d2baf88f01ad34dff005bfc45e259ca00f4b310e2214ec83fad3a896c0c747cfa52e3ea2534c4a5f1a6801cc45441403d265922eda7632632f52a23be8a9ce251eb6cdb912b2f30568994f3ec0106ef9b2d6e7b00ad12b86ff224a952a54097cb7f9111a7d6454421dc3b4ef5e3dea1dd843b88a9f4c172233f101cb01bb0ef78f7bc0601738c42264eb89511f781d8606d80b78f7f9dff0013470700c8e11591d47cd0028f0304b2b026d9f819f8184d9805158a62814cdd692ff22e0615a8d770e2d6fc978c13cebc9a19340af20c46770cda3b2c00420cef14f2de64de794f98713782c1c2a186b12f9e51e634740704b2a3b1c55d6051582e80b7e668e88de1fde639d983a22df9e51a238540e31b87ce0b7a3987d1186cb98895c4401cc321c45f405a6a0cc91cccd3c45d07c052f88b3ab7672672ace5cf45f014fc58059dd3ba774ee9dd3ba774ee9dd3ba774ee9df3be774ee9dd3ba774ee9dd3ba77cef9df3be31498fffc4002a10010001010507050101010000000000000111210031415161102040718191a13050b1c1f0d1e1f1ffda0008010100013f10e2d9880955802caa0cdf18e64db3e8c60987b4f8b394afc30364cd1c59708ac7ed459b11628877af1646e08213b5e1eee20c948939fd82d703d803eb173943cec9648ccb4f2b8743d0c5149b1e44d7a85a9d040ceba7c50e6d900508d44c7dca9d339555917ae85a751cc2d0e678d5ad9cb2a54cab9fa892cd8661669bb9a9cafb0413a0a2b10bc4c9f709b849406a1e4c70b235ae507648f2e33eba949122994c860f4b153513145ce88b7fd317c0fb6dd3e22b7fc43cdc629f504921905c05dc15f21612e495b4044a376686fe879967749cf7ab11a927b54928a030ab9d5f00b85b03ed1c90601c2d5c1820b18901074465966c57991ecea02a80555b396506345f645340cde045be299412d9d71a1c28c137456916851511c1b00a81970c067826719c7b3b140322a95feb27539702ab5ef361d31e8b302494fd13234f9b17796823f81c2cab5c7428dd8d19c2698cb4492d1be4cc58ad464753d95405580c6ceaf0d6052139b3ba509ba0546866d0eb1648c72ac74148e7367c137680e7713b3ad9ce584ba843c4d9f690c44ee0d9b87324beaca42dd3f85968e56ff564cea0f905a11031aaf07e6d159b49e6cfc597e60d99983a46e5f9440a87d30d2996f214c0ccdcd02f0c69eca480d0935aa29a8174dd2c118528a3c19bd39430e8f00e002b3830a2fa167926ebfa81931743d5258cb0a44b93d91e903062b5350dc170952f60d5c3ab858a9aaee038129baa58c173cbb1bc91f12e329af9d5d7d91ebee5200fc8bd76a1332fc4b005a2a28062dfd0b8e5c1084090711b348264dc4149dd6612b8d16f93d8c84480256d7ec8f9a3f7b6b637d94597f43e4e12501007d44f91dd592d204ec7ebd8d00bfb1b7705e8736be7b5dd384521475aa93e5db765a5ec625017a26d062c53ce81d878578d939453c8bd375e49461f27ebd8ff00ed6427dd9114484a26c940a90ea07c70a19c922e4689692a95471bcba88ee4a64206b05e5f64231009d69f21b28a69793f5c35c704864aaea49d0dc7011af5327b2147658e757f9c7641880ec3fde1820c6b9c0d7c88eb60a408944764409734980b78b73803e3d92bd4b1caabf386c8171787418da9fcab7b3274d8edc9740abe075f654700c902157461e9612d1111c1e22311055cee6cb57f60c8f0cbdbec8088004ab8580906e7eaeb6a1e741d4f993a5a4c8377fe7c3838b07dff00c582582fb24908a1d42e8b1c8f6449684075bfc0ecbc199347f8775a6ff707f8e1e5cd7de8b2bdcb462e1d58362349127329f5ec6c6194f8ff007655d045d27788eb6be743c5fae1ff00652afbb532a44af240eecbdb648592f07b1cb918f71fe6d89d46f0994ed4f4e1e64203301174ad8d71c6c0080d955cc7c1f5ec7469308e8d7c4ed8f156ba47e0cce1e2bc8f60f27ab0ff005b65c218a356bf7ec621c822696bf050e660f6d91140ca7970cb02b66f58896762404b7a2bfd958e604031cdd36c038ddc2cc18b4daef00283d0ef7f6f65411104688d91bb551579732c88c346c54a14c693c283d0cc146c494940095b0228155f97f9ed1ab8e15b0485d0616be818783602e5ab231b04228911148b2eabb907b5c4aaf6383c1c9851a69febf9eda2588423896724aeb9c702a31c479e960820a1edcd9402b94ff2cb49508fae444f8356d86c557373f708820147264d8db5108e0faa164a80b616ff008234f725bd7a226c02549e999956645884693ee4c96a050bd0335763b2ad44a9e88d15be2c8a54bb103d794a544c91f7088acc9d261f7716a9cdeaedeee6fd52d5839c31db74b4cadfe2586c639db45dece4bbd92c67916ff52d7cb6d28e74c356d5819ddfbd9c9faa5a66b10526587ddcfb749e0eccea396aed64ef4814c00605aa2455f923b2b4f3fe17d9a30fa255a5a90f59f95d954a7caab64af4895c40625a4e9589d4cdabbfb66b9ba64bbe9bce859ebc4ad5fe1a61b6aecd6f9876114a311f97d911868ef84b05f6a52d1f8bf655d8adf24ed9ebc16a7f4d31b62d36620bfedbc6bed323bff812bd0368d34488ebaa1cd5e45928617946f55bddca8d31f81cb6984a319f97d9114484c374150095b100a709f97edac913f81cf70a1617085c89736358c20421ab0558894c16cc076a98bfbd8b86f0f65771a48bd19ae17ddada36ee4018cc3f0c6d7b64d5bab615391bb59a7cabb809460de588a4444bc768280156e0b09065dc6e2b4fd2aee9cc2259d894bbca256ce02a8882cd3230ab36c6c0b43d997582624935f61244f297997750b44ead2689d11d0499d97cecb919ab7ed17f76416eb3911f86e88440d814022511b0400ab402c20117ba806dfa7200f96ed6330ed615e2e417225cd83a124c4b4c5d0ae65a2a70c98b4098b9353af1b7c922718e5985e4ce966ee312a4773b41a592952ad55c77454ebbb3f3421a10781de062891a0d5b039448d0689bd0db521a97e09bbcc86e8a3251b354342a49d85284c8656c1ac272e14cf180a2e5c4c352420390b9357589b3f7b44a2195f781a7a0606bbb2fb0253a57dd379412cab5727eadaa4e268fa78bab6a9389abe9e0ea58bc309651a993f31bb1db24c3994b7918a83676046f3ea8c2a064bea6e8a68d82aa516033706b1a484f0c71748215d9d4b8d5b91811421bd56f7d111cada2373b19c871324b785ce80fdec25d7270066b66674170be2fcbdb1b2991944ab9aed57a32a84731b5f6d05f13e4ff006c2f465522663b2f91ef20bf56756594e6bb142f42da877b4999b0c2d6b601024b2d457780e4cc02b912a367add1d193c0d4b9d1bf8372a12c54cd7c2f4cfd3880008b29fc58804aae6d80c6d922c9e8a54b1586700bdb562dd50c22e7cdd37e77406b03e8afe62d3875c55e5a98639ea55da0bab0506f3752486eb4f93fc6fcd4882551c1bc2e99470282c939ab76cb0550caae04aab2d5f56a0bddc8ec91870921b08c8ab7ada12bf24619d995b246e92151802f5b1ac5f5ae5d2eef624882e4b43f4d271823e5b8908de5fbc8223759e0c30df7774dd4a342588a0e746b58f5dfe8630bd5c0d55039da5b2f15c301a040687ab536e6ecfac34e779e43bed2d2b0ec73cac90c37ee4fd4305eef4f9e5b61b64a7cbe5776938376f51f1c37e34b194e0ad1244c96cc5d2157dd26a2274f5ee63c8b1656e42bd197aa128584c6edc860e8cd99c931331db56c629411bfafd6e4ba0039933cebb10c8726416bf0a1cd677654c70b2430ef574b9dfb8a564c01e603a4f3f58eca6bb8095ed69c0a01660bd8083a7ad795e51de9099f8c0f11b61c64dc82be6645d163c46c988c11a971f13bc4eb0b2aaadeef48e6577e6a2324a406ab4491d1b196146e4247b3eac81c90f19d1dbebe15c31b0c925dbb02d781f8da554904e534f1b939b703a236247ae13f1bc50171bed6c243277eb4ab0613a3bfd5956fc7320f970189e9bb3031d2f47cc3d36552855cd14f31bb3c34403511f89d90033d3f47c8bd776845ef4446fce28ebb22f8faaaa68f3585f8f0030c97daa3897ee241489512c0224930c2e2779b474d7a46e950608b74a9f362618599747925954aaab55770995c59997a268e5be7e6ac334c3e7eaa99e60b7c2702e29d6c00973b9236e17e311ef6944dc2e6c1f0eeb3a8491d6c4ef028ca09e53b6ed10b9e91a9a6faf30eaa4f88bd554b00ee7df059f0f1b925205e73fd077b46c6407a12f95def038993fddcfb6f4ee2df43ae5bbbf5eacb583c1f5398c5db59c5621825af892b45677665cad7eda217bd4343aefb0b7f957ab18ac8c0e650e0c6192fb7285fb6659376219b68c8d9996f7d4f977c9b1215c0adeab32cadbcd3c2310b1926c89c9a6ecc381436202ac05924c303d513be23e81aea23ea15f207209fab2cb2f0a9a8bec224976c8a76c938e1b65c5c79f5aae57a06bc033403f7e9b157f68e1c9d88bb4d959ea36cc830abb2ff00acfaf5f2bd0746f4fa7208c4bee1f6e227cec1b41e4b1524b2c12dd69858da1e23c710ae4abd26fa64330bcd4ff03c45d6a6372d48c4a5a918b63d45d65565bf81a79dbed7ce86bf587a6a0623ddfae25012f2c45ad135b0bce140d6cccb7bc153cedf462e13b9f7e9e5c377a7152690966695783a37c6c244edfa66a0a97f8c239aff006edddddddddddddddddddddddddddddddddddddddddddddc2ddf6eeeeeda8137febc9e4bb7bfffd9, 'IT', 'jmdaculong@gmail.com', '09518335114', 'JM', '$2y$10$eD.TuQ80x.KYjPFJpU3muenEdwwSO1/6UV4aa9esW6RdLMMXQzMl6', 'employee', NULL, 0, 'Admin', '2025-07-03 23:08:19', 'read', 3, '2025-07-11 16:06:09', 'active', NULL, NULL, NULL, NULL, NULL, NULL, 'emp_6881257d204a02.51155746.jpg');
INSERT INTO `users` (`id`, `first_name`, `last_name`, `picture`, `department`, `email`, `contact_number`, `username`, `password`, `role`, `manager_id`, `is_deleted`, `created_by`, `created_at`, `permissions`, `failed_attempts`, `last_failed_login`, `status`, `deactivation_date`, `otp_secret`, `password_expiry`, `account_expiry`, `suspend_at`, `suspend_end`, `profile_image`) VALUES
(13, 'Jake', 'Cornista', 0xffd8ffe000104a46494600010102002500250000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc20011080200020003012200021101031101ffc4001b00010002030101000000000000000000000004050203060107ffc4001a010100030101010000000000000000000000010203040506ffda000c03010002100310000001faa00000000000000000030ab89b7729534d7bea6e1b0cf6bfa5c33cb65d546676771f35cb5c3e94e22cf4cba45658df2c84c0000000000000000000000000000000002833e131e8dba4e7ec1e9eeff720000001bb491d9dcfccfb5e8e4b71b7380000000000000000000000000000034eee4ab7e6f41c7e880dfaa50000000000dda48fa46ce6ba5ecf3c2d400000000000000000000000000003cf98773f3ee7eb0c7a40dfb71c80000000000247d13e67dcedcd663a3900000000000000000000000000015b65f35cf5c619cbde07bbf1dc00000000000025c44c77b3f80eff00a78434c800000000000000000000000007ca7eadf29c3ab1187509461b7a2975af24e8e9e662099000009b7aa72aeda2abc9a4c66809d9f48f9bfd237e40df9800000000000000000000000007ca7eadf29c3ab1187565db731d756815a811e2da49bd799d7d52d1caece9851d84c2015023f17de722d6bc46db3e91f37fa46fc81bf300000000000000000000000000f94fd5be538756230eab3eb393eb29408a819c88f22f985aa000000e4face4da5688df67d23e6ff48df9037e600000000000000000000000001f29fab715cfd5513aefde3ebaebac72b6408033911e45f30b54000001457b02ba51c5e83767bf29f48e53abece40df9800000000000000000000000008157bf479be8a46893590b500033911e45f30b54000001027c0a69a7769dd96db27c0ddbe1663bb8c0000000000000000000000000a1d5361797e9e5222c947a2d4000ce447917cc2d5000000409f029a69dda7765b6cd9ae56b8cf1e87100000000000000000000000001aa8fa1d586d43b37c6e2ed90d5b6d98006722349be616a800000204f834d346ed7369ae168cfb78436cc0000000000000000000000000000c2a6e6a39b7c4737401eca8926f4c85a800000099126ed906f98000000000000000000000000000000085371a5aa1ef9c1d8096dd5ecc4a79ee99000003d376ff3debe70b400000000000000000000000000000000046afb989cfbc11cbd00672226cb5378bd00012b1ddbe41b660000000000000000000000000000000000011abad6878bae534e78eb9bcf6633dd193596d0bd76cbabb6d33cc756000000000000000000000000000000000000006aa1bda2e2ec0e5e9658e529034c405b54db746198eae7000000000000000000000000000000000008f4274de739d0270a8bac70da8926370f6b2c72899034c46e98c2c7ccbaf9b3f75d06d9f46e72f11bc000000000000000000000000000021137ce3b9c99ee6939d9733ef84cdcf63c2f754043caeb252d41944d1c3e9dd2a77df2b897ebaf802f0e3bb1e1655f962bae6eb8c8911f58f7e57d1c476285362000000000000000000000081c81dd50f09e4dae2a3c4c81277e19c80dff0042f9bf7944d639410267195e98fe197b0f7c1d84fe27b3d7c7ccc6dcdefcf7b6e0e5e0b9a37eb84307b6f4e3bcbff926e88fac389eaa2b300000000000000000e4f4f1333965ae54c82407be6c260900ecf8ceb2ab2df1949cb91eb2057ab9d19fac06debaba7e9e4c9d18adcb1b8ceb393bc058040f366b800033c076fd3fc87b18af5a2200000000000014579f27200b4ecdd866b00037e8cc9ac72900e979abdaafc672071f17dd197d1ee955f2d1da8d7e740a8e6afa87480b06268d19e1000001ef83e8d71f31fa756a080000000000287e6bd6f25321291979eac359b1af600652e16f24892daa67c3ad1948d29e1bc31fa56fd1211dc35ecdbe680e66a67c0d6025844dba2000d66c6bd80003e8df39eae23b311500000000003e6945754b69024fbe7ab22ca8a84a8b2804e7371c8092447f61dd8ca50a6d635e4863f44931a5cd3ac930676bf3e0cf8b8fef9ac0490a6e30820459515095165009017b45707d1856800000000007cc696ea96d2049f7cf5645951509516500999b23c8024076bbe0ceca54b75cfd7a79f197bc990e74d2fece9ee34f09a37c1b61c88d6006bd91e11c08b2a2a12a2ca01202e29ee0fa30ad00000000000f98d2dd52da4093ef9eac8b2a2a12a2ca013b26409e0480e9ed68ef339731d3f239f6d68cfdaf67429b39da5ef3bd169e32aad68efcbcf8d2004399021e0116545425459402405c53dc1f4615a00000000001f31a5baa5b48127df3d59165454254594025321c824090171d2729d5e72e2bb5e133f4750cfd6d92e2ca9ca4f51c975b7f2dcdf49ca69c35c348035c3911e0022ca8a84a8b280480b8a7b83e8c2b400000000003e634b754b69024fbe7ab22ca8a84a8b2804b66bf49e2404aecb86ee6938f05dbf0f8faa14f4b7c8d1be71761c7f577f3f771bd970daf9b80b8087afdf20022ca8a84a8b280480b8a7b83e8c2b400000000003e634b754b69024fbe7ab22ca8a84a8b2804813364790049dbf11d851871dd572b87b415ee95b75ec9c5d3733d0db8a5f11d871fb7941735ec8f08e00116545425459402405c53dc1f4615a00000000001f31a5baa5b48127df3d591654542545940240d93204f024ea796e8aac39cbda2e7f782bd5372f3d9c179476f6e7dfcb745ceefe30588732043c0008b2a2a12a2ca01202e29ee0fa30ad00000000000f98d2dd52da4093ef9eac8b2a2a12a2ca012026439048125d52d9c3ca9b0afe5fa27be671acc138acab664e59d2d9d674f8612d70e447800022ca8a84a8b280480b8a7b83e8c2b400000000003e6747f4cf9d4ce81293ee8deb22ca8a84a8b280480d9afd27892643db046cb1e4fa66cd7b93244e2dfa329af90f6eae9f00250f5fbe4000116545425459402405dd6f7b117022a00007fffc4002c100000040503030403010101000000000001020304000510112030313235405012132123142233342406ffda0008010100010502ef0e72901699a0485a68b1e0e731c4873105199ac4846628a90530183ca1ce5201e62d8b0a4de159838520c6130c5863d31e98b50a6128a6fd72412681047c81a0a603078f7f300461450ea9aa017800b6926a1d23327a0b78e99bbf6098805b565ee7df278b594049259432aae040d645414944ce0a27e2a76b7ce01f23af285bc508d81c282b2d813b06ea7b4b6fe266aa7b6cf10dbb09729ee35f0ef5d95a91cb851c1b002f64ddc1d0334725704f0cf55f79ce04ed19a9ed39f0c6e58136ecd3e7e18dcaa822658c9344c81ed92146a4342adce9e8a2d945612649963d94e156691e1744c89aa9f3f0c6e54287a8c8a6092781d04cf0697840b0523f0568fc15a0182905978426dd24f15930553307a4d44f9f86372a300bbac4bbea3e0b39a27cfc31b9525dfe9c4bbea4c3fd344f9f86372a4bbfd38977d4987fa689f3f0c6e49b751480630d9afb4ae25df51da1ee2c2d20e89c909f3f0c83602d02002d9177d4579c13659b009bc2ba3d82850f8c8bbea2bce09b4206b87845c6eac06f9977d4579c1368486c7f08aff480df32efa8af3826d09f3f08e8b63e8977d4579c1368403f6f08a13d653009460a39977d4579c13600b890be90f0aa100e0740c10202105be45df515e6002309a26b14a05f147f92621bea176f1a60b1b10db483e47c72e1f38934d30f1e60f5008587583e603e3c82c4be451b6890b6f24aa791473217ca2c40f4df101b400dea2368207c79457f9c7aa3d41881a04d4270f28aff003c037c49c3ca2dfcb00df14f8793bc281eb29c8241a86f814bea82fea1e415593481699c4b9c28b2b410010553125437a909ea800b5660e54455466603092a9aa1e2444001699a04159faca40fcd254367582a8da81bd089e3351bba8011014660b12109920a400dc3c22ee9142179b8c2cba8b0a7caac06cef15d6f4adf931f970839f5ab8bf1bbbaa9c915d544509b8c20e915fc02872a655e6a8921798385b04b0447d2b60ed6f653c1a2def2782c3ea5aaae084c5c23084d513c10c538774e9da2d81cce553418c750d8938e099be006f43180a570a8aca60dd514542980c5811b4286f8c0fc714d43a42de6ca161bb949c076f329a7b706309cc50d46c374006d0070856c72aa414cf8244150e95885138408de1c8d9bea14c2434be65ee76d38985aa1913962c06edaaed2f7098344bdb255f8d9b627e5a1297d7ed26ceff190a137c92df1960fd383a359c7ac63d630d4dea7184cc7e9c55df4658ebf251ec446c0f9c0b973426d9146c2037c6563f382e375a8d7e1c61341f9c046d061b8e8b15ff1dcf633a5bda6552ed980da0a6be12d1fbf01aa3cb0990fdf531ad0237d494abeeb3ec3ff00427bad50da82680362907cd590d9cd561b2354a131ba757a37735543e7013401b3909fecec2743798d436cca171c101b2d57a366b54f66c3742ab8dd6c0c161d3930d9f76139ea550db32858300f810acc46cdaa9f1643f450607e47037c869ca7a876139ea550db3271c501ba349a0fd552f161fca8b8d91c4fc74e53d43b09cf52a86d9a59321bb6a4d47e6a1b4beaf46cdb1575253d43b09cf52a86d9939632d1fa29341fbf061fd69321fa313f2d394f50ec273d4aa1b6acac7e29301ffaa81bc321fbe9341f8ec653d43b09cf52a86da09f1c2583f6d1d0ddcd09ca1b0d97a4cc7edc0fc75253d43b09cf52a86da0962c06ce68a0fa94a27ca131b2947e377382bab29ea1d84e7a95436d0272c1b0d9c4186c5aa7bd03e421c8ddc607e5a929ea1d84e7a95436d528d8d0e46cdea9d51f94a0c37376329ea1d84e7a95436d14f8e090dd27e366b54f6a351bb7546c9607e3ab29ea1d84e7a95436d14b166376d331ff009ea4e34623f43c1b36c15d694f50ec273d4aa1b68939612e1bb79a8feb52f1a4bc7f4988d9be07e5ab29ea1d84e7a95436d20c2583fa4d47f7ca5e3fb4cc7f4eca53d43b09cf52a86da49f1acb07ec990ddc5030623f74cc7eca9f8eb4a7a876139ea550db492c25e3672f86eea85e55683ff44c06ee6aaebca7a87613a01098d436d2272ab41b3970375e84e55406cb3b1bb9a9f96b49cb77fd84d18fe5a6aa2a226a146da81b5131b283f2344f7a97e0ca0dd4ec524545465ccff153d0ffc400251100010205040301010100000000000000010002030410112012303140212241130523ffda0008010301013f01dc0d27842038a6cb8fa83437845a1dca74b8f88c07045a473d8830afec7662c2b791d686dd4eb6dbdba4dbab2edf17db986fdea4166b3e5016db22fca8acd07c74e5bed752be25e02fd05667e74e5bed1d52e217e857e8517135867e5267e74e5bed1d57650f9a4cfce9cb7da137abb285ca3e14c1bdba709ba5a9f83b285ca7709e2e3a6c376829f83b285ca7709c6c3a70a2e8f050735dc222d57650b94f7003ca88fd5d5827e55d944ebb1da4dea7226e7b10e27c352307bbe76a07b35693421695145876e5b834358dc76aca1c4d0810ef211a1364f76a56eb595b063cb38421b88ba305e05ec9ced58595ba36ce5a0fe8eb9e2b3307f375c719d95bab2b1743ac78359a8badd61c6c91d5637d42883d0ed9e981736a3b847c6d1dc2865005e2368ee1451679c8a1be50ca505e30a3d4c8b45391437ca19480bc5a3d4e0ff4c8a1be50cbf9c3d89a3f953c3d81c8a1be50cbf9c3c38d1dca9e1e01c8a1be50ca407f9d0f2a747a6450df2865262d0456685e11c8a1be50ca00b436d630bc3391437ca193458591e28e1716c8a1538fffc40023110001030305010101010000000000000001000203101140122021303141041350ffda0008010201013f01ec2404656a329f88b89f50711e2129fa84ad40839123edc0e98df7e0e338e917eb69b8be2cc7e75c27e6248ed23b3c51bb50c39be56eafd30e1cdf286ade8870e6f94356f4438739b596b3b1bb9e6c107150e1caed4e4dd8ddd2789aa3759d86f167109bb1bba4f135305dd872c5af908b5cdf7637749e263493c28e3d38b38fb56ee887dc77b750b546e68b0c8963bf22a0ec8d96e4e57e8e1caf4056a50f272ff4fa36c1ee5c916b4e6969b1a817e028e3d38f656a1a3d81e395fc9cb414d606f9414b2b60db6ba8e36ab4de8ddb6c4751c2a051b927cde3cc11d0778e83866a335de5479987d4ef2ad43dcb727d5a9b96e4fab5372dc9ded5a9b96e4ef6a3d4dcb28d421fe77fffc40035100001010408050303040203000000000001020003114010202150617181b112223031512332413391a11360627204425282c1ffda0008010100063f029c8ad412316e58ace0dc904068ad4547168a1452706e783c0dcd141c5a29208c2f58ad412316f7f1641bd375aa8b7bf847f168a89271af14920e0deee2cdbd477f66f7c3368a48230bc0a1d5af366e278a2a3d78a14416e05d8f37bbb811f515f893e157d44fe6ec52d5d83296aee64c2d3dc305a7b1bad2e4666554e8e62ea89eccb59f932a95f8ba95e55cb2e9f29b2e8f2b3d8345e1c878978a0e61acb143b8b9d6ac6026507181b9ccca73b9cd4827eed6f31c5bd89fb372f296ed11e4746c101e4b737316fa68fb358384e0d057dea273b9cd200ee582455b52dcab866d6292dfebf76ff5fbb5aa4b732c9c9ac488e354a4b107b8a539dce694c9aa94e7739a4652672a539dce6919499ca94e77396b040792d6aff0c15c51d24cab8a0d62ff000d122cf21939dcfc4bb55b4c8522c373708f99b85caa9b172ab39b172c7ccdc7c5cb06819980685cd6b596b5a256c0d6d8d65d47f6091fb023231bbe0d0fd8111dff0060c53d5b6f42ae9c6f5565d317aab2e98bd55d317ac0b5bd285e3ea280683946aa65fea2a365302d857c1aca51fa661637ac98621bd350375449806823d4560d61e01835b4662ac53daac4d5c85110605b9b9c62d051fd357f2688b45cbea2c47c7cb41c2218a9a2f565555de759600ec5bdadecfcb25253dcd6799d5f49652d07e8d52de9ac13e3e6e0e278a0918b7a40bc3f60deee04f84d435107c1ab67b8f6ab6fb877aab3e4d4153ddc69f0a683c05d9fc3450a0a184dfaaab7fe23bb41c242079ee5b89ea8a8e3d307cd249ec18a8e954286ac08ec6927c74e2ed45270683e4858f23bb7a6ad3e660bbff1ad5fcabc31528924fc9eabbca929f862935424304fc52f32ea85249047cb077fe458af8579962e1c1fecaffceba70a911ee15627dc6a2b1ac7a21c3e3fd4ca411f557db09050c6aac27b469403da35523190e6fa89ef2513d994f3e3e3290782abc3fc8d28ceabb12095fc763949103baf9644e23a11aa3012298f74f2c8ba4784c7ab1a88a8b3fc4d42c938545d48f55ea3c88c8bcc21b48a0e351e5546551671914e20c8bdd3695389aa255d6bb48bed369241c2948c6a0639d2b38493ad76917da6d248a5d8ceaac52bac3a8eb5da45f69b491c0d29feb54e548c4c93ad76917da6d24f052aa4502976249d6bb48bed369250c29799d54674a46124eb5da45f69b49271a547c9aa938d2ac249d6bb48bed3692779d04f8e8bcce49d6bb48bed369206879fd6a1a519504c93ad76917da6d2683832eba596709375aed22fb4da4d0dff006afab2e4dd6bb48bed3693c8b3b15052a18b6664dd6bb48bed369358c59030aeb0c818c9bad76917da6d26b183642be8c81849bad76917da6d279865d22a25b215075dd6bb48bc8fcc0fe24d19b3cfec6ba3365e72683e013220a2c7a9ed8b41ea0a4e32493e0b135c1651f264a0ed054dcd6bc577e8ff00ffc4002a10000102040505000301010100000000000111200021316110415171a130405091f081b1c1e1d1f1ffda0008010100013f21ef2e710921406dc41ecc2d01b699f7177084b177084909c37891f709806db2f717b344be56e7909229a45a1a0531b5fc0215820d9027358272d664b8036500f38039ce000a0c2e668922a403a0c67017358d7dd0522f66897c848d679cbfdc1cea09610a501ddd2db19423a395a78e4fd955d3ac12a54ccb005282102750120820a1113d644ecd7c650cf582a73d5a805d7ad53c3dc1a492a3c5cd790ff30d14076159fdcfc508e4400a4c55296d864d1913d8105669ed9c020011307c4a341492fef0e0401d8ce6733f8ff3c40a28fa24c05ae4a14604e04266bd91b491a94304c7807c390b951e80a346a7b4383323f807c3f21b5bb4e13c3f2188d642a54112f2f7fc44b4e140f936290a44f448847f0a08075dfa7a8929236c04fcd7fc421591a050b384f0fc8c4b31110465e753a969051aea2506d6b01607a9fc983016203e87f2605e209134be4c5b9f9d0e860b21110e3c2787e46215b929e1d47ab2fe6878c784f0fc8c796753eaf198f09e1f918f2cea7d5e331e13c3f22062fe108224906d0d258ca4753eae8a0249044904de03a63711c27873e98215032c00a50401ca7d5ad8800c04a9191f0c815aadb142e7d3ead66134d453c2ec02984c1d0a7d5acc381785e5b0a7d0a7d5acc397e16c3c40a857d3ead660ae978508e7f83052142304a45f4fab5b10f9c40061e191c33c8c686da2a80dc41d0851d47aa0552291540ec20cc9de06a7b78a14367481d5041f1d6a0b8d43a6288f1f2c39c8b8b2e9d6f1e094b38310aa1a0a1580542f44148201083c821c872e513a745029af92575b30e46468f4675794228080bbc003469f64028c41540d39885f2fc0b39c08146ac20ace0a692c38a3cd752771479524d86d3770fca108092508485191653698907b814429008f20bab2e7ea07351f148109a5103218a685105144f5e34d8498ca0004a3112d50908a0c270296e8f50a8d9ccfc519040a9261651f47dc2e0168d7ee08912449399c249aa3fbfc619843139be1853c56d1d1b24d11fdfee0245033109a0c7bdee0b2ed0a3dc004404a11e1698b467e907a801bc7d46c611321f8805d8c57ecf61c313908560102a8f70ad104180105572bf67a0c043bc2eacc0cbd40c8a7ea90005f197a780bb05248189011707a8f358ad7109132d9a79805449835745ff504a9535c4142a24606ae883fac2504e2f9a796055889194240f71e6b09baa267ed01661cc97bb51a392617e214750dff00845d579ab8505a5494058004b032680526281140d03681140d441935028380027055940568a9d9dbf6c4226c81ff0010b919399c83f1dc048a142a8d9a989d0d89149858a9a38400811aa6b4410944209ca14813d63248cf56e6919e9094096908253821298525e1a42823a14a130142202440a391bbb621a69a0bf4c04cc020470283b7108e592dff00a86cb7fe219b88072e04e88539850f9d8f693eb22d6662b5c02ad1e131729a0fe5a8d00086d46d4245049a4351fcb8243d1050a8ac4a4f26fbf642310000a4982196741d32620f956103150df402d43287f6624a7406fb0168c54c1563d22ed5600a8514ec48788746d9f1fb651e810944086ec401aac2502982524eb8925a6a80d16086f04253d49ad9efc538ec74d4dee7fc652c5228216285a456466f251c32d1138697080b36920e1844646a45042c50bd353407f1ff00bd89c039007a1feb296d89ac0ab36e80102065ae16282c8cafbc283632f71b08508636e61ac0abd15a2e17f9d8fc76b296d89ab4414692046504a0119e29ad01fd6508505a123124049ca0942736882ab455ff0045dd8fc36b296d89ab4d42ceb9c3fac52d7af8ff005b0e4e98ec71fe9c685768abfe8bbb1f86d652db13569543b6928e71f727e99420f88e3bc9072e2a1a2aff00a2eec7e1b594b6c4d5a680e505ab8a80d3fa2d393ae3405a2e35268abfe8bbb1f86d652db13568805402df4038a96c01c63cec1016a08c7d80b4c82c19968abfe8bbb1f86d652db135712859a86b3fbc56178c6860a0d98a9a4feda685770abfe8bbb1f86d652db1357154376108e31be61696080e3b08070d2a070abfe8bbb1f86d652db1357120356968c2d59595b1240eb82d2f0d35270abfe8bbb1f86d652db135782a0165a82b8292e65388955b85c82ac2502c19970abfe8bbb1f86d652db135792859b7204f11b8d072cfdf8f11e62c419e1a685778abfe8bbb1f86d652db135794c86a96c90808d407ed94f1511a10852d91a540f157fd17763f0daca5b626af2406c875046e424b3818ec2544874034d49e2aff00a2eec7e1b594b6c4d7a04a0166d203f7a8574e47ef4c1418ee000c6f223f7b6128160ccbc55ff45dd8fc36b296d89af4097633782bef7129d118d418910d4e3682bef4c342bf4055ff0045dd8fc36b296d89af40a6431206a08da68387c4aea8e21606806151d0157fd177627404020b840fe329e26bd02406297642cbe171a4c515b0a5d9e986a5d015798450c7a4fef632859864d23684cc688d20106981af44940e36a8307742b8feb61580ac5ca0e24a058333d01570f95584bdc08848540656e8ff00ffda000c03010002000300000010f3cf3cf3cf3cf3cf3cc7d10b0c5f31f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf31fbf6820820837bcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf1eff00b0820820824d4f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cdff00fca082082082086f3cf3cf3cf3cf3cf3cf3cf3cf3cf2ff00bf0c2082082082091fbcf3cf3cf3cf3cf3cf3cf3cf3cf3eff9b860820820cb2c25fcf3cf3cf3cf3cf3cf3cf3cf3cf3efe5fbe6010500828025fcf3cf3cf3cf3cf3cf3cf3cf3cf3effefbe0c20820825025fcf3cf3cf3cf3cf3cf3cf3cf3cf39bbcfbe0c208208217e73cf3cf3cf3cf3cf3cf3cf3cf3cf3db7efbe0c208208257de3cf3cf3cf3cf3cf3cf3cf3cf3cf3673efbe0c208208257debcf3cf3cf3cf3cf3cf3cf3cf3cf3de3dfbe2c20820824745fcf3cf3cf3cf3cf3cf3cf3cf3cf3cf1dfbeb020820827fcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf2dff00ee0308208277cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3ce3efaf08208ef3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf07d7c7c4afcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf1dfe8fbea7cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3fe63d68fbaaf5dfcf3cf3cf3cf3cf3cf3cf3cf3cf3ce2d77d080c66fd3002b79f3cf3cf3cf3cf3cf3cf3cf3cede33f57d4c871ebac123f6ff00dcbb3f3cf3cf3cf3cf3cf20aff00feb77df5cf3efbcb35f6d5ff00ff00f77cf3cf3cf3cf3cbe35bfff00bf7dbfef8c67ef97f7ddff00ff00fbdaf3cf3cf3cf3c883dfadff7fdf7ebbfebff00bdf6ff00fbdbff00eff3cf3cf3cf3c0435ff00ff00f9fdbf6e3ee7ce9ff5bffdff00ff00ecf3cf3cf3cf3c0435ff00ff00ff00fdf7ce3ee16e3df7ff00fdff00ff00fcf3cf3cf3cf3c0435ff00ff00fcfdf54bbe315a3df73ffdff00ff00fcf3cf3cf3cf3c0435ff00ff00ff00fdf7ee3e77efbdf7ff00fdff00ff00fcf3cf3cf3cf3c0435ff00ff00faf5f549be7fca7de77ffdff00ff00fcf3cf3cf3cf3c0435ff00ff00ff00d7f7f7be7bff00fdff00ff00fdff00ff00fcf3cf3cf3cf3c0435ff00ff00ff00d3f6bd7e7e85fdcfff00fdff00ff00fcf3cf3cf3cf3c0435ff00ff00ff00ebf7ddfbfaef7dff00ff00fdff00ff00fcf3cf3cf3cf3c9c36bfff00ff00ebd6b7fafbd5f9dfff00fdff00ff00f7f3cf3cffc400271100010302050305010000000000000000010011311030202140516141b1c18191a1d1f071ffda0008010301013f10b916753d920e6ea38ca38e8b9b28a0ea0cda80ed50000618c804315c7f4ccc800018592010c53fe94d11db7801d207641001845b003410f64747e2f3425910404e291d60810438a4bd5a3f179a1f4a98606ab206b9c6897ab47e2f349d676397ab463d9e544a1138acf1a6c75f21a308422e9827619ff46311b2083827619e4e8f8c20399d386acf1b9d8a108d2cd50f5c45034ec280be74070d84e4b38d43559fcc607726a8491cc220a04a72626d5fcea42b16a40257347c9d10c7140d000e5172745c51046941a0030107403012119143f8884e7010289e8190de99b16d427eabbf08faa36067476a242e0080c6cbf341aecd3ba6b1d41680a0b22023b043c9d8f6b60c6c8b4d1ba93207116832b22d0c6e477acc3e4f7b418b22d1ef1ec6900983fa2d062c8b4661b03e053a130edc0b418b22d0e7087ef8a9e80b418b22d0c7307ef9a9ee2b418b22d0d19dc9f1499382763f76831645a3dc3dcd0e657b43bda0c591686970118a347836831641a036063d814d471dc2d04c30ff00ffc400201100020202030101010100000000000000013100111030202140416151a1ffda0008010201013f10d8d0c01770a4a8c518a0c97087d4487d1fa884dbe60d7627ea3cd7904df6748346c4aef2bb46b769f20bd0cc2493675824ac42f63f315800f1a95943e50fe65254ae07087ca3e5391c21f18c6d0914049794e44b0438f70c107c672981f782731a1847c6731fd85f382731a100078eb7d211e9501b1794e674e47cbf2ab22f9c9de75dc115d1c151be205f42570f5eebe8fb8141507009c144a4207b0bd7fe6c07977a40261eba821b46500ee07839c0037f60efa8411e510030f8a4450540735504d60f8210f8005c1cca19a1cc608ad80734c582f350b9713991a80bd713dc07bd7115a53421e0328342690b41c21c08981a0ad21692e3303107a4ad216ca113847915a42d2d1060448da4ad216afc606bcad21694e1344d25690b4a7124d25690b4ac6396117495a41d25439102d24f1fffc4002a100100010203070403010100000000000001110031202151104161718191a150b1c1f03040d1e1f1ffda0008010100013f10fdcdd8e639eed0e90d8ce38c1e06a459da397cd9760a6ab9bdaf3454737b5e2951162dcbe03e46a74399e64f80f90a1ec1600ee7aaeec231c7768962ec4b7960f3598278077fe95187027f97955f884c4f576581f5ca977079a1dcd2d61b0e80590bb951815dcdf243e69b06ac3f063dea0c536f3e56f343d86c41dcf50661ec9b3e76bc1bb7e94c0e6f66380583818221dda51d913a9fc440cb7ac9e0964e74c06da1972747876f4e808b921c9ea6c7577668c8a32ab2ae062b8d108eaebf919b2244611a9435c3e89d7fdf4c79a16f5740e2b075a9972d681b838041d30e6bbd9cbf33df12a370de3c12a7545e1707896f4b7720196efccf71ea61d10dff00a08968b9d87b3dfd2867348b019ad4a1ca02cee07420e98614efc8fd094fcb41bd643b2d3960244de7a4ce92c83473f0275c5c283f46e826f6decf48508bb1b13c4dc7bf78382260e09bc1f2cb80280256a1733c0fd20c1970e61d7fa518796999788779e8e96a5705a3c33e6b845577647ea3520c5ab43fde9e8fe6bdf0f99fa9f5da9e8fe4bdf045a19968f1fe51316eb627859ef4bd8b4ff2a58a6be7ea3f9149265c43aef3f0a893f2ce1bde94691bd397a07ccd031709fe14854ddd9eb6768acf533ad1fef0c1f5da9e8fe4bdf684b005aab0519a6498b3df2e19b2bd44f6bd4c3c388ee452194f107da816172ff1425c39ff008a4089e08fb53c3c307c99a78587da6dd30998649df6e9a08640b4461dbf5da9e8fe4bdf6c0290f5451e7119e7fe528680f5513e76fd76a7a3f92f7dbf43a62f75edf97ed74dbf5da9e8fe4bdf6fd0e98bdd7b7e5fb5d36fd76a7a3f92f7a0931b2c1e5bded493ae094ef25319181c41cdc5eebdbf2ef420bb639d05680203dda7707be40e7bcafaed4f46501540335690a189cffa3f78ec5a8332beb8bdd7b7e5f08d9779d0fc48f219ce34686492de8aee2027e2ebf1b60b566e3f75edf97c2365de7b195e73793d155ce87a65b0c0e3f83dd7b7e5f08d9779ec65ee5975f45080eb79d8e39bf83dd7b7e5f08d9779ec122697d154c1973d4c9f8d830897288059c7eebdbf2f846cbbcf6333323cbe8b910b7d069d26c52a6c9b70c7eebdbf2f846cbbce8b84aacc237aeafa3598166e52ea4d5bbb52509e88548921df16c597f2f3db0218be549427a235959233abb5455cdbabbe95ae9271291a3f9607c3d35ccce950d0e98a4dc3f1f1c9f4f8c6cbb8dd8afbe67e3cc4e47a7da305f4681984870b10b94442cfe151b8d08d83d4327f2b33462cb2e78fc39519fc7a94d4350efe253939e1cb724e94676c266c15912e034f548252c9284ca9c3925f45019ba6d02574a2c39066dd3eabe73da85191868d642917539d0d60f5da28c9935b983cd640614aacacb5f5da7aaf9cf6c3e7e2faed3d5412eb30f9b890c3a4f1ea80e3488299c8efa87b2ac59c1e6e186b96f5628e608d695be39fa8498d122657219b429256b4741fda71264608186032de6d6625dcd289dedbc73dbe6e07b33535e545c806dbcbc71218247935f49562b33bb50aac4a6439973afa50b68918038ad6727a2321e6f2ed352ecba2e37768a5a8d2a4aecfa7fcb0004011c91df4910b76f4e5c3679bb5a229b9aa8000080dd82e7ff7f60ac224544e4d40a4dd963c07ccd039221b9781cbbc5143094489c1f450d0bef66e8cceb5f64d20323aad4d49327640c8e8544ba1706645d7787ce262a4964cf7eed688ca8fbdd5f71fca21b65ce7bb76b8b322c3b43e3070466abba12cc7cd64f6a8c236725eab2ec9caa7c6ef20eacfb7a02f0bb9c7296976e91043aa4f62a6191d2f1b9de2954a9573576f38b183467b38680152381da19a3a3bfa3f948c8a9956ebb50910644b8d1b432755a757f70022a02b7b27774e0f69da905226626ea986074bc2c778a982993ec4ccea75ab3420e1ea7edc6e293da3d1c5838d27bb718bc73c9ca1e753c96c941d6dcb1710b9e01864bd5d7021cca9d3e9a6c0aee237153d47c486196a7e64282b180de6c9d3e9ad597221c8a5965be0e38cd8b5cb4a93cf5eb4ada43dfa2ef1516cc9ef0fc8cbf607e69c9af416e258e3b9e914a11aab5a70f7c41502ee54002c11877eb98e847c548186917572a72d8638aae26b2d0dce1b89acf437b4a1b0c70502eae552065add8fb823e70cc9bc8a4851b98de094a48e0d24cfa16d343c6cf0dffab19465dccd535d5e9aec0805da03163147f46714677f923f382e00948ea1f7e70d8014b37dc1f7e304677f823f18a1dab3dff0c82ef3cf8ad747a69fa964a0b0e7f6438f26954a95735764eb1936988c5aa6ef447f1c320300237eff00335c1edae0f6d5c5e0470cbcc61cd3ccde82fe98a2d711f8501103225cac96b16b1ddd7bf89fa4979484005d6994925f75646ed5e2bb6096ae3b88dc9ad4d5e6698614ef0ba48fb984ee80394b6e90a9e5318650ee1bc07b3866af235ab08d0d3f14d166c2deafdb27a50120a244b27e8c63d627310bd304c011c9fc04d61ac8590b9827fb0ba88ff700224012b48e5d2ed83178be686412ce08fec2eaabfcc198b356299acbf910922b3f27b876fd171e3ba22f8f7c1e19b650452eb50821364c3c00473c19fad23aaf98c11764f605805dc8affb46060cbd641d07cce0e002396194118bad42082d931a239057150fb3b7e8b05972f7c8583c36db9ceac60588c85da22080c1b9625f29270291bcf721f380e66b4e137832f8c1a2d0f94b180982469627356705cab1cf1b13be7f5453e1b6dce745cc047bc4aeb856e242505b404dbf41b7f8c0238cad7d3a19f9da16d05696e24ae133dc2474c0ddab1cf1bfd5be3e1b6dce745cc1c7d9316fc997ce13b754bc6580639552f16770fe6dd7287ce518b8fb2606ed58e7fb9fe3e1b6dce745cc19fd7314fb784e8be368a1b827581ece0307a05784bcff009b67dbc0751f138b3faae06ed58e7fb9fe3e1b6dce745cc1c1ee58a59b8ba20ff76c0ad89e0bfe1b4250d7647c59d93fbb639b8ba02ff3170f99606ed58e7fb9fe3e1b6dce745cc09112e6744259270ca9dc97593e0dac4d2bb1f9da64b8367d3b09f8db0877add20f970a115826928b759c0ddab1cff73fc7c36db9ce8b9878bb261d179fa83fbb5daddd865f1b4cf7f6719bc997cedd179faabf861e3ec985bb5639fee7f8f86db739d1730e7f5f0c6377923f1b644bf7757699e41767fca3136c6272f047e70e7f5dc2ddab1cff0073fc7c36db9ce8b98787dcb0fd442c7cec172cbda4e039ba11b06112e546f603b3ea2063e30f0799616ed58e7fb9fe3e1b6dce745cc2288972a2cb24e081f77d8cd199250a7a273443df01ccd50dbaeecbce0a7225a99eefdcce0045609a4a2dd670b76ac73fdcff001f0db6e73a2e62856f5187fef342ae0841753804375da98ef07b115ff39a5878fb2626ed58e7fb9fe3e1b6dce745cc5cf64e1e0b3ed53e2a0aff00217c6011c597cedfb4cc9f9ae2b1ee43e70e7f5dc4ddab1cff0073fc7c36db9ce8b98a7fb9630c27d20fcd39baf6603e70180e0db2688ee3fca94fa45f8c3c1e6589bb5639fee7f8f86db739d17310c225ca833793827ff48914d02ef2c60182d08db17f8817fb51ff008400c0245609a4a2dd671376ac73fdcff1f0db6e73a2e638d37a8c10e8ded6291a7fdc5f9da24b54c1c269e47e2a5d5bdcc6071f64c6ddab1cff0073fc7c36db9ce8b98e3d79383ea444fc50b0b2ec01f3b44871c1c2923babea464fce0cfeab8dbb5639fec7ee311af1077474c0e61d36dce745cc72fdcb1838e5e413e6a2f6460784b699e14b839447762b865e007c60e0f32c6ddab1cf1862bc1517ee1fa2080b6790de37c8ee6759a6e5ac4283c46c9c4dbc60f1404a1d9739d17318c32571001dbff1d4469dcbb773b44b74c0e1d7d8d7fde515da08ac134945bb9e36ed58e7895ac62725cec3ad44a0b762587cbbfa7e1fffd9, 'IT', 'jakecornista@gmail.com0', '09038187345', 'Jake', '$2y$10$WpDtrUckqg4Wci6BYS.LUusj2x1zZ4UKCgKCMG3domcNcI1IbzoLm', 'employee', NULL, 0, 'Admin', '2025-07-04 23:34:21', 'read', 0, NULL, 'active', NULL, NULL, NULL, NULL, '2025-07-25 00:00:00', '2025-07-26 00:00:00', 'emp_688124caa3b2c6.42111326.jpg'),
(14, 'Christian', 'Dacles', NULL, 'IT', 'christiandacles11@gmail.com', '09936328606', 'Christian Dacles', '$2y$10$egOgFhlBm8m6SkELGztbo./CJlNGGHEn/ydNnGEYznZR0b8FnwGFK', 'manager', NULL, 0, 'Admin', '2025-07-05 12:16:55', 'create,read', 0, NULL, 'active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'Bernadetted', 'Orbillo', 0xffd8ffe000104a46494600010102002500250000ffdb00430006040506050406060506070706080a100a0a09090a140e0f0c1017141818171416161a1d251f1a1b231c1616202c20232627292a29191f2d302d283025282928ffdb0043010707070a080a130a0a13281a161a2828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828282828ffc20011080200020003012200021101031101ffc4001b00010002030101000000000000000000000004060205070301ffc4001a010100030101010000000000000000000000010304020506ffda000c03010002100310000001ea80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b61b285568155b62d76b9c59ede5f1ccfdf5f11b1d8579d45e26f3a9fdd7766b7656d4120000000000000000000000000000000006385378ea6694a340c2273c7c3087b618227efc07df833cfc44ade5673eb9e999516eba33fa8ef9000000000000000000000000000000619d4f9ea24133683e4789cbc8890000000006cf58974ece9774d5943ae40000000000000000000000000000d6536741cda07873de189cc8000000000002f5459fdf3d086aca000000000000000000000000000813eb3cf5a019b4e11b3c2242004e9db3d8f1cf3f6ef49df40000000017ed9d4adbab2877c80000000000000000000000000a4ddb9f55679e19f8d37f88e646463bff004def3c873cb4db9268585e6bfdf5a6658cc8000006c3a0f31e9d7d01754000000000000000000000000061cf6fb42a6e4693129b7ec9bab88ae6ee43980400001e5aadd135487774cd0b0e80973f7401cfc75d3a6733e8d7552c5f40000000000000000000000000106a96c8996ed4796f14f7ee2200000000000000ae7cdea66ab70f1976f3346ba00000000000000000000000000d4e3963e76803dc00000000000000780196391b61e8e7000000000000000000000000035586b20e3d1616971ae6c68d2620000000000000463268fe4cef5559ddc5d06dce000000000000000000000000053b573a0e5d3e3e3ebe5cf765ddd46dd5f01100000000000349bba8cceb477db6da99fd47421af200000000000000000000000001438d9e193547f3cf0e7afb78a36ee22ca38e000000000008f48dd693bec265263652e9e3663000000000000000000000000619c7850865d7171fbf3997df82e9329572e38cc440000000087269b3317e1df6001d33d624bd98c24000000000000000000000020ced5f334e3e66d5107320367ac17ffb51b757c02000007cfb514fdd6167600005ff0065a6dcebc81d400000000000000000000000d2eeb41c7559c72c33e98c3990005ea8b79e79f5cbc32e79f563903132c70c4fb45bcd1bae83ae80000b96feb366d5943be4000000000000000000000056acb54e3bd2f9fa7967d1e03990066617987b3ee9f01474000028dd03597f3526787170000164b6d2ee9a73859580000000000000000000000a75c6915d907c7dbc33dfe42246efa88170939eac8165513ce744c5a70145803d3e4bbebfa36e6874fbe615dbce9bbd265d61cc81b6bdf3de85a280b6a0000000000000000000001819d06654ade2745f168af2c4b6b749e6d6bae6daf9f725a031c91307e4b8b8357cfa946591bf284c0f86bf94dd695aabfb960b7993275aa6cb374ae2372a2dbe3cbd6ae800000000000000000001090e79e1177670b787cf0f12479f90cb7ba095ccf509ba9d962bbd040078fb57abbb77ed5db10165202149d6ca99a195176d21d40006cba771f95577d99afd861d009000000000000000030e65bea86ba063a2a45f98800007469f5cdf63bb6e8b2ab911d31281ef1b0fd2657fe7d20e988f2377cd88a88f025686c8a68d948000006cbad713ba67b6f8325e000000000000000f0f7ab75cd2fccf472a1fa780000001beb9739e8d9accb67aa915773f4f2a344d0fe6cf59e77d5befcd9969dc6a24fa3f293359ed1e614db9739b788a34d6000000f4f343b3c9a75c7cfd41cf4000000000000039d745e51a2a8bf3ef8eba23fc0459114ca544960003a3739b955def866b00ab6836baaf3fea1bfd06d4b98f43e5c08bce6e54dd3585bc008d26219498728c8006ff00a8f19ecd92f0cf680000000000000e41d7f8f69a516542d54e20f2f0f5f297a48f2f5800037da195ccf4618ee1f0a1c4cb1f33eb92e2647467cfbe9fc8814dd0ca8bb290ea004791e4787bf87acbdc400fbdbf87f70cb7066b8000000000000071eec3c7b4d2833a06aa408d8658ca4e78e5000003a34ad0efb1dc8b2b575dd4b1e6fd5817e95abda7a5f288b2b436534d1b29000619e245cf0ca528400770e1fdc32dc19ae00000000000001c7bb0f1ed34a04f81aa9022e39e12959639400000df5cb9cf46cd6343beab65dfa0183e900b56faad69dff36a6dcb9ceac11469ac0018e589172c739491001dc387f70cb7066b8000000000000071eec3c7b4d2813e06aa408fe7ede3291e9e3ed000001d1b9cdcaaef7d4cb9d0bcef5e20c7ee81b5b9d0afbb3c28bce6e54df47c80b7800079fa789e3e9e7ed2f61001dc387f70cb7066b8000000000000071eec3c7b4d2813e06aa40f38f321cb3930e64000006fb432b99e8bceaf941f23e80337ac065d179c5fb4f9357d0ca8bebfcf87500008d2618931a6482003b870fee196e0cd700000000000000e3dd878f69a5027c0d54808d270237bf8652942000005caab321f8bf4e19fd0016aaaccd1e7eac7b5f3000007978658cb3938670000770e1fdc32dc19ae000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffc4002b1000000404060202020301000000000000010203040005112010121330315021402332142406223480ffda0008010100010502ff0086d5749270a4ca0ef17340aaa0e20aa810578b9613990c24e9257b570ed3461774aabb683a55286ef135bb131808574f8c7b444233c6618ae358cc319e00421abe3120a60397ad5542a4474e0cb9b1135204d5db0308434742899250aa93ab39808574e0573e226df66e8cdce4381c9d54c5c6a1f01811afa32c75a4a752fd6d247111afa72d71ac8f50f15d65f038fa8c96d071d3be534dbe061a05acd3d55df36cbbf2e5755af4d363ff007c0c351b5923a4943c69977a4a7a29d33e3667506e2d60dac74cc0f072890db6c0d91e74ca0e63c1ec001116aca972a911505989cb020203b241ca7e94e342606e400460add534252f184912241b074c8a028c0830762a8419054b02510bd21cc9748e468dfda68356bd23e1a354db9cf1f871f81eafe047e042ad544e25be59748e06bedb7100e947c8fb41e07a41f03ed0791e91c9ca55bda6aa94ee3a49a8fec26e0e4817b48fcf86ea6aa5e93853492fcf8fcf855d28a449c7f6ba4990fed42984acd54fd29a1a89e32bff006f48f86aea0fcc303e471e93f3e7718b01a3ce91c0d5c41fed01e21053552f41753492e6c6c3471d21c6a6837384b55ca7f4264ae63d81e07a338d0980f3807816ab6b25bce96d14846a36a43992e89c8d1bdcd9614542180e5dc39808572b0aca5cd06ad7a27c346b7b373a2601010da1100078e758d7cb7cb2e8a643fab03c5cd5c8a23b4edc8ac3b1291ab3e8a6a3faf06faec56faedc987f5fa29b8ff583f1b358ae358aee4938e8a6e3fde0fc7b5251f97a29a8fec429714a273346209c1cbb242c3b620a41ca2435f271fdae8a643fb50a5addb9d73376e440b818b4bca5ae2e1b9172b86e740d74affdbd13e1aba83f38b4622a410a042e23e60c141b0a1510f1618a072bb6229dcc068f3a27460d732e10650462a38b25755bda60a80f8c43cc142816bf5b45b6006108058e1055c21a1c3f23a0398a42bc9b41844c36ca54f883c85a62d71296970f809d2bf0da02202ca746084d42aa4f75d392364de3b51d1f1e204f19c62a31273d1c226bce58216f58d1383d5c5ec9e2ad0ec9da6ed2f6ddb823649c2e770ae227b5a9f4dc410d98b6cd1de99656ef502d50d94b0e8fa8e361b2e76eab1744768fb2730108f9c99d2d808d2046b7b53ea3721b29ac7ce41b24611318a225162e41ca56286cc6747d36fb4c1d19a2e99caaa7ec4f1cf9c04690235d8939eade11362baa54525d532eae082a64154152ac960b1b09c1e8df6ff8fbba1bd75d4045150e2a1f030d47624e7a3880f0251cc10e835d3b1a86827061ca03e462707ab8db2184876ca82e87ad3e568960a0ed353e9b8c12350553d707e9e45f0609e75e123d21535470747d471b9fc716aa5eb4e4f9df40f80c4c35828d2f6a7d46f64dc7e5c2503f2d8e8fa6dee30d60a34ba48a69cc3d6746cee614e3037101cdd273d5bd9321abbc25a347764e0f46f70f305e2c6a7d373eb0f9183fdb05388273749cf47163a1cce706a395cd9383d5c5c7e613e3dd1e7053984f8b9a9f4dc62234011a8e003410f218ba3ea38b94e213e7a03fda09f5bda9f51be0e872b6b1a8e66d83a3e9b7bcff005827dba037da0bf5be4e7ab7c264346964b46ad309c1e8def37d60bf6e80df682f17c9cf47184dc7e2b2503f161383d5c5e6e20bf6e80df682fd6f6a7d37184dc7e5b2503f2e0e8fa8e2f37d60bf6e80fcc138d86a7d46f1321abbb25a34770e8fa6df60fc4139e814c13d9939eade1d0e6736351cae62707a37d85304fa13f104e7624e7a3811a008d46c01a087909c1eae360fcc138eada9f4dc3a1cadae6a399b3a3ea38eb0fcc10765c2b9e597375724b360e38139e88e1e200683b1ab56576ad196c08d46081e3fe11fffc40029110001020503030403010000000000000001020300101120301231400405211332415123606150ffda0008010301013f01fd300ac06fee3489e9105bfa8229c84a6b0052f29ac293a78c94d636c2456149d278a81418d69a8e22454db5c0b143c36ec2675b9de1b52d515bab1aa3549de1a3c08ae3ac2fc8ff004d3b4531d2143c70d3b48e11256dc53847208bc0b0f053bda45a05aadf828ded55a9b57eee0b7bdbea02696fa801a5ae7bb82def352827785b85526d75f137174f1243853095056d3777e0fada76853cb3f315ac227b4215aa16ad31bcd524bcb4fcc17f56fc052eb60b186d4e2f4a61f6d4daf4aac362574cce2be2e1200a8d04749d30613fd8eafa60fa7fb04149a191b9b57c6451a0bd320a293510d381c4058875c0da0acc15151a992af49a8c6eed7a67d2274b2911d5a7532a1355ed6d8ddbc4d234a40850d492266f6b1bb804309d4e244df4e971420e06b1bb8131d026af89f5e9a3e61581ac6ee04c76b4fe4267dd13470185606b1bb80476a4f852a7dd53e12a8381ac6ee1ed828c57ee7dcc558afd616bf46fffc4002711000102040700020301000000000000000102110003103004122021314041223214335160ffda0008010201013f01ff00184b4199fc8cc4d7318133fb00bf614a6825f585342559baca53473641684ab30eaacb9b68531ea28b0d2f6105c74e66826afaa574e6d3343eacd19a3352574e6af7da331b6f1295befd337474e6277da18db68963e5d35734364513cf54d91d823581a07455c6923481a53c7457c695694e947d7a3338d2a9459f4a65167d32febd199c5424ab8844b09a4e9597715932b36e68b961505253cd6571d1fc62bfb4270f2d3e40007113838a90fb44c9790c4b979cc00db5648610cf0ac3cb5791f8c51f5be03c4b9413a141c41acd6cbbc4a6cbb5442430d132505410d764218663a9418d662f31896bca6a90e754e438cd7109cc5b5cd1bd1a143296848cc5a1a9286fad69ca5ade1c6efae68dab34bacc4a2cb159436d7881bbdbc37bad41c54ee606c6a90c35e23cb786f6c2831859649aa0ba442439b188f2de1bdb1346f138fc2b24fc2250dec623cb786f6c4d1b4620fc6b873f189436b188f2de1bdb0a0e23127815c31e442430b188f2de1bdb38afd8d5c2fec6b388f3fc37ffc4003510000101040706050402030100000000000102000311511020213031415012223240526142627172a11333819104237080b182ffda0008010100063f02ff0046ed55b20dfd68fdb71c3d1ad5a8fe69b16a1f96e38fab7f623f4d62ad91d561c4a906b4c132177618a645a1c2a91d462a300db2eb75339dfecbdde4ce4d14988d38a966c6b6c4e4391b38730c1483669854ab006f2e42a597f349c430524c41d2fe9a7847cf2bf4d7c0af83a540712b0e5e0ae34d9a4939603974abc381d2153360b90321696fa8ec5998bf4cd3ba74742256dcdbc4ac68db74377312be5a2623a3bcfd5c078f3f02a6d3ab152682840de3a3de1a3a8ccd680112db4fb1e9ad0588b45def0681103749323a313daa581ac416fec543d1b707e6e77d20b6e28a5ac829ad76afd35a0d74198d15e7b4f36ebda34578d21ddb8fe1bee7c72bf73e1bee7c3478876677a2ecf37b3fe254a4e639b5205bb23451ed698eedc1f2df6fe582a10e4caa116fb7f2df6fe5a1c23b31ee9d155514991e4d2999a88fce8af3d6a092ace4cc9365475eba2bcf71aa954f9152a555d1f30d149aa5d9c0e1c88763018d5074427b568868e79dfc73c9a26b20cc686f3da6bc72cc30527037a54ac03472cabbaf68d0de5c415c07e1a230bb89c1a09e01f370ef433eb73036a257701622e47627434fbb9d50f3686ec73af47a686ec76e75e0eda18f6dc412225b69edab949a37316da7562ffeb414206e0f74e86aafbb8665b771ccdeef63916dec3235d1f9d0de7ad6da7b622536824405fc14221b69d5a894ab3af5d0de127c45ac14634a09c61c8bc50c614d84b4db7833a20f8868254b200199629fe30ffd96893135a1d279103a8d688302c13fca111d6182dda8292731cf6d3c3e826d159ddc9356ca4a7a8342bc5a35e0c13d22e22ecd99a722db4ef1cd32e70ad7f81362b786dff952caaed52371f49d9df38f66fa4f0ef8c3bdc3c54cdc878e8c08f96db46398973454a304862a3c3e1176ed5315bce700c4aad25814d84379c622b3c5485d85a70f109864ad0629368e647f1d3eaabc29e9344292b56018ad7485a3160b4606985013d46f0ff1966c36a7985bc56090ca52b136de14f50a634293faaa94fee88d213d22f12a4d8a062190f53e21cba1d0f1189a6174ed5234f6680a2392ada63926da205bb52f15337af1c9f09da1cba874885f3b54c554090a56998aaf15217c892b77977aa9a8df14f49aaaed6529ef65509ea37ce972503cb9be29ea155e1f352ecf9aa84f48d4ddaa46a45a34c5a351e2a675476a98a5e1f2d5767cb4bc5486aa53d269577b2aa7b59484f51d54a7a85284ccd55a646909e91aabb548d28121556998a5e2a675676a98a15dacaa9ef650f1521ab94f49a1e1f355767cd404f51d5ca7a8345a3562d1609e91abbb548b3c3e5aeecf959e2a67584abaa02ba95d311aca5dc975d4ee6bff00477fffc4002b100100010106060105010101000000000001113100102021415130506171a1f0408191b1c1e1d1f180ffda0008010100013f21ff00c37959bdc364a0f77fab6c86c22de6795956aad8528a5bc4f2b6d86c26d402f57fab4506760f359cfd13bda54fa33c3853eadda213e53b7316861aada464fbac216b67616772d2ddbe5bb6035b1b8b2a8da264fbab0a19689cba0082da3ce04ba9b27101abcaaeb69022f1cb128852b69bb21be58ada7e8e3ce59b20b30a4795e68e7e7d57a825b3ae9f073833b2e5467ce9746edeb04b699d3e1e774e6ba9a3ca61372fd8be560a7c4991cdf67944b87f657f78714a45a2739cd2d3af1e66bfa8fe4727903a25c10cf8eb7474b3999d96722a1e3257a44fa7fde4f26d9f0b9c3c4aa2caadf9c12b06b686cb1c1a3c4eb87932e4fd551b9e6180d2928169a10e8d9df1444ec752d3abd2d6cc941a3c2846a0f26e8526f72ed541ec5bf37c8b27321b666d1e11d753c1887712d9a748732da3ee8dbfd40b5097731f4457c72590fa45ed5f9135f68e4b22e91e6c34c75aca2d7bff00dfc5f7ff00bb3b7d7eb63181bb6293d13cbc9446512afcb262015392b95dfe5b85d9e4a6536f966137792e5a0cd380a7c369833214abc9661d87e5b0513d2b23933f7d2defff003613f3349a7c397f234989b7bffcd9dbebf4b18c8d9b221ddfc9c9642d80f17545d29ee7dfe1f74cfb60701b83c3c9645d9e3071b7e198d9b1c12cedfbe5c9663e93804a1324b00ba33eff000415d1977b2a95cd7049943f3725ea32b757be70eaf77c19c3abdd85f446792742937d7bd2090998d80b4f23d78e0daf91eb644495cd7174457c72390fa45ed700339bcb70b2513983c54a23396c8de4721b18e6bed1c8e45d23cdcd31254ab7ed624a2a89c364a02ab64a152fdb80a4f44f2f2388f7079babe3cfcad7676b19f05cad9bb1d37efc18c6cbf7fbe47106e3f0dd5b80316258d059678536b8fd4e47dccaf1111605e8b29e22ed95f9e47d809f9bc7bb2fd9fef2398761f96ea0c451cb40b4545a5a2c8b25383366a5a6e2d634b16386a3c088777f272390b603c5d51862460d5a168919756adf37a639bd2f8918346a5a2465d1a38dc06e0f0f23917678c5c5cda5aac1861a0600086c916148ac010606865a8da6a6d6d5892cedfbe5c8cc603f658159ef64e723b596aabe694c538822b054378541608b148889e2fa32fadb58faacad0ea59211067efc86ab164b2ac11b1f82ca5c99ab8945abc0fad900947145eb7c5eb8908b42cdbdf19e988d28289667a36e67735b52a009f3ab68d1aab64402850c0a54d8744d95e9652ab697dcbca7ada1674698e6c95b459ab8e56342b686e9e57d3819863ad624d40ad55f3335869a8ad30454341b17ac19dbfbecb35c1b3233db5bb38d75c52994339a3fdb42e50cee8ff71661ae976ccac76d383e0f286cd85e50cb5d7ca8f7195b4a5032d82f232d9de78f76467beb6ce34d70ce0872ff0075942552aeb65294489a5a70c197fbb0e61a696dd958efa70f36a79590c3064f932a391fc4bc8cb6452f025baf85f5ba5275297f6d73776b38d9b43636bdc6c9a6e6d6edac6ced7c246ad6e86ebe13d389d4c174753e46a803bd92b979372c12db36e0cb74f29eb72412a58c459609696da14fbac88a352f0540ab6da10fbac32494b1aab2516add0dd3cafa711fb824eb6a7e491b3a9f1e5c67f483df17e8bebc2d9919edadf93b55a6696b74c0ff0046b7c42ff46974cd2d2d93945fb32b1db4e2cb0cfe80d7debf1f6408fe7f77291b2cb37aae9655d31eec8cf7d70cfd5bf77f97c7d53f67fb8776563be98d574b2ae98a37302afd790f8fd665e6e790bd43b8c831cb75f0beb8639b0f0be39b1f0c30dd7c27a63308b949c3e8d8fc772b76e73d97ac85c6ac72dd3ca7ae1ef92fed930c374f2be98cd772cc611847e4e77defa170cce3d9919edae0905409b482aacdf002a336500a24e0d9958eda63191baa721a9750e06ec8cf7d6fee930f6497eecac77d38152ea1c86b5d4b812dd7c2fadf1cdc79618e6e7caf86ebe13d3815aea5c86b5d47812dd3ca7adf0f54fd8fee197aa7ee7f2f86e9e57d38156ea5c86b5d4b81b3233db5be7eadfbbfcc31f54fd9fedfb32b1db4e056ba972cfdd919efadd1cd878618e6c7c2edd958efa72cf146e553832dd7c2fadddf261ed92e86ebe13d382a85c2af21337541e0cb74f29eb6905409b482aace1801519b2805126d0dd3cafa7054bb8c721a48978c83c0d9919edadbba4c7d925b66563b69c05816f08039108efbb2a3839c9984efafe31e726603be9f9e0e545c27b791c9db7443c1242e6cfd23fae360ae64fd23f870661ba0efff00c25fffda000c03010002000300000010f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cfef73fff00c7ff00f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf27f389dfff00fbdb4fcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf1fadff00ff00ff00ff00ff00b14f3cf3cf3cf3cf3cf3cf3cf3cf3cf3cde8ff00ff00ff00ff00ff00ff00feef3cf3cf3cf3cf3cf3cf3cf3cf3cf2cf14ff00f0bcff00ff00ff00ff00fdfcf3cf3cf3cf3cf3cf3cf3cf3cf2be3feedf7ee77fff00ff00ff00fcf3cf3cf3cf3cf3cf3cf3cf3cf34acd3fdf7df4ef9df7ff003cf3cf3cf3cf3cf3cf3cf3cf3cf1db7df7df7df7df7df5dabcf3cf3cf3cf3cf3cf3cf3cf3cf3ff0075f7df7df7df7de7dffcf3cf3cf3cf3cf3cf3cf3cf3cf1ee5df7df7df7df7db75bfcf3cf3cf3cf3cf3cf3cf3cf3cf3f515f7df7df7df7da7ff003cf3cf3cf3cf3cf3cf3cf3cf3cf175c9f7df7df7df7d97fe3cf3cf3cf3cf3cf3cf3cf3cf3cefc5ff00f7df7df7df7dff00ff00ff00f3cf3cf3cf3cf3cf3cf3cf3cbe8fff00b53f7df7d8ddff00ff00dff3cf3cf3cf3cf3cf3cf3cf3cea8fff00ff00df79d7df7fff00ff00d7f3cf3cf3cf3cf3cf3cf3cf3cb28fff00ff001f7df7dd7fff00ff00dcf3cf3cf3cf3cf3cf3cf3cf3cf2bff87afe3df747fef3ff00fcf3cf3cf3cf3cf3cf3cf3cf389fc7addffbb8d1effbd9cbd8f3cf3cf3cf3cf3cf3cf3cfe5ebc34dcbff00eb7fff00f2f7df7d377f3cf3cf3cf3cf3cf3c1be97df7db9ff0076fb5bdef7df7df4af3cf3cf3cf3cf3cf3bf0df7df7dfc83d6a8f13ff7df7df7f5fcf3cf3cf3cf3cf3cabdefff007df3efbcf3efbcf7dbd7f7df7cf3cf3cf3cf3cf2ea3d87ff007df7ef95a7efbdf7dfd1f7dffcf3cf3cf3cf3cf3eb7dad5f7df7eebdf76fbdf7da57f7dffcf3cf3cf3cf3cf3ef7d8f5f7df7fbbdf5effdf7de53f7dffcf3cf3cf3cf3cf3ef7d07df7df7cebdf76f3df7df41f7dffcf3cf3cf3cf3cf3ef7d97bf7df7dbbdf5ef7df7ddc9f7dffcf3cf3cf3cf3cf3ef7ded3f7df7d5bdf6af7df7d8f7f7dffcf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cf3cffc40027110100020005030402030000000000000001001110202130314041615171b1c1609181a1f1ffda0008010301013f10fc311513d740f82504a18bf69eba22a7a877e209a30a958d4214c75e3a6475001440bd8014c6a3a660bdaf72e92a4c0317541bcf62746755863d8301a81731d47a31a30c0a728a4be40e83d1de16dbbc6f469c6ebc74634cb6dde52de8f408434ec9b7016fa30a210d9b268c12cae882dc9467b320a53a1d43225ca32d902b21a7d08b30de0d2e84498f11af652fd2ef21e89180171a6f06146dce3469ce1a6f2402f11d3d086f4b67a2bda2b93153588aac822fbc11e62aadc5db505389c07edac0ad69df502d8da4e322a6f215e57e3cc6bca7c78c8adbc8da5e208966edcd332b2f03056b286f3e5fafe250ce3c3f5fcc7054982a2f350db72c9cef4ac08731acee204e040230e675c1e959e89db5a0cef5ac7da6bfdebf73da6bfd6bf58bd6b3ad46df6e754de017a4f18813ce2244ad3056de7eedbed867565cf26a7ce3e0d5f98a8bd8eedbed8677a54f62dbfd63ee5a7fa8f4ad8eedbed8677ad4bbd29f298f994f858f5ad8eedbed86754dcabd621faff71bbd229fbff22b6f63bb6fb61b159ea2fd7d6379ea0fd7decf77e0dfffc400231101000201030501010101000000000000010011102021c130314041516171a160ffda0008010201013f10ff008c016cf9a3df32ee5a40fb33e6802cf20cfec576e2e5e6e32b218fdf180dc555b16ba08ac85678ccb5d2fe178972e172efda0deba17c37b0473e93029da05efa9ec9e1adc8e0a748a76829fc4fe30f74f0fb5f4ea178657dbc3b5efd5b595e1d8dea2bca42f86ad47bc34f44db8547c35b630d9d1346069bf0968d143aec742b07c154b425ca34d902b43b3e0aa71d1e9a7db4bb1e0a97b67bc3e9df5ceda1f8270f6c3151b8f77167d4ff0099b3ea3fdc6e3d98c564f7f81570a8aa3fd9db2dfdde76454dd7e6405bb46a3d7a8d47af70053b6775fb11b12779a7f368dc559fec4ad9eb22a2136eee8b120f790d482331ee509a01b36622a7bf57ea0eab82254502d8bf945fca089640b9506adb1dcea50c056aaaff00625ca2531517a8a03dca05102a5d7f9aee7a6b1fc19239baff003360960fdcd57fb9239a0fd74f839c91cd899563150e684c91ed9e6e3a7c1cc704745892c1f99b07e4a13411cf371d3e0e63834d57fb2a59b84baff341a39b8e9f0731c11efa2ebfc9503f73723f6557fba08e79b8e9f0731c11d1624dcc9b90a13411cf371d3e0e63823a762f8cee1f5a48e79b8ff86fffc4002b100100010106050403010101000000000001112100103141516120307181a15091b1c140d1f0e1f180ffda0008010100013f10ff00c372e37fcc50ef64c88653bc3f7655a9b27e58f9b79d85f765e50dd9b2f286cc5bc6c2fbb3a54593f2c7cd8882338de5fbb2c9bfe668f6f555458f3b16ecbe6caa0dac137717bf2d5583611b389dad504e93516ecfe7d44c62caa02ccbf08e0fd479f8e1c564e85bfdab2f4742cae29ded2da5d6c0e05dedab3adbfcab64a3a34b22ec098bf71e7e2c63565523e9c143dfae4066da5094d0686eeaf050bb05a94b06872f389346c724b6aa9b8d1b050f7eb44c9f4c15720322cd6654d135776f00aa02cd328d59bcf028906b1a9b968b539e67a5a3e67469fa4fecaf16482d595321f82c5854968d83d1c1ecebe94ad0a76311fc776f04480b3cf80c0fc361a16ab5ff00221dcdfd25a587ecb3eecbdefa954797f11e0c5eff003ecc3dbd2297c7dcc5e25be98681c55d84ed197760b3e7c40c7a36f8f8e754ebdc30797a3a7a514b7583e1f7be65c8a1c212c18d9a988b5865d9f2d808011a239d9c7b70371b7c7c73651504ce6a18ede1e8f5c291f6807c8dd2c31687142545131757d7bf02c64d703f5be2d8917821e66984f3a5fb7a3c8ccb2bd55bba409e066c10095ed602c55c63ece987142f1d0e839598dc1c07e9fea5a8b084613b7299d4097719f46ff81417f41d2c9425a23674a3738beec593333fe71a1e6d346b12bd479318f658874712cfa8b43f53e5b26c7214df662d25143310f72c8423b859231e264597dcc3e8ba9245d657b96d5fc811f41ea01f8f45dee3ee07dd89c4b8505e8586d40769fdfe39124515de360508ab550dcc6cab65ec8bebd164f920526a327d3f968e724c209597ccbefe8aede297f2dcbc41f4576f149f96e5e207a2a32451612310ff0065c15076fc3509db8159102b499083a4fa2e81fbe7fc2c6a21c2a47471b2c053a42e1631c46b48531edf8658388630a18f7b892288ef3b24a451a2a6ee36377227593e9f45feb383f772a3b374eea91e83f679fc38cdab3e83f6f8e05ffbd17d7a2ec70f603eae741a174f28057570f2077fc39e520750c7cafb70316c48f69fb7a2e94b17495ce56c17296a844c9b4434d0190a27bfe0c434d0b9aa07bd9cb512ae6f01e2857a47d17fe9d8dca7af7d11314c8e5dcf8fc1aa26099bcbb1f3c2e6621ec7d13fe0505ea5776f740b018899d864874c6ae8e3cf92435c67aba18d9b42d462ae7c4c8b2fb987d0f5248bacaf529df827cff82332c20cd039a20c9232b4f9ff000666f188fa0f500fc7a1ef71f703eee509db8a7d2ea31568fb2c2f56512272c5eaca200b4da51460ad5f472156cbd917d7a1ff001d52fab942ecf1d7126255ebfa59024c392812e16aa04a67dffa725197f73e864038fb63fc2e51d1e43b92c5b1d38f7874b3b979479b27b3fa9f4383fc8c1fbb9c3dd3958e54b2b38eb611c1b2862d859cf4b6194398ee5bdc8fd3d0e4ff005127eae741bfe5a48d3c49e86d03f7cff85ca8eef13cdd814ada0e9ab88df6f8f9b4946ac4d393241a3035b41475705be9dffed92eec0a13906ee44eb27d3e87fd6707eee5476e1ab68fe0d5dad4e51fc0a1b5c822351b34a63c36e3695c38ef60000a05d46d1fc1a9b5abca283fe0edc6bff7a2faf43d8e1ec07d5ce8343820a3ab805f46ff00f6c13760501c0a4246ca16193af0881866e9612101c073760523683e6ae217d9e7e7898b6247b4fdbd0d6308a5c495a48675a0b2f4ec0b6203bd95716ecd60baa517dc78942c7274b29084bc484ad840c7375e2a5812745a0fba5c298296f040ad0924686d182f785a3a068e047d04c234c005b232554bd4c3abed65d46a12af111d95d3b9f363872127114a61c37b2228d12c0a8155b14ae3c76e270e025b5478053bdf3c4460128846d849a081bc541b90ecd8a53ccc0fe9db2fce6b880ed307cb95aa85a5ff00f7777c7019241bd8544dcd2d8427416c5177b2568506b50f16567ccd8e9c7051a3135b4106ac0d38eb3e66e74b4de9149a547c72151f75723b993a257b52c628d8defb53473eb21f96c564363261f6e56c28503a00c8bc114019b6c60775914a575782456241ba9e0b61444612c64b0d06fc54a2aa557cbabc1d4b56caa954f2e8f2747885863a0decaaaacada056641b29e01c95c9448f50198ff0056cb2e39b3a3dcd1cfac87e48e265f905aa16edfee5c5ff0be527435b4f14191c722b320d94f21b392c741b58441191e078a32af96c79b3e502d2a716c3d48b428c1b1c5181781b3e381405580b2b0c341b5a056241ba9e49cb91cc74a671d4c475da6c705e1cc7e1dbf25f0cf61c5c7b38f734bdcf60d6ccd6bf1c89bd2a834a879b959f3371a5e8eb0506394376d3c0780c3286c5f1c05aac3396cd93c60aac7396e5f59f3361a5d37a0526b51f3cc3b9333adde8a57a8ebf918d008eac8eec1ded205fd52b370224059916191c99bd0a835a878b8e1c2496cc031346c0c902aada62a30965887dc2c4da2423937936a90066d882a90867897dd6c0492aa25b200c0d5b387292dd37a4526951f1cc3a509320c8da1303b94e476113b7e3b470823b63d566f561b7e52456241ba9e0b7d6bc9e8eb6925a7119b743f8387c1ef5ef7c3f9397c1ef5ed7412d789c9b56bc9eaeb7c0acc83653c039ad2f8856b840d841fc739ccfb6d2f2bdae143009b322c566f475d8581d771c722b320d94f21e1aa789e25eaa581e270a056241ba9e49c6a6a990b09aae638995eb7f248fc70f21205d251e2e8439b2df37da2edcc78e6f4aa0d2a1e7855d24f9e7ddf5d20f9e7d70cde8149ad47cf1b631ba6fb470cc183dd02bf8ee8e28fbb74c9a22f8350cdd33d071cde8541ad43c70aacc888ec307c5f56600576587e7866f48a4d2a3e38d10d45d26819e1893119fc9727557a92d0bba818e39158906ea782f0163c4ba166c789756f6c388752c78710e8f040acc83653c038e4d0317282d4fce6ab7b9d88b8c6e4f22456641b29e437d798411dd20f9e1af32a2bb843f17c0ac483753c939067621b9c6e4fa0f93751d1e44de9541a543cdeae90fcf3eb86bb4af797ddf37a0526b51f3c855d1bbc9f41f26ef1f9137a1506b50f17ab962789c2ae581e25e9bd22934a8f8e43c7bbc9f4131fce5739e4322b120dd4f05bea9e2789c2aa581e25e8159906ca780721c5c99fe72f41313d4b9cc7479322b320d94f21baba49f3cfbe1ae907cf3eae8158906ea792725c4756e333d0f41addabbe6b9337a5506950f372acc888ec307c70d598015d961f9ba6f40a4d6a3e792f9abab76bd0645d19bb6134e4cde8541ad43c5858f12e859b1e25d5e16c388752c78710e8da6f48a4d2a3e392d8452e817567d0664cc8b2428e258511312c466093c89158906ea782dabcc208ee907cf1d799515dc21f8b40acc83653c03904e601365555c5b04a062da24c88f429e72aae99bc4a9d3938e07cd89f25c78607cdcbf21c9889c5abd2e8e72abd0eb46355da499f4e4e1e013d8f3c663c013dcf3c934932bab4e357fe12ffd9, 'IT', 'bernzorbilloX@gmailcom', '09847244832', 'Bernz', '$2y$10$fOok04dpPkoYep/bjwij2.OdRYOAA9XeL6JycDfAcXRXWZzBbWWYq', 'employee', NULL, 0, 'Admin', '2025-07-05 12:30:52', 'read', 2, '2025-07-23 16:42:09', 'active', NULL, NULL, NULL, NULL, '2025-07-25 00:00:00', '2025-07-25 00:00:00', 'emp_688124e1c5c6a8.21366656.jpg'),
(18, 'Crixiann', 'Dacles', NULL, 'IT', 'yanyan12ros@gmail.com', '09085881051', 'Crixiann', '$2y$10$IcfRWDmCWC7EhrMopKvm6uTE5/8Cy1xJP4CvG4.MZ/O8ZHN8Dm2d2', 'employee', NULL, 0, 'Admin', '2025-07-24 01:11:19', 'read', 0, NULL, 'active', NULL, NULL, '2025-07-27', '2025-07-28', NULL, NULL, 'emp_68812572323026.03984921.jpg'),
(20, 'Cedrick', 'Bermejo', NULL, 'It', 'christiandacles11@gmail.com', '09936328606', 'Cedrick', '$2y$10$xbZxEjolu5zAb05m1zb2juMFvppBeN0N5B0Dl2GNVJFIipw/X3V3G', 'employee', NULL, 1, 'Admin', '2025-07-24 14:00:29', 'read', 0, NULL, 'active', NULL, NULL, '2025-07-26', '2025-07-26', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_platform_usage`
--

CREATE TABLE `user_platform_usage` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `platform_name` varchar(50) NOT NULL,
  `device_info` varchar(200) DEFAULT NULL,
  `last_active` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `event_logs`
--
ALTER TABLE `event_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `geo_logs`
--
ALTER TABLE `geo_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `login_history`
--
ALTER TABLE `login_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `login_history2`
--
ALTER TABLE `login_history2`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `performance`
--
ALTER TABLE `performance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `performance_reports`
--
ALTER TABLE `performance_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `platform_usage`
--
ALTER TABLE `platform_usage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `platform_name` (`platform_name`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `manager_id` (`manager_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `assigned_by` (`assigned_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_platform_usage`
--
ALTER TABLE `user_platform_usage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_platform` (`platform_name`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_last_active` (`last_active`),
  ADD KEY `idx_user_platform` (`user_id`,`platform_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT for table `event_logs`
--
ALTER TABLE `event_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=174;

--
-- AUTO_INCREMENT for table `geo_logs`
--
ALTER TABLE `geo_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `login_history`
--
ALTER TABLE `login_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_history2`
--
ALTER TABLE `login_history2`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `performance`
--
ALTER TABLE `performance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `performance_reports`
--
ALTER TABLE `performance_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `platform_usage`
--
ALTER TABLE `platform_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `system_logs`
--
ALTER TABLE `system_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=433;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `user_platform_usage`
--
ALTER TABLE `user_platform_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `leaves`
--
ALTER TABLE `leaves`
  ADD CONSTRAINT `leaves_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `login_history`
--
ALTER TABLE `login_history`
  ADD CONSTRAINT `login_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `login_history2`
--
ALTER TABLE `login_history2`
  ADD CONSTRAINT `login_history2_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `performance`
--
ALTER TABLE `performance`
  ADD CONSTRAINT `performance_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `performance_reports`
--
ALTER TABLE `performance_reports`
  ADD CONSTRAINT `performance_reports_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`manager_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
