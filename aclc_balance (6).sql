-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 05, 2026 at 10:34 AM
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
-- Database: `aclc_balance`
--

-- --------------------------------------------------------

--
-- Table structure for table `balance_transactions`
--

CREATE TABLE `balance_transactions` (
  `id` int(11) NOT NULL,
  `transaction_date` date NOT NULL DEFAULT curdate(),
  `type` enum('cash','bank transfer') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `category` varchar(100) DEFAULT 'Tuition Payment',
  `description` varchar(100) NOT NULL DEFAULT 'full payment',
  `student_id` int(11) NOT NULL,
  `processed_by` int(11) DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `semester` enum('1st Semester','2nd Semester') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `balance_transactions`
--

INSERT INTO `balance_transactions` (`id`, `transaction_date`, `type`, `amount`, `category`, `description`, `student_id`, `processed_by`, `school_year`, `semester`, `created_at`) VALUES
(1, '2024-08-01', 'bank transfer', 15000.00, 'Tuition Payment', 'full payment', 1, 1, '2024-2025', '1st Semester', '2026-03-29 15:58:35'),
(2, '2024-08-05', 'cash', 5000.00, 'Tuition Payment', 'installment', 1, 1, '2024-2025', '1st Semester', '2026-03-29 15:58:35'),
(3, '2024-08-15', 'cash', 8000.00, 'Tuition Payment', 'installment', 1, 1, '2024-2025', '1st Semester', '2026-03-29 15:58:35'),
(4, '2024-08-01', 'bank transfer', 15000.00, 'Tuition Payment', 'full payment', 2, 1, '2024-2025', '1st Semester', '2026-03-29 15:58:35'),
(5, '2024-08-10', 'cash', 10000.00, 'Tuition Payment', 'installment', 2, 1, '2024-2025', '1st Semester', '2026-03-29 15:58:35'),
(6, '2024-08-01', 'bank transfer', 12000.00, 'Tuition Payment', 'full payment', 3, 1, '2024-2025', '2nd Semester', '2026-03-29 15:58:35'),
(7, '2024-08-15', 'cash', 12000.00, 'Tuition Payment', 'full payment', 3, 1, '2024-2025', '2nd Semester', '2026-03-29 15:58:35'),
(10, '2026-04-04', '', 11000.00, 'Tuition Payment', 'cash', 1, 1, '2024-2025', '1st Semester', '2026-04-04 12:06:27'),
(25, '2026-04-05', 'cash', 27000.00, 'Tuition Payment', 'installment', 4, 1, '2024-2025', '1st Semester', '2026-04-05 05:02:18'),
(26, '2026-04-05', '', -27000.00, '', '', 4, 1, '2024-2025', '1st Semester', '2026-04-05 05:02:31'),
(27, '2026-04-05', 'cash', 12000.00, 'Tuition Payment', 'installment', 4, 1, '2024-2025', '1st Semester', '2026-04-05 05:11:22'),
(28, '2026-04-05', 'cash', 2000.00, 'Tuition Payment', 'installment', 4, 1, '2024-2025', '1st Semester', '2026-04-05 05:29:35'),
(29, '2026-04-05', 'cash', 4960.00, 'Tuition Payment', 'installment', 4, 1, '2024-2025', '1st Semester', '2026-04-05 05:34:29');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_by` int(11) DEFAULT NULL,
  `sent_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `student_id`, `message`, `sent_by`, `sent_date`, `is_read`) VALUES
(1, 1, 'Your remaining tuition balance is ₱2,000.00 for 1st Semester 2024-2025. Please settle your payment by August 30, 2024.', 1, '2026-03-29 15:58:35', 0),
(2, 2, 'Your tuition payment of ₱10,000.00 has been received. Remaining balance: ₱5,000.00. Please complete your payment soon.', 1, '2026-03-29 15:58:35', 0),
(3, 1, 'Congratulations! You have received a ₱2,000.00 academic scholarship for this semester.', 1, '2026-03-29 15:58:35', 0),
(4, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:21:25', 0),
(5, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:24:22', 0),
(6, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:25:33', 0),
(7, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:27:51', 0),
(8, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:28:22', 0),
(9, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:29:19', 0),
(10, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:29:29', 0),
(11, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:29:55', 0),
(12, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:33:02', 0),
(13, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱1,500.00.\r\n\r\nPlease settle your remaining balance as soon as possible.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 03:37:30', 0),
(15, 3, 'Please pay the remaining balance', 1, '2026-04-05 04:11:23', 0),
(16, 4, 'Dear Carlo Ramos,\r\n\r\nYour current tuition balance is ₱8,040.00.\r\n\r\n⚠️ SURCHARGE REMINDER:\r\nPlease be informed that a monthly surcharge of ₱40 will be deducted from payment transactions to offset late fees and administrative costs.\r\n\r\nPlease settle your remaining balance as soon as possible to avoid accumulating surcharges.\r\n\r\nBest regards,\r\nACLC Administration', 1, '2026-04-05 05:37:05', 0),
(17, 4, 'Please pay', 1, '2026-04-05 05:52:11', 0),
(21, 4, 'pay', 1, '2026-04-05 05:56:56', 0),
(24, 4, 'pay', 1, '2026-04-05 05:59:07', 0),
(27, 4, 'pay', 1, '2026-04-05 06:02:24', 0),
(30, 4, 'Dear Carlo Ramos,\n\nYour current tuition balance is ₱18,960.00.\n\n⚠️ SURCHARGE REMINDER:\nPlease be informed that a monthly surcharge of ₱40 will be deducted from payment transactions to offset late fees.\n\nPlease settle your remaining balance as soon as possible to avoid accumulating surcharges.\n\nBest regards,\nACLC Administration', 1, '2026-04-05 06:06:51', 0),
(34, 4, 'Dear Carlo Ramos,\n\nYour current tuition balance is ₱8,040.00.\n\n⚠️ SURCHARGE REMINDER:\nPlease be informed that a monthly surcharge of ₱40 will be deducted from payment transactions to offset late fees.\n\nPlease settle your remaining balance as soon as possible to avoid accumulating surcharges.\n\nBest regards,\nACLC Administration', 1, '2026-04-05 07:15:21', 0);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `course` varchar(50) DEFAULT NULL,
  `year_level` enum('Grade 11','Grade 12','1st Year','2nd Year','3rd Year','4th Year') DEFAULT NULL,
  `tuition_fee` decimal(10,2) DEFAULT NULL,
  `semester` enum('1st Semester','2nd Semester') DEFAULT NULL,
  `school_year` varchar(20) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_id`, `full_name`, `course`, `year_level`, `tuition_fee`, `semester`, `school_year`, `contact_number`, `email`, `created_at`) VALUES
(1, '2024-001', 'Ana Garcia', 'BSEN', '1st Year', NULL, '1st Semester', '2024-2025', '09123456789', 'ana.garcia@aclc.edu.ph', '2026-03-29 15:58:34'),
(2, '2024-002', 'Miguel Reyes', 'BSIS', '1st Year', NULL, '1st Semester', '2024-2025', '09198765432', 'miguel.reyes@aclc.edu.ph', '2026-03-29 15:58:34'),
(3, '2023-045', 'Sofia Cruz', 'BSEN', '2nd Year', NULL, '2nd Semester', '2024-2025', '09234567890', 'sofia.cruz@aclc.edu.ph', '2026-03-29 15:58:34'),
(4, 'STUD878415836', 'Carlo Ramos', 'BSIS', '4th Year', NULL, '1st Semester', '2024-2025', '', 'demoncarl16@gmail.com', '2026-04-04 11:58:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','teacher','staff','student') DEFAULT 'student',
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `full_name`, `email`, `created_at`) VALUES
(1, 'admin', 'admin123', 'admin', 'System Administrator', 'admin@aclc.edu.ph', '2026-03-29 15:58:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `balance_transactions`
--
ALTER TABLE `balance_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_student_transaction` (`student_id`),
  ADD KEY `idx_transaction_date` (`transaction_date`),
  ADD KEY `processed_by` (`processed_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `sent_by` (`sent_by`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `balance_transactions`
--
ALTER TABLE `balance_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `balance_transactions`
--
ALTER TABLE `balance_transactions`
  ADD CONSTRAINT `balance_transactions_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `balance_transactions_ibfk_2` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`sent_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
