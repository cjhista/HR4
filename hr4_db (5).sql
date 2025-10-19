-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Oct 16, 2025 at 10:18 AM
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
-- Database: `hr4_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `ref_id` int(11) DEFAULT NULL,
  `text` varchar(255) DEFAULT NULL,
  `status` enum('info','warning','success','danger') DEFAULT 'info',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `ref_id`, `text`, `status`, `created_at`) VALUES
(1, 1, 'New employee Juan Dela Cruz added', 'success', '2025-10-08 15:10:30'),
(2, 2, 'Maria Santos updated payroll info', 'info', '2025-10-08 15:10:30'),
(3, 3, 'Pedro Lopez marked as inactive', 'warning', '2025-10-08 15:10:30'),
(4, 3, 'Employee Pedro Lopez deleted (ID: 3)', 'warning', '2025-10-08 15:38:56'),
(5, 2, 'Employee Maria Santos deleted (ID: 2)', 'warning', '2025-10-08 15:38:57'),
(6, 1, 'Employee Juan Dela Cruz deleted (ID: 1)', 'warning', '2025-10-08 15:38:58'),
(7, 8, 'Employee soft deleted (ID: 8)', 'warning', '2025-10-08 15:41:47'),
(8, 8, 'Employee restored (ID: 8)', 'success', '2025-10-08 15:41:49'),
(12, 9, 'Employee permanently deleted (ID: 9)', 'danger', '2025-10-09 07:36:10'),
(13, 8, 'Employee cris hista deleted (ID: 8)', 'warning', '2025-10-09 07:36:22'),
(14, 8, 'Employee restored (ID: 8)', 'success', '2025-10-09 07:36:28'),
(15, 8, 'Employee cris hista deleted (ID: 8)', 'warning', '2025-10-09 08:14:30'),
(16, 8, 'Employee restored (ID: 8)', 'success', '2025-10-09 08:14:56'),
(17, 8, 'Employee cris hista deleted (ID: 8)', 'warning', '2025-10-15 11:41:42'),
(18, 8, 'Employee restored (ID: 8)', 'success', '2025-10-15 11:41:47');

-- --------------------------------------------------------

--
-- Table structure for table `captcha_attempts`
--

CREATE TABLE `captcha_attempts` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `attempts` int(11) DEFAULT 0,
  `last_attempt` timestamp NULL DEFAULT current_timestamp(),
  `locked_until` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`) VALUES
(2, 'Finance'),
(1, 'HR'),
(3, 'IT'),
(4, 'Operations');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `rating` decimal(3,1) DEFAULT 0.0,
  `nextReview` date DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `is_deleted` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `first_name`, `last_name`, `email`, `phone`, `department`, `position`, `salary`, `rating`, `nextReview`, `status`, `is_deleted`, `created_at`) VALUES
(4, 'sha', 'ny', 'histajames123@gmail.com', '919999234', 'Hotel Operations', 'Front Desk Manager', 20.00, 0.0, '2026-10-15', 'ACTIVE', 0, '2025-10-08 15:39:35'),
(5, 'cris', 'hista', 'hutaoqiqi72@gmail.com', '09058220064', 'Kitchen', 'Front Desk Manager', 20.00, 0.0, '2026-10-09', 'INACTIVE', 0, '2025-10-08 15:39:58'),
(6, 'bhell', 'bell', 'histajames123@gmail.com', '919999234', 'Housekeeping', 'Head Chef', 20.00, 0.0, '2026-10-15', 'ACTIVE', 0, '2025-10-08 15:40:21'),
(7, 'perea', 'dave', 'histajames12345@gmail.com', '234234234234', 'Restaurant', 'Housekeeping Supervisor', 20.00, 0.0, '2026-10-15', 'ACTIVE', 0, '2025-10-08 15:40:44'),
(8, 'cris', 'hista', 'histajames123@gmail.com', '919999234', 'Human Resources', 'HR Assistant', 20.00, 0.0, '2026-10-15', 'ACTIVE', 0, '2025-10-08 15:41:14');

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `status` enum('success','failed') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`id`, `user_id`, `ip_address`, `status`, `created_at`) VALUES
(1, 1, '127.0.0.1', 'success', '2025-10-08 15:10:31'),
(2, NULL, '127.0.0.1', 'failed', '2025-10-08 15:10:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','staff','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `two_factor_enabled` tinyint(1) DEFAULT 0,
  `otp_code` varchar(6) DEFAULT NULL,
  `otp_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `full_name`, `profile_image`, `password`, `role`, `created_at`, `two_factor_enabled`, `otp_code`, `otp_expires`) VALUES
(1, 'admin', 'christianjamesmabolochista@gmail.com', 'Admin1', NULL, '$2y$10$7MZ9q2jQ4ogdL1IcHvWtguHvhm52sOr5Zo5hZc4Da0mZzHFiRGW9W', 'admin', '2025-10-08 15:10:30', 1, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ref_id` (`ref_id`);

--
-- Indexes for table `captcha_attempts`
--
ALTER TABLE `captcha_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ip_address` (`ip_address`),
  ADD KEY `locked_until` (`locked_until`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `department_idx` (`department`),
  ADD KEY `status_idx` (`status`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_loginlogs_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `captcha_attempts`
--
ALTER TABLE `captcha_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD CONSTRAINT `fk_loginlogs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
