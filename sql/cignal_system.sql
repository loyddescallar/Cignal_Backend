-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 18, 2026 at 04:20 AM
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
-- Database: `cignal_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `prepaid_accounts`
--

CREATE TABLE `prepaid_accounts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `account_number` varchar(12) NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `current_plan_id` int(11) DEFAULT NULL,
  `last_transaction_id` int(11) DEFAULT NULL,
  `last_load_amount` decimal(10,2) DEFAULT 0.00,
  `last_load_date` datetime DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `status` enum('active','expired','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prepaid_accounts`
--

INSERT INTO `prepaid_accounts` (`id`, `user_id`, `account_number`, `account_name`, `current_plan_id`, `last_transaction_id`, `last_load_amount`, `last_load_date`, `expiry_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '88773322', 'Test Customer', 9, NULL, 1000.00, '2026-03-18 03:32:23', '2026-04-17 03:32:23', 'active', '2026-03-17 19:32:23', '2026-03-17 19:32:23');

-- --------------------------------------------------------

--
-- Table structure for table `prepaid_plans`
--

CREATE TABLE `prepaid_plans` (
  `id` int(11) NOT NULL,
  `plan_code` varchar(50) NOT NULL,
  `plan_name` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `validity_days` int(11) NOT NULL DEFAULT 30,
  `hd_channels` int(11) DEFAULT 0,
  `sd_channels` int(11) DEFAULT 0,
  `benefits_text` text DEFAULT NULL,
  `ai_note` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prepaid_plans`
--

INSERT INTO `prepaid_plans` (`id`, `plan_code`, `plan_name`, `amount`, `validity_days`, `hd_channels`, `sd_channels`, `benefits_text`, `ai_note`, `status`, `created_at`) VALUES
(1, 'REG100', 'Load 100', 100.00, 30, 2, 38, 'Entry regular load with basic channel access.', 'This is an entry-level 30-day prepaid load. It is best for customers who only need the basic regular viewing experience.', 'active', '2026-03-17 18:59:51'),
(2, 'REG175', 'Load 175', 175.00, 30, 4, 45, 'Adds more channels than Load 100, including a better starter HD lineup.', 'This package is a step above Load 100 and is better for customers who want more content variety with a modest upgrade.', 'active', '2026-03-17 18:59:51'),
(3, 'REG200', 'Load 200', 200.00, 30, 7, 62, 'Includes a stronger HD lineup than lower loads, with more entertainment and specialty viewing.', 'This is a good mid-entry package for customers who want noticeably more content and HD access without jumping to premium tiers.', 'active', '2026-03-17 18:59:51'),
(4, 'REG300', 'Load 300', 300.00, 30, 10, 70, 'Offers broader channel access than Load 200 and better value for more frequent viewers.', 'This package is better for households that watch more often and want a wider lineup than the lower prepaid tiers.', 'active', '2026-03-17 18:59:51'),
(5, 'REG450', 'Load 450', 450.00, 30, 14, 78, 'Higher-tier regular load with wider entertainment access and better overall channel coverage.', 'This package gives a stronger viewing experience for users who want more than the basic and mid-entry tiers.', 'active', '2026-03-17 18:59:51'),
(6, 'REG500', 'Load 500', 500.00, 30, 17, 82, 'Premium regular package with broader HD and entertainment coverage.', 'This package is a premium option for users who want a richer lineup and more HD access than lower prepaid loads.', 'active', '2026-03-17 18:59:51'),
(7, 'REG600', 'Load 600', 600.00, 30, 20, 86, 'High-tier regular load with expanded HD and premium viewing value.', 'This package is designed for heavier viewers who want more premium content and a stronger HD lineup.', 'active', '2026-03-17 18:59:51'),
(8, 'REG800', 'Load 800', 800.00, 30, 25, 91, 'High-value load with a much broader premium and HD lineup.', 'This package is close to the top tier and is ideal for customers who want a very wide viewing selection.', 'active', '2026-03-17 18:59:51'),
(9, 'REG1000', 'Load 1000', 1000.00, 30, 30, 95, 'Top-tier prepaid load with the broadest premium HD access, including stronger sports and movie lineup.', 'This is the highest regular prepaid package in your system. It is best for customers who want the broadest premium viewing experience, including premium HD sports and entertainment access such as NBA TV Philippines HD and other top-tier channels not available on lower loads.', 'active', '2026-03-17 18:59:51');

-- --------------------------------------------------------

--
-- Table structure for table `prepaid_transactions`
--

CREATE TABLE `prepaid_transactions` (
  `id` int(11) NOT NULL,
  `reference_no` varchar(50) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `account_number` varchar(12) NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `processed_by` varchar(100) NOT NULL,
  `transaction_date` datetime NOT NULL DEFAULT current_timestamp(),
  `validity_days` int(11) NOT NULL,
  `expiry_date` datetime NOT NULL,
  `status` enum('completed','pending','failed','cancelled') NOT NULL DEFAULT 'completed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `technician_requests`
--

CREATE TABLE `technician_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `accountNumber` varchar(50) NOT NULL,
  `contactName` varchar(100) NOT NULL,
  `contactPhone` varchar(30) NOT NULL,
  `issueDescription` text NOT NULL,
  `status` enum('Pending','Scheduled','Completed','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` varchar(100) NOT NULL,
  `subject` text NOT NULL,
  `status` enum('Open','In Progress','Resolved','Closed') DEFAULT 'Open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `user_id`, `category`, `subject`, `status`, `created_at`, `updated_at`) VALUES
(14, 2, 'Billing Concern', 'f', 'Open', '2025-12-16 07:06:55', NULL),
(15, 2, 'Technical Problem', 'ghheteertertr', 'Open', '2025-12-16 07:11:23', NULL),
(16, 2, 'Connection Issue', 'djfsjkf', 'Open', '2025-12-16 07:44:44', NULL),
(17, 2, 'Billing Concern', 'walang pambayad', 'Open', '2025-12-16 08:00:09', NULL),
(18, 2, 'Technician Request', 'sumabit \'yung ibon sa cable', 'Resolved', '2025-12-16 08:12:26', '2025-12-16 08:29:13'),
(19, 2, 'Technical Problem', 'ffff', 'Resolved', '2025-12-16 08:30:00', '2025-12-16 08:30:52');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_messages`
--

CREATE TABLE `ticket_messages` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_role` enum('user','admin') NOT NULL,
  `message` text DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `attachment_type` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticket_messages`
--

INSERT INTO `ticket_messages` (`id`, `ticket_id`, `sender_id`, `sender_role`, `message`, `attachment`, `attachment_type`, `created_at`) VALUES
(35, 16, 2, 'user', 'hellooo', NULL, NULL, '2025-12-16 07:44:59'),
(36, 17, 2, 'user', 'pautang pooo', NULL, NULL, '2025-12-16 08:02:59'),
(37, 18, 2, 'user', 'Technician Request Details:\n\nName: Trisha Macalindong\nAddress: Bagong Tubig, City of Calaca, Batangas\nPhone: 09660026266\nPreferred Date: 2025-12-18\nPreferred Time: 15:00\nReason: sumabit \'yung ibon sa cable\n', NULL, NULL, '2025-12-16 08:12:26'),
(38, 18, 1, 'admin', 'okiii', NULL, NULL, '2025-12-16 08:26:45'),
(39, 18, 2, 'user', 'hiiii pooo hihi', NULL, NULL, '2025-12-16 08:27:34');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `accountName` varchar(50) NOT NULL,
  `accountNumber` varchar(12) NOT NULL,
  `ccaNumber` varchar(20) NOT NULL,
  `address` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `accountName`, `accountNumber`, `ccaNumber`, `address`, `phone`, `role`, `created_at`) VALUES
(1, 'admin', 'admin', '0', 'HQ', '2147483647', 'admin', '2025-12-02 17:48:05'),
(2, 'loyd descallar', '88773322', '88773322', 'Balayan', '2147483647', 'user', '2025-12-02 18:16:44'),
(11, 'Jermar Julongbayan', '1111', '1111', 'balayan', '09755718056', 'user', '2026-03-17 15:50:48');

-- --------------------------------------------------------

--
-- Table structure for table `validation_logs`
--

CREATE TABLE `validation_logs` (
  `id` int(11) NOT NULL,
  `field` varchar(50) NOT NULL,
  `input_value` varchar(255) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `timestamp` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `validation_logs`
--

INSERT INTO `validation_logs` (`id`, `field`, `input_value`, `reason`, `timestamp`) VALUES
(1, 'accountName', 'aaaaa', 'Name pattern looks suspicious.', '2026-03-13 19:42:45'),
(2, 'accountNumber', '090000000', 'Account number has repeated digits.', '2026-03-13 19:42:45'),
(3, 'accountName', 'bbbbb', 'Name pattern looks suspicious.', '2026-03-13 19:43:26'),
(4, 'accountNumber', '091111111', 'Account number has repeated digits.', '2026-03-13 19:43:26'),
(5, 'phone', '09111111', 'Enter a valid PH cellphone number.', '2026-03-13 19:44:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `prepaid_accounts`
--
ALTER TABLE `prepaid_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_prepaid_account_number` (`account_number`),
  ADD KEY `idx_prepaid_user` (`user_id`),
  ADD KEY `idx_prepaid_plan` (`current_plan_id`);

--
-- Indexes for table `prepaid_plans`
--
ALTER TABLE `prepaid_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plan_code` (`plan_code`);

--
-- Indexes for table `prepaid_transactions`
--
ALTER TABLE `prepaid_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference_no` (`reference_no`),
  ADD KEY `idx_prepaid_tx_user` (`user_id`),
  ADD KEY `idx_prepaid_tx_plan` (`plan_id`),
  ADD KEY `idx_prepaid_tx_account` (`account_number`);

--
-- Indexes for table `technician_requests`
--
ALTER TABLE `technician_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tech_user` (`user_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_tickets_user` (`user_id`);

--
-- Indexes for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idx_users_accountNumber` (`accountNumber`),
  ADD UNIQUE KEY `idx_users_ccaNumber` (`ccaNumber`);

--
-- Indexes for table `validation_logs`
--
ALTER TABLE `validation_logs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `prepaid_accounts`
--
ALTER TABLE `prepaid_accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `prepaid_plans`
--
ALTER TABLE `prepaid_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `prepaid_transactions`
--
ALTER TABLE `prepaid_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `technician_requests`
--
ALTER TABLE `technician_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `validation_logs`
--
ALTER TABLE `validation_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `prepaid_accounts`
--
ALTER TABLE `prepaid_accounts`
  ADD CONSTRAINT `fk_prepaid_accounts_plan` FOREIGN KEY (`current_plan_id`) REFERENCES `prepaid_plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_prepaid_accounts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `prepaid_transactions`
--
ALTER TABLE `prepaid_transactions`
  ADD CONSTRAINT `fk_prepaid_transactions_plan` FOREIGN KEY (`plan_id`) REFERENCES `prepaid_plans` (`id`),
  ADD CONSTRAINT `fk_prepaid_transactions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `technician_requests`
--
ALTER TABLE `technician_requests`
  ADD CONSTRAINT `fk_tech_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ticket_messages`
--
ALTER TABLE `ticket_messages`
  ADD CONSTRAINT `ticket_messages_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ticket_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
