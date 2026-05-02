-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 15, 2026 at 05:49 AM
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
-- Database: `uthm_aduan_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(50) DEFAULT '?'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `icon`) VALUES
(1, 'Aduan ICT', 'Masalah Wi-Fi, sistem online, komputer, printer, aplikasi UTHM', '💻'),
(2, 'Aduan Kerosakan Fasiliti', 'Tandas rosak, kebocoran, kerusi/meja rosak, jalan rosak', '🏢'),
(3, 'Aduan Elektrik & Mekanikal', 'Lampu tak menyala, soket rosak, aircond rosak, lif bermasalah', '⚡'),
(4, 'Aduan Akademik', 'Isu jadual kelas, bilik kuliah, kemudahan pembelajaran', '🎓'),
(5, 'Aduan Perkhidmatan / Pentadbiran', 'Layanan staf, proses kaunter, kelewatan perkhidmatan', '📂'),
(6, 'Aduan Keselamatan & Kebajikan', 'Isu keselamatan kampus, kebersihan, keselesaan pelajar', '🛡️');

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` int(11) NOT NULL,
  `user_id` varchar(50) DEFAULT NULL,
  `category` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(20) DEFAULT 'New',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`id`, `user_id`, `category`, `description`, `status`, `created_at`) VALUES
(1, 'AA240547', 'Aduan ICT', 'Printer Rosak', 'Baru', '2026-01-14 18:18:13'),
(2, 'AA240547', 'Aduan Keselamatan & Kebajikan', 'Jalan Berlubang', 'Selesai', '2026-01-14 18:18:23'),
(3, 'AA240547', 'Aduan Elektrik & Mekanikal', 'Lampu Terbakar', 'Ditolak', '2026-01-14 18:18:34'),
(4, 'AA240888', 'Aduan ICT', 'Server Slow', 'Ditolak', '2026-01-14 18:52:00'),
(5, 'AA240888', 'Aduan Perkhidmatan / Pentadbiran', 'Dokumen Kewangan Salah', 'Baru', '2026-01-14 18:52:24'),
(6, 'AA240888', 'Aduan Elektrik & Mekanikal', 'Komputer di MPD2 tidak boleh dibuka', 'Baru', '2026-01-14 18:52:43'),
(7, 'AA240533', 'Aduan Kerosakan Fasiliti', 'Pintu di PBL3 tidak boleh dibuka', 'Selesai', '2026-01-14 18:54:22'),
(8, 'AA240533', 'Aduan Keselamatan & Kebajikan', 'Longkang di kafi kampus tersumbat', 'Baru', '2026-01-14 18:54:48'),
(9, 'AA240547', 'Aduan ICT', 'Lampu Tandas B406 Rosak', 'Proses', '2026-01-14 18:56:07'),
(11, 'AA240935', 'Aduan Kerosakan Fasiliti', 'Kerusi Patah', 'Ditolak', '2026-01-15 04:47:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `user_id` varchar(50) DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `role` varchar(10) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `user_id`, `full_name`, `password`, `created_at`, `role`) VALUES
(1, 'Owner', 'Owner', '4321', '2026-01-14 18:15:21', 'owner'),
(2, 'Admin', 'Admin', '1234', '2026-01-14 18:15:21', 'admin'),
(3, 'AA240547', 'Addam Mukhriez', 'addam01', '2026-01-14 18:17:22', 'user'),
(4, 'AA240888', 'Dannie Ezraff bin Badrul Hisam', '223344', '2026-01-14 18:27:33', 'user'),
(5, 'AA240555', 'Wan Haikal bin Ismail', '334455', '2026-01-14 18:28:37', 'user'),
(6, 'AA240533', 'Aazim', '1111', '2026-01-14 18:29:43', 'user'),
(7, 'AA240935', 'Adham Zariff', 'AA240935', '2026-01-15 04:46:52', 'user');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_User_Id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `FK_User_Id` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
