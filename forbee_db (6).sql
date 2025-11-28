-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2025 at 07:10 AM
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
-- Database: `forbee_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `deviden`
--

CREATE TABLE `deviden` (
  `deviden_id` bigint(11) UNSIGNED NOT NULL,
  `tanggal` date DEFAULT NULL,
  `nama_investor` varchar(100) NOT NULL,
  `no_mou` varchar(100) NOT NULL,
  `nominal_invest` varchar(100) NOT NULL,
  `nilai_deviden` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `deviden`
--

INSERT INTO `deviden` (`deviden_id`, `tanggal`, `nama_investor`, `no_mou`, `nominal_invest`, `nilai_deviden`, `status`, `created_at`, `updated_at`) VALUES
(1, '2025-11-01', 'Rifat', '001/MoU-FORBEE/IX/2025', '25000000', '3000000', 0, '2025-11-26 14:03:03', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hutang`
--

CREATE TABLE `hutang` (
  `hutang_id` bigint(11) UNSIGNED NOT NULL,
  `tanggal` date DEFAULT NULL,
  `nama_hutang` varchar(100) NOT NULL,
  `penerimaan` varchar(100) NOT NULL,
  `angsuran` varchar(100) NOT NULL,
  `tenor` varchar(100) NOT NULL,
  `total_hutang` varchar(100) NOT NULL,
  `sisa` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `hutang`
--

INSERT INTO `hutang` (`hutang_id`, `tanggal`, `nama_hutang`, `penerimaan`, `angsuran`, `tenor`, `total_hutang`, `sisa`, `status`, `created_at`, `updated_at`) VALUES
(1, '2025-11-01', 'Atomee', '5000000', '1027000', '4', '6162000', '4108000', 0, '2025-11-11 13:48:48', NULL),
(2, '2025-05-13', 'BAF', '10000000', '1954000', '4', '9770000', '7816000', 0, '2025-11-11 14:04:38', NULL),
(3, '2025-08-22', 'Shopee', '5000000', '1120000', '5', '6720000', '5600000', 0, '2025-11-11 15:48:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2023-03-26-160744', 'App\\Database\\Migrations\\Forbee', 'default', 'App', 1679848284, 1),
(4, '2023-04-07-072621', 'App\\Database\\Migrations\\Omzet', 'default', 'App', 1680852500, 2),
(5, '2023-04-07-082834', 'App\\Database\\Migrations\\Pelanggan', 'default', 'App', 1680859043, 3),
(6, '2023-04-08-110049', 'App\\Database\\Migrations\\Paket', 'default', 'App', 1680951760, 4),
(7, '2023-04-11-031946', 'App\\Database\\Migrations\\Hutang', 'default', 'App', 1681183531, 5),
(8, '2023-04-11-044754', 'App\\Database\\Migrations\\User', 'default', 'App', 1681564253, 6),
(9, '2023-04-21-171537', 'App\\Database\\Migrations\\Pelanggan', 'default', 'App', 1682097904, 7),
(10, '2025-10-31-060509', 'App\\Database\\Migrations\\AddStatusBayar', 'default', 'App', 1761890855, 8),
(11, '2025-11-11-041801', 'App\\Database\\Migrations\\AddStatusToPelanggan', 'default', 'App', 1762834726, 9),
(12, '2025-11-11-061309', 'App\\Database\\Migrations\\Hutang', 'default', 'App', 1762842121, 10),
(13, '2025-11-11-065706', 'App\\Database\\Migrations\\AddSisaToHutang', 'default', 'App', 1762849485, 11),
(14, '2025-11-11-090000', 'App\\Database\\Migrations\\UpdateHutangAndPengeluaran', 'default', 'App', 1762849485, 11),
(15, '2025-11-13-035547', 'App\\Database\\Migrations\\Tagihan', 'default', 'App', 1763006582, 12),
(16, '2025-11-26-042832', 'App\\Database\\Migrations\\Deviden', 'default', 'App', 1764131762, 13);

-- --------------------------------------------------------

--
-- Table structure for table `paket`
--

CREATE TABLE `paket` (
  `paket_id` bigint(20) UNSIGNED NOT NULL,
  `nama_paket` varchar(255) NOT NULL,
  `harga` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `paket`
--

INSERT INTO `paket` (`paket_id`, `nama_paket`, `harga`, `created_at`, `updated_at`) VALUES
(1, '10', '125000', '2023-04-08 11:04:51', '2023-04-09 06:57:25'),
(2, '4', '100000', '2023-04-09 02:45:26', '2023-04-09 02:45:26'),
(4, '10', '120000', '2023-04-14 12:07:17', '2023-04-14 12:07:17'),
(7, '4', '110000', NULL, NULL),
(9, '15', '150000', NULL, NULL),
(10, '20', '170000', NULL, NULL),
(11, '20', '175000', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `pelanggan_id` bigint(11) UNSIGNED NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `id_paket` bigint(11) UNSIGNED NOT NULL,
  `harga` varchar(100) NOT NULL,
  `ppoe` varchar(100) NOT NULL,
  `no_hp` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `status_bayar` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=Aktif, 0=Tidak Aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`pelanggan_id`, `nama_pelanggan`, `id_paket`, `harga`, `ppoe`, `no_hp`, `created_at`, `updated_at`, `status_bayar`, `status`) VALUES
(43, 'Wingko', 2, '100000', '7001', '-', '2025-11-03 15:49:24', NULL, 0, 1),
(44, 'Dianita', 2, '100000', '7002', '-', '2025-11-03 15:50:10', NULL, 0, 1),
(45, 'Bengkel', 2, '100000', '7003', '-', '2025-11-03 15:50:58', NULL, 0, 1),
(46, 'Farid', 2, '100000', '7004', '-', '2025-11-03 15:51:58', NULL, 0, 1),
(47, 'Liana', 2, '100000', '7005', '-', '2025-11-03 15:52:34', NULL, 0, 1),
(48, 'Aguspuri', 9, '150000', '7006', '-', '2025-11-03 15:57:19', NULL, 0, 1),
(49, 'Budarsih', 2, '100000', '7007', '-', '2025-11-03 15:57:59', NULL, 0, 1),
(50, 'Shabashop / Hamdan', 1, '125000', '7008', '-', '2025-11-03 15:58:55', NULL, 0, 1),
(51, 'Lia', 1, '125000', '7009', '-', '2025-11-03 16:00:21', NULL, 0, 1),
(52, 'Indrawati', 2, '100000', '7010', '-', '2025-11-03 16:01:02', NULL, 0, 1),
(53, 'Indah', 2, '100000', '7011', '-', '2025-11-03 16:01:36', NULL, 0, 1),
(54, 'Mbak Ida', 1, '125000', '7012', '-', '2025-11-03 16:02:14', NULL, 0, 1),
(55, 'Yuda / Ulil', 1, '125000', '7013', '-', '2025-11-03 16:02:42', NULL, 0, 1),
(56, 'Agus / Nafisha', 2, '100000', '7014', '-', '2025-11-03 16:03:12', NULL, 0, 1),
(57, 'Meisya', 2, '100000', '7015', '-', '2025-11-03 16:03:47', NULL, 0, 1),
(58, 'Sigit', 2, '100000', '7016', '-', '2025-11-03 16:04:19', NULL, 0, 1),
(59, 'Sugiono', 2, '100000', '7017', '-', '2025-11-03 16:04:38', NULL, 0, 1),
(60, 'Makbawon', 2, '100000', '7018', '-', '2025-11-03 16:05:08', NULL, 0, 1),
(61, 'Sinta', 2, '100000', '7019', '-', '2025-11-03 16:05:33', NULL, 0, 1),
(62, 'Erna', 2, '100000', '7020', '-', '2025-11-03 16:05:51', NULL, 0, 1),
(63, 'Lilis', 4, '120000', '7021', '-', '2025-11-03 16:06:30', NULL, 0, 1),
(64, 'Puput', 2, '100000', '7022', '-', '2025-11-03 16:08:26', NULL, 0, 1),
(65, 'Merman', 2, '100000', '7023', '-', '2025-11-03 16:08:47', NULL, 0, 1),
(66, 'Naruji', 9, '150000', '7025', '-', '2025-11-03 16:09:26', NULL, 0, 1),
(68, 'Bibah', 2, '100000', '7026', '-', '2025-11-04 08:27:04', NULL, 0, 1),
(69, 'Nina', 4, '120000', '7027', '-', '2025-11-04 08:27:35', NULL, 0, 1),
(70, 'Avila', 4, '120000', '7028', '-', '2025-11-04 08:27:57', NULL, 0, 1),
(71, 'Floryn', 2, '100000', '7029', '-', '2025-11-04 08:28:15', NULL, 0, 1),
(72, 'Asrul', 9, '150000', '7030', '-', '2025-11-04 08:28:50', NULL, 0, 1),
(73, 'Febri', 2, '100000', '7031', '-', '2025-11-04 08:29:11', NULL, 0, 1),
(74, 'Ulum', 2, '100000', '7032', '-', '2025-11-04 08:30:08', NULL, 0, 1),
(75, 'Kossutrisno / Mujiati', 2, '100000', '7033', '-', '2025-11-04 08:30:45', NULL, 0, 1),
(76, 'Dodik', 2, '100000', '7034', '-', '2025-11-04 08:31:13', NULL, 0, 1),
(77, 'Rizal', 9, '150000', '7035', '-', '2025-11-04 08:31:45', NULL, 0, 1),
(78, 'Ridho', 2, '100000', '7036', '-', '2025-11-04 08:32:43', NULL, 0, 1),
(79, 'Veti', 9, '150000', '7037', '-', '2025-11-04 08:33:44', NULL, 0, 1),
(80, 'Sofia', 2, '100000', '7038', '-', '2025-11-04 08:34:10', NULL, 0, 1),
(81, 'Retno', 4, '120000', '7039', '-', '2025-11-04 08:34:28', NULL, 0, 1),
(82, 'Toko Dhuro', 9, '150000', '7040', '-', '2025-11-04 08:34:47', NULL, 0, 1),
(83, 'Irfan Tri', 9, '150000', '7041', '-', '2025-11-04 08:35:09', NULL, 0, 1),
(84, 'Lutfia', 2, '100000', '7042', '-', '2025-11-04 08:35:37', NULL, 0, 1),
(85, 'Ninik', 4, '120000', '7043', '-', '2025-11-04 08:36:00', NULL, 0, 1),
(86, 'Imam', 10, '170000', '7044', '-', '2025-11-04 08:38:18', NULL, 0, 1),
(87, 'Pak Heri RT', 1, '125000', '7045', '-', '2025-11-04 08:38:44', NULL, 0, 1),
(88, 'Subekan', 2, '100000', '7046', '-', '2025-11-04 08:39:00', NULL, 0, 1),
(89, 'Bilamakmus', 2, '100000', '7048', '-', '2025-11-04 08:40:23', NULL, 0, 1),
(90, 'Subur', 4, '120000', '7049', '-', '2025-11-04 08:40:43', NULL, 0, 1),
(91, 'Buk Tin', 2, '100000', '7050', '-', '2025-11-04 08:41:06', NULL, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `pemasukan`
--

CREATE TABLE `pemasukan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date DEFAULT NULL,
  `sumber_dana` varchar(255) NOT NULL,
  `nominal` varchar(255) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `kategori` varchar(2) NOT NULL,
  `pelanggan_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `pemasukan`
--

INSERT INTO `pemasukan` (`id`, `tanggal`, `sumber_dana`, `nominal`, `keterangan`, `kategori`, `pelanggan_id`, `created_at`, `updated_at`) VALUES
(31, '2025-10-31', 'Pelanggan', '175000', 'Pembayaran bulanan dari Rifat bulan October 2025', '1', 4, '2025-10-31 16:09:11', '2025-10-31 16:09:11'),
(35, '2025-10-31', 'Pelanggan', '275000', 'Pembayaran bulanan dari Bismillah bulan November 2025', '1', 33, '2025-10-31 16:09:40', '2025-10-31 16:09:40'),
(45, '2025-11-11', 'Pelanggan', '100000', 'Pembayaran bulanan dari Wingko bulan November 2025', '1', 43, '2025-11-11 09:17:30', '2025-11-11 09:17:30'),
(46, '2025-11-11', 'Pelanggan', '100000', 'Pembayaran bulanan dari Dianita bulan November 2025', '1', 44, '2025-11-11 09:17:34', '2025-11-11 09:17:34'),
(48, '2025-11-17', 'Pelanggan', '100000', 'Pembayaran bulanan dari Bengkel bulan November 2025', '1', 45, '2025-11-17 11:10:22', '2025-11-17 11:10:22'),
(49, '2025-11-17', 'Pelanggan', '100000', 'Pembayaran bulanan dari Farid bulan November 2025', '1', 46, '2025-11-17 11:10:27', '2025-11-17 11:10:27'),
(50, '2025-11-17', 'Pelanggan', '100000', 'Pembayaran bulanan dari Liana bulan November 2025', '1', 47, '2025-11-17 11:10:32', '2025-11-17 11:10:32');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran_bulanan`
--

CREATE TABLE `pembayaran_bulanan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pelanggan_id` bigint(11) UNSIGNED NOT NULL,
  `bulan` int(2) NOT NULL,
  `tahun` int(4) NOT NULL,
  `status_bayar` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `pembayaran_bulanan`
--

INSERT INTO `pembayaran_bulanan` (`id`, `pelanggan_id`, `bulan`, `tahun`, `status_bayar`, `created_at`, `updated_at`) VALUES
(17, 43, 11, 2025, 1, '2025-11-11 09:17:30', '2025-11-11 09:17:30'),
(18, 44, 11, 2025, 1, '2025-11-11 09:17:34', '2025-11-11 09:17:34'),
(20, 45, 11, 2025, 1, '2025-11-17 11:10:22', '2025-11-17 11:10:22'),
(21, 46, 11, 2025, 1, '2025-11-17 11:10:27', '2025-11-17 11:10:27'),
(22, 47, 11, 2025, 1, '2025-11-17 11:10:32', '2025-11-17 11:10:32');

-- --------------------------------------------------------

--
-- Table structure for table `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `pengeluaran_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` date DEFAULT NULL,
  `nama_pengeluaran` varchar(255) NOT NULL,
  `jenis_pengeluaran` varchar(255) NOT NULL,
  `hutang_id` bigint(11) UNSIGNED DEFAULT NULL,
  `tagihan_id` bigint(11) UNSIGNED DEFAULT NULL,
  `deviden_id` int(11) UNSIGNED DEFAULT NULL,
  `harga_satuan` varchar(255) NOT NULL,
  `qty` varchar(255) NOT NULL,
  `satuan` varchar(255) NOT NULL,
  `total_harga` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `pengeluaran`
--

INSERT INTO `pengeluaran` (`pengeluaran_id`, `tanggal`, `nama_pengeluaran`, `jenis_pengeluaran`, `hutang_id`, `tagihan_id`, `deviden_id`, `harga_satuan`, `qty`, `satuan`, `total_harga`, `created_at`, `updated_at`) VALUES
(20, '2023-04-11', 'Kabel Roll', 'Alat', NULL, NULL, NULL, '675000', '2', 'roll', '1350000', '2023-04-02 17:18:10', '2023-04-02 17:18:10'),
(31, '2023-05-10', 'Antena', 'Alat', NULL, NULL, NULL, '50000', '3', 'pcs', '150000', NULL, NULL),
(41, '2024-02-14', 'Switch', 'Alat', NULL, NULL, NULL, '1000000', '2', 'Unit', '2000000', NULL, NULL),
(65, '2024-02-24', 'Tang Crimping', 'Alat', NULL, NULL, NULL, '75000', '2', 'Pcs', '150000', NULL, NULL),
(66, '2025-10-08', 'Kabel', 'Alat', NULL, NULL, NULL, '200000', '1', 'Roll', '200000', NULL, NULL),
(67, '2025-10-10', 'Kabel', 'Alat', NULL, NULL, NULL, '200000', '1', 'Roll', '200000', NULL, NULL),
(75, '2025-11-13', 'Atomee', 'Hutang', 1, NULL, NULL, '1027000', '1', 'Bulan', '1027000', NULL, NULL),
(76, '2025-11-13', 'Shopee', 'Hutang', 3, NULL, NULL, '1120000', '1', 'Bulan', '1120000', NULL, NULL),
(77, '2025-11-13', 'BAF', 'Hutang', 2, NULL, NULL, '1954000', '1', 'Bulan', '1954000', NULL, NULL),
(87, '2025-11-04', 'Kabel', 'Alat', NULL, NULL, NULL, '516000', '2', 'Roll', '1032000', NULL, NULL),
(90, '2025-11-26', 'Deviden Rifat', 'Deviden', NULL, NULL, 1, '3000000', '1', 'Bulan', '3000000', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tagihan`
--

CREATE TABLE `tagihan` (
  `tagihan_id` bigint(11) UNSIGNED NOT NULL,
  `nama_tagihan` varchar(100) NOT NULL,
  `provider` varchar(100) NOT NULL,
  `nominal` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0=Lunas, 1=Belum Terbayar',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tagihan`
--

INSERT INTO `tagihan` (`tagihan_id`, `nama_tagihan`, `provider`, `nominal`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Listrik', 'PLN', '500000', 1, '2025-11-13 11:44:14', NULL),
(3, 'Internet', 'IconNet', '1000000', 1, '2025-11-13 14:40:42', NULL),
(4, 'Dividen', 'Rifat', '3000000', 1, '2025-11-14 10:22:44', NULL),
(5, 'Deviden', 'Agung', '1000000', 1, '2025-11-14 10:22:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` bigint(11) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `username`, `password`) VALUES
(1, 'Muhammad Rifat', 'rifat', '$2y$10$pPm9nzw/G4FREu/n6dyq1OQ5Ub3CvkDCp/foNtO.wyv9t/WnOnyCy'),
(2, 'Mohammad Irfan', 'irfan', '$2y$10$TvA5z/h1PYMJ/x2pxejYAO79joYv5altcXPpXLyHmNE7AlGy9xLgO');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `deviden`
--
ALTER TABLE `deviden`
  ADD PRIMARY KEY (`deviden_id`);

--
-- Indexes for table `hutang`
--
ALTER TABLE `hutang`
  ADD PRIMARY KEY (`hutang_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `paket`
--
ALTER TABLE `paket`
  ADD PRIMARY KEY (`paket_id`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`pelanggan_id`),
  ADD KEY `pelanggan_id_paket_foreign` (`id_paket`);

--
-- Indexes for table `pemasukan`
--
ALTER TABLE `pemasukan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pelanggan_id` (`pelanggan_id`);

--
-- Indexes for table `pembayaran_bulanan`
--
ALTER TABLE `pembayaran_bulanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pelanggan_id` (`pelanggan_id`);

--
-- Indexes for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`pengeluaran_id`),
  ADD KEY `idx_deviden_id` (`deviden_id`);

--
-- Indexes for table `tagihan`
--
ALTER TABLE `tagihan`
  ADD PRIMARY KEY (`tagihan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `deviden`
--
ALTER TABLE `deviden`
  MODIFY `deviden_id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hutang`
--
ALTER TABLE `hutang`
  MODIFY `hutang_id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `paket`
--
ALTER TABLE `paket`
  MODIFY `paket_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `pelanggan_id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `pemasukan`
--
ALTER TABLE `pemasukan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `pembayaran_bulanan`
--
ALTER TABLE `pembayaran_bulanan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `pengeluaran_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `tagihan`
--
ALTER TABLE `tagihan`
  MODIFY `tagihan_id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` bigint(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD CONSTRAINT `pelanggan_id_paket_foreign` FOREIGN KEY (`id_paket`) REFERENCES `paket` (`paket_id`);

--
-- Constraints for table `pembayaran_bulanan`
--
ALTER TABLE `pembayaran_bulanan`
  ADD CONSTRAINT `pembayaran_bulanan_pelanggan_id_foreign` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`pelanggan_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
