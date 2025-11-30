-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2025 at 06:53 PM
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
-- Database: `hr_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `check_in` datetime DEFAULT NULL,
  `check_out` datetime DEFAULT NULL,
  `status` enum('present','absent','leave') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `check_in`, `check_out`, `status`, `created_at`, `updated_at`) VALUES
(1, 3, '2025-11-30 17:43:40', '2025-11-30 17:43:44', 'present', '2025-11-30 11:43:40', '2025-11-30 11:43:44'),
(2, 4, '2025-11-30 17:45:09', NULL, 'present', '2025-11-30 11:45:09', '2025-11-30 11:45:09');

-- --------------------------------------------------------

--
-- Table structure for table `blood_group`
--

CREATE TABLE `blood_group` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blood_group` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blood_group`
--

INSERT INTO `blood_group` (`id`, `blood_group`, `created_at`, `updated_at`) VALUES
(1, 'A+', '2025-11-24 22:56:36', '2025-11-24 22:56:36'),
(2, 'A-', '2025-11-24 22:57:25', '2025-11-24 22:57:25'),
(3, 'B+', '2025-11-25 09:49:14', '2025-11-25 09:49:14'),
(4, 'B-', '2025-11-25 09:49:23', '2025-11-25 09:49:23'),
(5, 'AB+', '2025-11-25 09:49:28', '2025-11-25 09:49:28'),
(6, 'AB-', '2025-11-25 09:49:34', '2025-11-25 09:49:34'),
(7, 'O+', '2025-11-25 09:49:40', '2025-11-25 09:49:40'),
(8, 'O-', '2025-11-25 09:49:45', '2025-11-25 09:49:45');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Engineering', '2025-11-24 09:34:55', '2025-11-24 09:34:55'),
(2, 'Product Management', '2025-11-24 09:59:59', '2025-11-24 09:59:59'),
(3, 'Quality Assurance', '2025-11-24 10:06:14', '2025-11-24 10:06:14'),
(4, 'Design', '2025-11-24 10:06:25', '2025-11-24 10:06:25'),
(5, 'Finance', '2025-11-24 10:06:35', '2025-11-24 10:06:35'),
(6, 'Sales', '2025-11-24 10:06:41', '2025-11-24 10:06:41'),
(7, 'Customer Support', '2025-11-24 10:06:48', '2025-11-24 10:06:48'),
(8, 'IT', '2025-11-24 10:06:53', '2025-11-24 10:06:53'),
(9, 'Data Science', '2025-11-24 10:06:59', '2025-11-24 10:06:59'),
(10, 'Marketing', '2025-11-24 10:07:04', '2025-11-24 10:07:04');

-- --------------------------------------------------------

--
-- Table structure for table `employee_status`
--

CREATE TABLE `employee_status` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `status_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_status`
--

INSERT INTO `employee_status` (`id`, `status_name`, `created_at`, `updated_at`) VALUES
(1, 'Active', '2025-11-25 00:04:47', '2025-11-25 00:04:47'),
(2, 'On Leave', '2025-11-25 10:28:01', '2025-11-25 10:28:01'),
(3, 'Resigned', '2025-11-25 10:28:08', '2025-11-25 10:28:08'),
(4, 'Terminated', '2025-11-25 10:28:16', '2025-11-25 10:28:16');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gender`
--

CREATE TABLE `gender` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `gender_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gender`
--

INSERT INTO `gender` (`id`, `gender_name`, `created_at`, `updated_at`) VALUES
(1, 'Male', '2025-11-24 23:41:36', '2025-11-24 23:41:36');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_types`
--

CREATE TABLE `leave_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `leave_type` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_types`
--

INSERT INTO `leave_types` (`id`, `leave_type`, `created_at`, `updated_at`) VALUES
(1, 'Earned Leave', '2025-11-25 00:13:08', '2025-11-25 00:13:08'),
(3, 'Casual Leave', '2025-11-26 07:42:47', '2025-11-26 07:42:47'),
(4, 'Sick Leave', '2025-11-26 07:42:54', '2025-11-26 07:42:54'),
(5, 'Maternity Leave', '2025-11-26 07:43:00', '2025-11-26 07:43:00'),
(6, 'Paternity Leave', '2025-11-26 07:43:06', '2025-11-26 07:43:06'),
(7, 'Compensatory Leave', '2025-11-26 07:43:13', '2025-11-26 07:43:13'),
(8, 'Marriage Leave', '2025-11-26 07:43:19', '2025-11-26 07:43:19'),
(9, 'Leave Without Pay', '2025-11-26 07:43:25', '2025-11-26 07:43:25');

-- --------------------------------------------------------

--
-- Table structure for table `meetings`
--

CREATE TABLE `meetings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `hr_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `room_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_22_164959_create_meetings_table', 1),
(5, '2025_11_23_124341_create_personal_access_tokens_table', 1),
(6, '2025_11_23_142412_create_role_table', 2),
(7, '2025_11_24_145548_create_position_table', 3),
(8, '2025_11_25_035328_create_postion_table', 4),
(9, '2025_11_25_043903_create_blood_group_table', 5),
(10, '2025_11_25_045929_create_gender_table', 6),
(11, '2025_11_25_054659_create_employee_status_table', 7),
(12, '2025_11_25_060618_create_leave_types_table', 8),
(13, '2025_11_25_062724_create_salary_range_table', 9),
(14, '2025_11_30_153656_create_attendance_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `position`
--

CREATE TABLE `position` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `position_name` varchar(255) NOT NULL,
  `depertment_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `position`
--

INSERT INTO `position` (`id`, `position_name`, `depertment_id`, `created_at`, `updated_at`) VALUES
(1, 'Chief Technology Officer', 1, '2025-11-24 22:22:27', '2025-11-24 22:22:27'),
(2, 'VP of Engineering', 1, '2025-11-24 22:27:04', '2025-11-24 22:27:04'),
(3, 'Director of Engineering', 1, '2025-11-25 09:06:34', '2025-11-25 09:06:34'),
(4, 'Engineering Manager', 1, '2025-11-25 09:09:44', '2025-11-25 09:09:44'),
(5, 'Team Lead', 1, '2025-11-25 09:09:53', '2025-11-25 09:09:53'),
(6, 'Senior Software Engineer', 1, '2025-11-25 09:10:03', '2025-11-25 09:10:03'),
(7, 'Software Developer', 1, '2025-11-25 09:10:12', '2025-11-25 09:10:12'),
(8, 'Junior Developer', 1, '2025-11-25 09:10:20', '2025-11-25 09:10:20'),
(9, 'Intern', 1, '2025-11-25 09:10:28', '2025-11-25 09:10:28'),
(10, 'Project Manager', 2, '2025-11-25 09:12:34', '2025-11-25 09:12:34'),
(11, 'Product Manager', 2, '2025-11-25 09:12:47', '2025-11-25 09:12:47'),
(12, 'Associate Product Manager', 2, '2025-11-25 09:12:56', '2025-11-25 09:12:56'),
(13, 'QA Manager', 3, '2025-11-25 09:13:09', '2025-11-25 09:13:09'),
(14, 'QA Engineer', 3, '2025-11-25 09:13:47', '2025-11-25 09:13:47'),
(15, 'QA Tester', 3, '2025-11-25 09:14:04', '2025-11-25 09:14:04');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', NULL, NULL),
(2, 'HR Manager', '2025-11-23 10:11:01', '2025-11-23 10:11:01'),
(3, 'Accountant', '2025-11-23 10:41:27', '2025-11-23 10:41:27'),
(4, 'Employee', '2025-11-23 10:46:41', '2025-11-23 10:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `salary_range`
--

CREATE TABLE `salary_range` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `department_id` int(11) NOT NULL,
  `position_id` int(11) NOT NULL,
  `starting_salary` decimal(10,2) NOT NULL,
  `ending_salary` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salary_range`
--

INSERT INTO `salary_range` (`id`, `department_id`, `position_id`, `starting_salary`, `ending_salary`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 50000.00, 150000.00, '2025-11-25 00:45:38', '2025-11-25 00:45:38'),
(3, 1, 2, 120000.00, 200000.00, '2025-11-26 10:22:49', '2025-11-26 10:22:49'),
(4, 1, 3, 100000.00, 180000.00, '2025-11-26 10:23:56', '2025-11-26 10:23:56'),
(5, 1, 4, 90000.00, 150000.00, '2025-11-26 10:25:25', '2025-11-26 10:25:25');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_name` varchar(255) DEFAULT NULL,
  `positions_id` bigint(20) UNSIGNED DEFAULT NULL,
  `departments_id` bigint(20) UNSIGNED DEFAULT NULL,
  `join_date` date DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `employee_address` varchar(255) DEFAULT NULL,
  `employee_contact` varchar(255) DEFAULT NULL,
  `blood_group` varchar(255) DEFAULT NULL,
  `employee_status_id` bigint(20) UNSIGNED DEFAULT 0,
  `current_salary` decimal(10,2) DEFAULT NULL,
  `employee_gender` varchar(255) DEFAULT NULL,
  `employee_role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `employee_name`, `positions_id`, `departments_id`, `join_date`, `date_of_birth`, `email`, `email_verified_at`, `employee_address`, `employee_contact`, `blood_group`, `employee_status_id`, `current_salary`, `employee_gender`, `employee_role_id`, `password`, `photo`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, 'Mohammad Rayhan', 1, 1, '2024-01-01', '2000-01-05', 'rayhan8171@gmail.com', NULL, '161. MN Goshal Road, Madanganj', '01705675623', '3', 0, 1500000.00, 'male', 1, '$2y$12$r.mwqPcwAXwWBOeQWyoiX.ERJ0ydREePJYm58V6VqFetPuuGbhbk6', 'user/GpyyA6WIZ33HuOa3h3jFyI4BFTglVQ9mijvNNAnA.png', NULL, '2025-11-30 07:29:17', '2025-11-30 07:29:17'),
(4, 'Rahat Ahmed', 2, 1, '2018-05-04', '1999-02-01', 'rahat@mail.com', NULL, 'Keraniganj', '0150000000', '1', 0, 129999.99, 'male', 2, '$2y$12$5KVhk45Euxe2S6B/R4GcBuF2HtFMw.etjixBYmftTilflGgVGFDvS', 'user/S2eKUEdjRwKbVuqXj7ClnRPdt3umzDzzAwdZYJ0j.jpg', NULL, '2025-11-30 08:20:48', '2025-11-30 08:20:48'),
(5, 'Ibrahim Sharif', 3, 1, '2025-11-23', '1978-01-25', 'ibrahim@gmail.com', NULL, 'Dhaka', '01751500000', '5', 0, 1200000.00, 'male', 4, '$2y$12$3OKxRs.SPRNg.4xmJPmW1usGoe4Wz2peRvebQNThS4MRouGk7eGo6', 'user/Ij5y2AgIzjT0hW3Av1cg6pXqkDmDpHd7zZaOVeZS.png', NULL, '2025-11-30 08:41:48', '2025-11-30 08:41:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blood_group`
--
ALTER TABLE `blood_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_status`
--
ALTER TABLE `employee_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `gender`
--
ALTER TABLE `gender`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_types`
--
ALTER TABLE `leave_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `meetings`
--
ALTER TABLE `meetings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `meetings_room_id_unique` (`room_id`),
  ADD KEY `meetings_hr_id_foreign` (`hr_id`),
  ADD KEY `meetings_employee_id_foreign` (`employee_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `position`
--
ALTER TABLE `position`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `salary_range`
--
ALTER TABLE `salary_range`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `blood_group`
--
ALTER TABLE `blood_group`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `employee_status`
--
ALTER TABLE `employee_status`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gender`
--
ALTER TABLE `gender`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_types`
--
ALTER TABLE `leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `meetings`
--
ALTER TABLE `meetings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `position`
--
ALTER TABLE `position`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `salary_range`
--
ALTER TABLE `salary_range`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `meetings`
--
ALTER TABLE `meetings`
  ADD CONSTRAINT `meetings_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `meetings_hr_id_foreign` FOREIGN KEY (`hr_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
