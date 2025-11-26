-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 24, 2025 at 06:57 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pos_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `kasir_detailpenjualan`
--

CREATE TABLE `kasir_detailpenjualan` (
  `DetailID` int(11) NOT NULL,
  `PenjualanID` int(11) NOT NULL,
  `ProdukID` int(11) NOT NULL,
  `JumlahProduk` int(11) NOT NULL,
  `Subtotal` decimal(10,2) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kasir_detailpenjualan`
--

INSERT INTO `kasir_detailpenjualan` (`DetailID`, `PenjualanID`, `ProdukID`, `JumlahProduk`, `Subtotal`, `CreatedAt`) VALUES
(1, 1, 9, 1, 22000.00, '2025-11-24 02:39:04'),
(2, 2, 5, 1, 8000.00, '2025-11-24 02:40:27'),
(3, 3, 8, 1, 15000.00, '2025-11-24 02:43:51'),
(4, 4, 8, 2, 30000.00, '2025-11-24 02:47:17'),
(5, 4, 5, 1, 8000.00, '2025-11-24 02:47:17'),
(6, 5, 8, 1, 15000.00, '2025-11-24 02:51:53'),
(7, 6, 8, 7, 105000.00, '2025-11-24 02:53:53'),
(8, 7, 7, 1, 20000.00, '2025-11-24 02:58:51'),
(9, 8, 8, 1, 15000.00, '2025-11-24 03:06:12'),
(10, 9, 8, 1, 15000.00, '2025-11-24 03:46:55'),
(11, 10, 8, 1, 15000.00, '2025-11-24 03:47:17'),
(12, 11, 5, 1, 8000.00, '2025-11-24 04:05:31'),
(13, 12, 5, 2, 16000.00, '2025-11-24 04:11:50'),
(14, 13, 9, 1, 22000.00, '2025-11-24 04:15:57'),
(15, 14, 9, 1, 22000.00, '2025-11-24 04:32:14'),
(16, 15, 6, 2, 10000.00, '2025-11-24 04:41:29'),
(17, 16, 11, 3, 21000.00, '2025-11-24 05:48:24'),
(18, 17, 10, 5, 125000.00, '2025-11-24 05:50:52');

-- --------------------------------------------------------

--
-- Table structure for table `kasir_pelanggan`
--

CREATE TABLE `kasir_pelanggan` (
  `PelangganID` int(11) NOT NULL,
  `NamaPelanggan` varchar(255) NOT NULL,
  `Alamat` text DEFAULT NULL,
  `NomorTelepon` varchar(15) DEFAULT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kasir_pelanggan`
--

INSERT INTO `kasir_pelanggan` (`PelangganID`, `NamaPelanggan`, `Alamat`, `NomorTelepon`, `CreatedAt`) VALUES
(1, 'Pelanggan Umum', '-', '-', '2025-11-24 02:38:20'),
(2, 'Budi Santoso', 'Jl. Merdeka No. 123', '08123456789', '2025-11-24 02:38:20'),
(3, 'Sari Indah', 'Jl. Sudirman No. 45', '08765432109', '2025-11-24 02:38:20');

-- --------------------------------------------------------

--
-- Table structure for table `kasir_penjualan`
--

CREATE TABLE `kasir_penjualan` (
  `PenjualanID` int(11) NOT NULL,
  `TanggalPenjualan` datetime NOT NULL,
  `TotalHarga` decimal(10,2) NOT NULL,
  `PelangganID` int(11) DEFAULT NULL,
  `PaymentMethod` varchar(20) DEFAULT 'cash',
  `AmountPaid` decimal(10,2) DEFAULT 0.00,
  `ChangeAmount` decimal(10,2) DEFAULT 0.00,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kasir_penjualan`
--

INSERT INTO `kasir_penjualan` (`PenjualanID`, `TanggalPenjualan`, `TotalHarga`, `PelangganID`, `PaymentMethod`, `AmountPaid`, `ChangeAmount`, `CreatedAt`) VALUES
(1, '2025-11-24 03:39:04', 24200.00, NULL, 'cash', 25000.00, 800.00, '2025-11-24 02:39:04'),
(2, '2025-11-24 03:40:27', 8800.00, NULL, 'credit', 8800.00, 0.00, '2025-11-24 02:40:27'),
(3, '2025-11-24 03:43:51', 16500.00, NULL, 'credit', 16500.00, 0.00, '2025-11-24 02:43:51'),
(4, '2025-11-24 03:47:17', 41800.00, NULL, 'debit', 41800.00, 0.00, '2025-11-24 02:47:17'),
(5, '2025-11-24 03:51:53', 16500.00, NULL, 'qris', 16500.00, 0.00, '2025-11-24 02:51:53'),
(6, '2025-11-24 03:53:53', 115500.00, NULL, 'debit', 115500.00, 0.00, '2025-11-24 02:53:53'),
(7, '2025-11-24 03:58:51', 22000.00, NULL, 'cash', 22000.00, 0.00, '2025-11-24 02:58:51'),
(8, '2025-11-24 04:06:12', 16500.00, NULL, 'cash', 16500.00, 0.00, '2025-11-24 03:06:12'),
(9, '2025-11-24 04:46:55', 16500.00, NULL, 'qris', 16500.00, 0.00, '2025-11-24 03:46:55'),
(10, '2025-11-24 04:47:17', 16500.00, NULL, 'qris', 16500.00, 0.00, '2025-11-24 03:47:17'),
(11, '2025-11-24 05:05:31', 8800.00, NULL, 'credit', 8800.00, 0.00, '2025-11-24 04:05:31'),
(12, '2025-11-24 05:11:50', 17600.00, NULL, 'credit', 17600.00, 0.00, '2025-11-24 04:11:50'),
(13, '2025-11-24 05:15:57', 24200.00, NULL, 'debit', 24200.00, 0.00, '2025-11-24 04:15:57'),
(14, '2025-11-24 05:32:13', 24200.00, NULL, 'cash', 250000.00, 225800.00, '2025-11-24 04:32:13'),
(15, '2025-11-24 05:41:29', 11000.00, NULL, 'credit', 11000.00, 0.00, '2025-11-24 04:41:29'),
(16, '2025-11-24 06:48:24', 23100.00, NULL, 'cash', 99999999.99, 99999999.99, '2025-11-24 05:48:24'),
(17, '2025-11-24 06:50:52', 137500.00, NULL, 'credit', 137500.00, 0.00, '2025-11-24 05:50:52');

-- --------------------------------------------------------

--
-- Table structure for table `kasir_produk`
--

CREATE TABLE `kasir_produk` (
  `ProdukID` int(11) NOT NULL,
  `NamaProduk` varchar(255) NOT NULL,
  `Harga` decimal(10,2) NOT NULL,
  `Stok` int(11) NOT NULL DEFAULT 0,
  `Kategori` varchar(50) DEFAULT 'umum',
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  `UpdatedAt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kasir_produk`
--

INSERT INTO `kasir_produk` (`ProdukID`, `NamaProduk`, `Harga`, `Stok`, `Kategori`, `CreatedAt`, `UpdatedAt`) VALUES
(1, 'Kopi Hitam', 15000.00, 50, 'minuman', '2025-11-24 02:38:20', '2025-11-24 02:38:20'),
(2, 'Teh Manis', 10000.00, 40, 'minuman', '2025-11-24 02:38:20', '2025-11-24 02:38:20'),
(3, 'Roti Bakar', 12000.00, 30, 'makanan', '2025-11-24 02:38:20', '2025-11-24 02:38:20'),
(4, 'Mie Goreng', 18000.00, 25, 'makanan', '2025-11-24 02:38:20', '2025-11-24 02:38:20'),
(5, 'Keripik Kentang', 8000.00, 55, 'snack', '2025-11-24 02:38:20', '2025-11-24 04:11:50'),
(6, 'Air Mineral', 5000.00, 100, 'minuman', '2025-11-24 02:38:20', '2025-11-24 04:41:29'),
(7, 'Bolu Coklat', 20000.00, 19, 'snack', '2025-11-24 02:38:20', '2025-11-24 02:58:51'),
(8, 'Jus Jeruk', 15000.00, 21, 'minuman', '2025-11-24 02:38:20', '2025-11-24 03:47:17'),
(9, 'Nasi Goreng', 22000.00, 20, 'makanan', '2025-11-24 02:38:20', '2025-11-24 04:35:40'),
(10, 'Sate Ayam', 25000.00, 5, 'makanan', '2025-11-24 02:38:20', '2025-11-24 05:50:52'),
(11, 'Kopi Cap Mas Aldo', 7000.00, 7, 'minuman', '2025-11-24 04:42:49', '2025-11-24 05:48:24'),
(12, 'Roti Mewing', 5000.00, 50, 'makanan', '2025-11-24 05:49:22', '2025-11-24 05:49:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kasir_detailpenjualan`
--
ALTER TABLE `kasir_detailpenjualan`
  ADD PRIMARY KEY (`DetailID`),
  ADD KEY `PenjualanID` (`PenjualanID`),
  ADD KEY `ProdukID` (`ProdukID`);

--
-- Indexes for table `kasir_pelanggan`
--
ALTER TABLE `kasir_pelanggan`
  ADD PRIMARY KEY (`PelangganID`);

--
-- Indexes for table `kasir_penjualan`
--
ALTER TABLE `kasir_penjualan`
  ADD PRIMARY KEY (`PenjualanID`),
  ADD KEY `PelangganID` (`PelangganID`);

--
-- Indexes for table `kasir_produk`
--
ALTER TABLE `kasir_produk`
  ADD PRIMARY KEY (`ProdukID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kasir_detailpenjualan`
--
ALTER TABLE `kasir_detailpenjualan`
  MODIFY `DetailID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `kasir_pelanggan`
--
ALTER TABLE `kasir_pelanggan`
  MODIFY `PelangganID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kasir_penjualan`
--
ALTER TABLE `kasir_penjualan`
  MODIFY `PenjualanID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `kasir_produk`
--
ALTER TABLE `kasir_produk`
  MODIFY `ProdukID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kasir_detailpenjualan`
--
ALTER TABLE `kasir_detailpenjualan`
  ADD CONSTRAINT `kasir_detailpenjualan_ibfk_1` FOREIGN KEY (`PenjualanID`) REFERENCES `kasir_penjualan` (`PenjualanID`),
  ADD CONSTRAINT `kasir_detailpenjualan_ibfk_2` FOREIGN KEY (`ProdukID`) REFERENCES `kasir_produk` (`ProdukID`);

--
-- Constraints for table `kasir_penjualan`
--
ALTER TABLE `kasir_penjualan`
  ADD CONSTRAINT `kasir_penjualan_ibfk_1` FOREIGN KEY (`PelangganID`) REFERENCES `kasir_pelanggan` (`PelangganID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
