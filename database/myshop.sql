-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 09:56 AM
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
-- Database: `myshop`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Logitech', 'logitech', 'Thiết bị ngoại vi máy tính', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(2, 'Razer', 'razer', 'Thiết bị chơi game', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(3, 'Dell', 'dell', 'Máy tính, màn hình và phụ kiện', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(4, 'ASUS', 'asus', 'Linh kiện và thiết bị máy tính', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(5, 'UGREEN', 'ugreen', 'Phụ kiện kết nối và sạc', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Chuột máy tính', 'chuot-may-tinh', 'Chuột văn phòng và gaming', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(2, 'Bàn phím', 'ban-phim', 'Bàn phím cơ và văn phòng', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(3, 'Màn hình', 'man-hinh', 'Màn hình học tập và làm việc', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(4, 'Tai nghe', 'tai-nghe', 'Tai nghe có dây và không dây', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(5, 'Phụ kiện laptop', 'phu-kien-laptop', 'Thiết bị kết nối và phụ kiện laptop', NULL, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(250) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_featured` tinyint(4) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `sku`, `name`, `slug`, `price`, `sale_price`, `quantity`, `image`, `description`, `is_featured`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'CH001', 'Chuột Logitech G102 Lightsync', 'chuot-logitech-g102', 450000.00, 399000.00, 50, NULL, 'Chuột Logitech G102 Lightsync chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(2, 1, 1, 'CH002', 'Chuột Logitech MX Master 3S', 'chuot-logitech-mx-master-3s', 2490000.00, NULL, 15, NULL, 'Chuột Logitech MX Master 3S chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(3, 1, 2, 'CH003', 'Chuột Razer DeathAdder Essential', 'chuot-razer-deathadder-essential', 590000.00, 490000.00, 30, NULL, 'Chuột Razer DeathAdder Essential chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(4, 1, 3, 'CH004', 'Chuột không dây Dell WM126', 'chuot-dell-wm126', 250000.00, NULL, 40, NULL, 'Chuột không dây Dell WM126 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(5, 2, 1, 'BP001', 'Bàn phím Logitech K120', 'ban-phim-logitech-k120', 190000.00, NULL, 60, NULL, 'Bàn phím Logitech K120 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(6, 2, 2, 'BP002', 'Bàn phím cơ Razer BlackWidow V3', 'ban-phim-razer-blackwidow-v3', 2490000.00, 1990000.00, 12, NULL, 'Bàn phím cơ Razer BlackWidow V3 chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(7, 2, 4, 'BP003', 'Bàn phím cơ ASUS TUF Gaming K3', 'ban-phim-asus-tuf-k3', 1690000.00, NULL, 18, NULL, 'Bàn phím cơ ASUS TUF Gaming K3 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(8, 2, 3, 'BP004', 'Bàn phím Dell KB216', 'ban-phim-dell-kb216', 220000.00, NULL, 35, NULL, 'Bàn phím Dell KB216 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(9, 3, 3, 'MH001', 'Màn hình Dell E2222H 21.5 inch', 'man-hinh-dell-e2222h', 2390000.00, NULL, 20, NULL, 'Màn hình Dell E2222H 21.5 inch chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(10, 3, 3, 'MH002', 'Màn hình Dell P2422H 23.8 inch', 'man-hinh-dell-p2422h', 4590000.00, 4290000.00, 14, NULL, 'Màn hình Dell P2422H 23.8 inch chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(11, 3, 4, 'MH003', 'Màn hình ASUS VA24EHE 23.8 inch', 'man-hinh-asus-va24ehe', 2690000.00, 2490000.00, 22, NULL, 'Màn hình ASUS VA24EHE 23.8 inch chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(12, 3, 4, 'MH004', 'Màn hình ASUS TUF VG249Q 23.8 inch', 'man-hinh-asus-tuf-vg249q', 4290000.00, NULL, 10, NULL, 'Màn hình ASUS TUF VG249Q 23.8 inch chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(13, 4, 1, 'TN001', 'Tai nghe Logitech H390', 'tai-nghe-logitech-h390', 790000.00, NULL, 25, NULL, 'Tai nghe Logitech H390 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(14, 4, 2, 'TN002', 'Tai nghe Razer Kraken X', 'tai-nghe-razer-kraken-x', 1290000.00, 990000.00, 17, NULL, 'Tai nghe Razer Kraken X chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(15, 4, 4, 'TN003', 'Tai nghe ASUS TUF Gaming H3', 'tai-nghe-asus-tuf-h3', 1090000.00, NULL, 21, NULL, 'Tai nghe ASUS TUF Gaming H3 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(16, 4, 5, 'TN004', 'Tai nghe không dây UGREEN HiTune T3', 'tai-nghe-ugreen-hitune-t3', 690000.00, 590000.00, 28, NULL, 'Tai nghe không dây UGREEN HiTune T3 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(17, 5, 5, 'PK001', 'Hub USB-C UGREEN 5 trong 1', 'hub-usb-c-ugreen-5-in-1', 550000.00, 490000.00, 45, NULL, 'Hub USB-C UGREEN 5 trong 1 chính hãng.', 1, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(18, 5, 5, 'PK002', 'Cáp HDMI UGREEN 2 mét', 'cap-hdmi-ugreen-2m', 120000.00, NULL, 100, NULL, 'Cáp HDMI UGREEN 2 mét chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(19, 5, 5, 'PK003', 'Giá đỡ laptop UGREEN', 'gia-do-laptop-ugreen', 350000.00, NULL, 33, NULL, 'Giá đỡ laptop UGREEN chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(20, 5, 3, 'PK004', 'Balo laptop Dell Essential 15', 'balo-laptop-dell-essential-15', 450000.00, NULL, 26, NULL, 'Balo laptop Dell Essential 15 chính hãng.', 0, 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `email`, `password_hash`, `phone`, `address`, `avatar`, `role`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Quản trị viên', 'admin', 'admin@myshop.test', '$2y$10$N.WTuf1o1/AXxlgRbQqeCOq6BiUMVfcso9qc7NGTlE2BNqCQ9gHlm', '0900000001', 'TP. Hồ Chí Minh', NULL, 'admin', 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(2, 'Nhân viên bán hàng', 'staff', 'staff@myshop.test', '$2y$10$hc9kzzp6RwHw8FJmrMd/MOiKIllIXwEXDstdL4HSEQGnqTDhjwOmW', '0900000002', 'TP. Hồ Chí Minh', NULL, 'staff', 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46'),
(3, 'Khách hàng mẫu', 'customer', 'customer@myshop.test', '$2y$10$JSfioL8cn/0Zwr7B9OvQL.gwRUmspUrlAk2uORAZ8.wnw/25xKIlO', '0900000003', 'TP. Hồ Chí Minh', NULL, 'customer', 1, '2026-12-23 13:53:46', '2026-12-23 13:53:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `brand_id` (`brand_id`);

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
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
