-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 26, 2026 at 04:01 PM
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
-- Database: `register`
--

-- --------------------------------------------------------

--
-- Table structure for table `central_sector_eligibility`
--

CREATE TABLE `central_sector_eligibility` (
  `id` int(11) NOT NULL,
  `marks` int(11) NOT NULL,
  `eligibility_status` varchar(100) DEFAULT NULL,
  `required_documents` text DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `central_sector_eligibility`
--

INSERT INTO `central_sector_eligibility` (`id`, `marks`, `eligibility_status`, `required_documents`, `submission_date`) VALUES
(1, 555, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-04 08:40:05'),
(2, 435, 'Not Eligible', '', '2025-04-04 08:40:11'),
(3, 455, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 14:54:42'),
(4, 400, 'Not Eligible', '', '2025-04-06 14:54:51'),
(5, 567, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 14:56:41'),
(6, 451, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 15:18:12'),
(7, 578, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 16:12:23'),
(8, 555, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 16:16:20'),
(9, 523, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-06 17:44:10'),
(10, 600, 'Eligible for Central Sector Scheme Scholarship', 'Mark Sheet, Transfer Certificate, Bank Passbook, Income Certificate', '2025-04-07 03:23:19');

-- --------------------------------------------------------

--
-- Table structure for table `eligibility`
--

CREATE TABLE `eligibility` (
  `id` int(11) NOT NULL,
  `community` varchar(50) DEFAULT NULL,
  `annual_income` int(11) DEFAULT NULL,
  `gov_job` enum('Yes','No') DEFAULT NULL,
  `eligibility_status` varchar(100) DEFAULT NULL,
  `required_documents` text DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `eligibility`
--

INSERT INTO `eligibility` (`id`, `community`, `annual_income`, `gov_job`, `eligibility_status`, `required_documents`, `submission_date`) VALUES
(1, 'SC', 200000, 'No', 'Eligible for SC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook', '2025-04-04 08:28:03'),
(2, 'BC', 200000, 'No', 'Eligible for BC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate', '2025-04-04 08:28:44'),
(3, 'SC', 72000, 'No', 'Eligible for SC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook', '2025-04-06 14:50:22'),
(4, 'BC', 200000, 'No', 'Eligible for BC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate', '2025-04-06 15:01:34'),
(5, 'MBC', 200000, 'Yes', 'Eligible for MBC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, School ID', '2025-04-06 15:01:40'),
(6, 'MBC', 400000, 'Yes', 'Not Eligible', '', '2025-04-06 15:17:02'),
(7, 'BC', 200000, 'No', 'Eligible for BC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate', '2025-04-06 16:08:22'),
(8, 'BC', 400000, 'Yes', 'Not Eligible', '', '2025-04-06 16:15:40'),
(9, 'SC', 500000, 'Yes', 'Not Eligible', '', '2025-04-06 17:43:33'),
(10, 'SC', 470000, 'Yes', 'Not Eligible', '', '2025-04-07 03:22:13'),
(11, 'BC', 300000, 'No', 'Eligible for BC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate', '2025-04-07 04:45:21'),
(12, 'BC', 300000, 'No', 'Eligible for BC Scholarship', 'Community Certificate, Income Certificate, Bank Passbook, Domicile Certificate', '2025-04-07 04:45:56'),
(13, 'BC', 400000, 'No', 'Not Eligible', '', '2025-04-07 04:46:01');

-- --------------------------------------------------------

--
-- Table structure for table `ex_serviceman_scholarship`
--

CREATE TABLE `ex_serviceman_scholarship` (
  `id` int(11) NOT NULL,
  `service_force` varchar(50) NOT NULL,
  `eligibility_status` varchar(100) DEFAULT NULL,
  `required_documents` text DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ex_serviceman_scholarship`
--

INSERT INTO `ex_serviceman_scholarship` (`id`, `service_force`, `eligibility_status`, `required_documents`, `submission_date`) VALUES
(1, 'Navy', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-04 08:30:31'),
(2, 'None', 'Not Eligible', '', '2025-04-04 08:30:35'),
(3, 'Navy', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-06 14:54:13'),
(4, 'None', 'Not Eligible', '', '2025-04-06 14:54:17'),
(5, 'Air Force', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-06 14:54:22'),
(6, 'Air Force', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-06 15:01:14'),
(7, 'None', 'Not Eligible', '', '2025-04-06 15:17:53'),
(8, 'Navy', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-06 15:50:55'),
(9, 'None', 'Not Eligible', '', '2025-04-06 15:56:45'),
(10, 'None', 'Not Eligible', '', '2025-04-06 16:16:08'),
(11, 'None', 'Not Eligible', '', '2025-04-06 17:43:58'),
(12, 'Navy', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-07 03:23:04'),
(13, 'Army', 'Eligible for Ex-Serviceman Scholarship', 'Service Certificate, Discharge Book, Bank Passbook', '2025-04-07 04:51:54');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `message`, `submitted_at`) VALUES
(2, 'anitha', 'ani10@gmail.com', 'i need application form for pudhumai penn scholarship', '2025-04-04 08:44:18'),
(3, 'Reshmitha', 'reshmitha10@gmail.com', 'i like your service. only one query pls add more links.', '2025-04-06 15:21:10'),
(4, 'rithika', 'rithika17@gmail.com', 'form for sc scholarship', '2025-04-06 17:45:02');

-- --------------------------------------------------------

--
-- Table structure for table `form`
--

CREATE TABLE `form` (
  `id` int(11) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `form`
--

INSERT INTO `form` (`id`, `fname`, `lname`, `email`, `pass`, `created_at`) VALUES
(1, 'anitha', 'suresh', 'ani10@gmail.com', 'ani@07', '2025-04-04 08:27:37'),
(2, 'merina', 'Rajivgandhi', 'merina19@gmail.com', 'merin@19', '2025-04-06 14:49:00'),
(3, 'Reshmitha', 'parthiban', 'reshmitha10@gmail.com', 'reshmith@10', '2025-04-06 15:15:32'),
(4, 'rithika', 'p', 'rithika17@gmail.com', 'rithik@17', '2025-04-06 17:42:52'),
(5, 'subasri', 'suresh', 'subasri1004@gmail.com', 'sub@10', '2025-04-07 04:43:25');

-- --------------------------------------------------------

--
-- Table structure for table `pudhumai_scholarship`
--

CREATE TABLE `pudhumai_scholarship` (
  `id` int(11) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `school_type` varchar(50) NOT NULL,
  `eligibility_status` varchar(100) DEFAULT NULL,
  `required_documents` text DEFAULT NULL,
  `submission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pudhumai_scholarship`
--

INSERT INTO `pudhumai_scholarship` (`id`, `gender`, `school_type`, `eligibility_status`, `required_documents`, `submission_date`) VALUES
(1, 'Female', 'Private', 'Not Eligible', '', '2025-04-04 08:29:51'),
(2, 'Female', 'Government', 'Eligible for Pudhumai Penn Scholarship', 'Community Certificate, Transfer Certificate, Bank Passbook', '2025-04-04 08:29:58'),
(3, 'Male', 'Government', 'Eligible for Tamil Pudhalvan Scholarship', 'Community Certificate, Transfer Certificate, Bank Passbook', '2025-04-04 08:30:01'),
(4, 'Female', 'Government', 'Eligible for Pudhumai Penn Scholarship', 'Community Certificate, Transfer Certificate, Bank Passbook', '2025-04-06 15:12:16'),
(5, 'Male', 'Private', 'Not Eligible', '', '2025-04-06 15:12:35'),
(6, 'Female', 'Private', 'Not Eligible', '', '2025-04-06 15:17:39'),
(7, 'Female', 'Private', 'Not Eligible', '', '2025-04-06 16:15:55'),
(8, 'Female', 'Private', 'Not Eligible', '', '2025-04-06 17:43:47'),
(9, 'Female', 'Private', 'Not Eligible', '', '2025-04-07 03:22:32'),
(10, 'Female', 'Private', 'Not Eligible', '', '2025-04-07 04:46:59'),
(11, 'Female', 'Government Aided', 'Eligible for Pudhumai Penn Scholarship', 'Community Certificate, Transfer Certificate, Bank Passbook', '2025-04-07 04:47:03'),
(12, 'Male', 'Government Aided', 'Eligible for Tamil Pudhalvan Scholarship', 'Community Certificate, Transfer Certificate, Bank Passbook', '2025-04-07 04:47:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `central_sector_eligibility`
--
ALTER TABLE `central_sector_eligibility`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `eligibility`
--
ALTER TABLE `eligibility`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ex_serviceman_scholarship`
--
ALTER TABLE `ex_serviceman_scholarship`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `form`
--
ALTER TABLE `form`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pudhumai_scholarship`
--
ALTER TABLE `pudhumai_scholarship`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `central_sector_eligibility`
--
ALTER TABLE `central_sector_eligibility`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `eligibility`
--
ALTER TABLE `eligibility`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `ex_serviceman_scholarship`
--
ALTER TABLE `ex_serviceman_scholarship`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `form`
--
ALTER TABLE `form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pudhumai_scholarship`
--
ALTER TABLE `pudhumai_scholarship`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
