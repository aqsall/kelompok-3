-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 24 Des 2025 pada 13.18
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `umkm2`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(2, 'untung', 'user@gmail.com', 'pesanan', 'barang rusak', '2025-12-15 21:12:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_read` tinyint(4) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_code` varchar(30) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `address` text NOT NULL,
  `note` text DEFAULT NULL,
  `phone` varchar(20) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Menunggu Konfirmasi',
  `order_date` datetime DEFAULT current_timestamp(),
  `payment_status` enum('Belum Bayar','Menunggu Verifikasi','Lunas','Ditolak') DEFAULT 'Belum Bayar',
  `paid_at` datetime DEFAULT NULL,
  `payment_proof` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `user_id`, `total`, `payment_method`, `name`, `address`, `note`, `phone`, `created_at`, `updated_at`, `status`, `order_date`, `payment_status`, `paid_at`, `payment_proof`) VALUES
(42, NULL, 2, 50000.00, NULL, 'untung', 'anonim', 'cihuui', '', '2025-10-19 11:23:26', NULL, 'Dibatalkan', '2025-10-20 18:36:33', 'Belum Bayar', NULL, NULL),
(43, NULL, 2, 75000.00, NULL, 'mamat', 'kiwi', 'ada', '', '2025-10-20 20:15:28', '2025-12-16 18:49:15', 'Menunggu Konfirmasi', '2025-10-20 20:15:28', 'Menunggu Verifikasi', NULL, 'assets/uploads/payments/PAY-43-0c6e0a862e6d8a0f.png'),
(44, NULL, 2, 110000.00, NULL, 'ada', 'adada', 'adada', '', '2025-10-20 20:51:39', NULL, 'Diproses', '2025-10-20 20:51:39', 'Lunas', NULL, 'assets/uploads/payments/PAY-1765859898-Screenshot (47).png'),
(46, NULL, 5, 150000.00, NULL, 'asyifa aini', 'jl baru', 'top', '', '2025-12-15 21:20:13', NULL, 'Menunggu Konfirmasi', '2025-12-15 21:20:13', 'Belum Bayar', NULL, NULL),
(47, 'INV-20251215-0047', 5, 175000.00, 'COD', 'untung', 'jl baru', 'ada\n[Alasan pembatalan]: tidak cocok', '08555554912222', '2025-12-15 21:46:53', NULL, 'Dibatalkan', '2025-12-15 21:46:53', 'Belum Bayar', NULL, NULL),
(49, 'INV-20251215-0049', 5, 25000.00, 'COD', 'untung', 'awd', 'ad', '08555554912222', '2025-12-15 21:55:05', NULL, 'Menunggu Konfirmasi', '2025-12-15 21:55:05', 'Belum Bayar', NULL, NULL),
(50, 'INV-20251215-0050', 5, 25000.00, 'COD', 'untung', 'ada', '', '08555554912222', '2025-12-15 21:57:24', NULL, 'Menunggu Konfirmasi', '2025-12-15 21:57:24', 'Belum Bayar', NULL, NULL),
(51, 'INV-20251216-0051', 5, 35000.00, 'COD', 'untung', 'ada', 'adw', '08555554912222', '2025-12-16 11:47:30', NULL, 'Menunggu Konfirmasi', '2025-12-16 11:47:30', '', NULL, NULL),
(52, 'INV-20251216-0052', 5, 25000.00, 'COD', 'untung', 'awdwa', 'awd', '08555554912222', '2025-12-16 12:01:24', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:01:24', '', NULL, NULL),
(53, 'INV-20251216-0053', 5, 35000.00, 'COD', 'untung', 'da', 'ad', '08555554912222', '2025-12-16 12:10:50', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:10:50', '', NULL, NULL),
(54, 'INV-20251216-0054', 5, 10000.00, 'COD', 'Batik Tulis', 'awd', 'adw', '021220', '2025-12-16 12:25:39', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:25:39', '', NULL, NULL),
(55, 'INV-20251216-0055', 5, 150000.00, 'COD', 'Batik Tulis', 'adw', 'awd', 'adw', '2025-12-16 12:29:52', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:29:52', '', NULL, NULL),
(56, 'INV-20251216-0056', 5, 35000.00, 'COD', 'asyifa aini', 'adw', 'dwa', '021220', '2025-12-16 12:31:36', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:31:36', '', NULL, NULL),
(57, 'INV-20251216-0057', 5, 35000.00, 'COD', 'Batik Tulis', 's', 'adaw', '08555554912222', '2025-12-16 12:48:45', NULL, 'Menunggu Konfirmasi', '2025-12-16 12:48:45', '', NULL, NULL),
(58, 'INV-20251216-0058', 5, 35000.00, 'COD', 'untung', '00', '', '08555554912222', '2025-12-16 13:17:48', NULL, 'Menunggu Konfirmasi', '2025-12-16 13:17:48', '', NULL, NULL),
(59, 'INV-20251216-0059', 5, 10000.00, 'COD', 'untung', 'adw', 'ad', '012', '2025-12-16 13:28:02', NULL, 'Menunggu Konfirmasi', '2025-12-16 13:28:02', '', NULL, NULL),
(60, 'INV-20251216-0060', 2, 175000.00, 'COD', 'untung', 'awd', 'awd\n[Alasan pembatalan]: kecacatan barang', '08555554912222', '2025-12-16 18:49:53', NULL, 'Dibatalkan', '2025-12-16 18:49:53', '', NULL, NULL),
(61, 'INV-20251216-0061', 2, 110000.00, 'E-Wallet', 'senen', 'jl baru', 'plus bubble warp', '0213325', '2025-12-16 18:51:28', NULL, 'Menunggu Konfirmasi', '2025-12-16 18:51:28', 'Menunggu Verifikasi', NULL, NULL),
(62, 'INV-20251216-0062', 2, 180000.00, 'E-Wallet', 'kamis', 'jl nangka', 'ada', '0852221', '2025-12-16 19:21:53', NULL, 'Menunggu Konfirmasi', '2025-12-16 19:21:53', 'Menunggu Verifikasi', NULL, NULL),
(63, 'INV-20251216-0063', 2, 225000.00, 'COD', 'minggu', 'jl nangka', 'ada', '0852221', '2025-12-16 19:23:43', NULL, 'Menunggu Konfirmasi', '2025-12-16 19:23:43', '', NULL, NULL),
(64, 'INV-20251216-0064', 2, 100000.00, 'Kartu Kredit', 'rabu', 'jl rabu', 'ada', '0852221', '2025-12-16 19:24:53', NULL, 'Menunggu Konfirmasi', '2025-12-16 19:24:53', 'Menunggu Verifikasi', NULL, NULL),
(66, 'INV-20251220-0066', 2, 165000.00, 'COD', 'senen', 'jl jendral sudirman', '', '0852221', '2025-12-20 15:11:46', NULL, 'Menunggu Konfirmasi', '2025-12-20 15:11:46', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_name`, `price`, `quantity`, `subtotal`) VALUES
(52, 42, 'Sapu Lidi Kelapa', 15000.00, 1, 15000.00),
(53, 42, 'gayung batok', 35000.00, 1, 35000.00),
(54, 43, 'tempat lilin', 25000.00, 2, 50000.00),
(55, 43, 'Asbak Tempurung Kelapa', 25000.00, 1, 25000.00),
(56, 44, 'tempat lilin', 25000.00, 1, 25000.00),
(57, 44, 'gantungan kunci kelapa', 10000.00, 1, 10000.00),
(58, 44, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(62, 46, 'tempat lilin', 25000.00, 2, 50000.00),
(63, 46, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(64, 46, 'Asbak Tempurung Kelapa', 25000.00, 1, 25000.00),
(65, 47, 'tempat lilin', 25000.00, 1, 25000.00),
(66, 47, 'vas bunga', 150000.00, 1, 150000.00),
(69, 49, 'tempat lilin', 25000.00, 1, 25000.00),
(70, 50, 'tempat lilin', 25000.00, 1, 25000.00),
(71, 51, 'gayung batok', 35000.00, 1, 35000.00),
(72, 52, 'tempat lilin', 25000.00, 1, 25000.00),
(73, 53, 'gayung batok', 35000.00, 1, 35000.00),
(74, 54, 'gantungan kunci kelapa', 10000.00, 1, 10000.00),
(75, 55, 'vas bunga', 150000.00, 1, 150000.00),
(76, 56, 'gayung batok', 35000.00, 1, 35000.00),
(77, 57, 'gayung batok', 35000.00, 1, 35000.00),
(78, 58, 'gayung batok', 35000.00, 1, 35000.00),
(79, 59, 'gantungan kunci kelapa', 10000.00, 1, 10000.00),
(80, 60, 'tempat lilin', 25000.00, 1, 25000.00),
(81, 60, 'vas bunga', 150000.00, 1, 150000.00),
(82, 61, 'gayung batok', 35000.00, 1, 35000.00),
(83, 61, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(84, 62, 'Asbak Tempurung Kelapa', 25000.00, 1, 25000.00),
(85, 62, 'Sapu Lidi Kelapa', 15000.00, 1, 15000.00),
(86, 62, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(87, 62, 'Wadah Serbaguna Tempurung Kelapa', 65000.00, 1, 65000.00),
(88, 63, 'tempat lilin', 25000.00, 1, 25000.00),
(89, 63, 'Tas Anyaman Serat Kelapa', 125000.00, 1, 125000.00),
(90, 63, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(91, 64, 'Asbak Tempurung Kelapa', 25000.00, 1, 25000.00),
(92, 64, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(95, 66, 'Wadah Serbaguna Tempurung Kelapa', 65000.00, 1, 65000.00),
(96, 66, 'Lampu Hias Tempurung Kelapa', 75000.00, 1, 75000.00),
(97, 66, 'Asbak Tempurung Kelapa', 25000.00, 1, 25000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `method` varchar(50) DEFAULT NULL,
  `proof` varchar(255) DEFAULT NULL,
  `status` enum('waiting','verified','rejected') DEFAULT 'waiting',
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_verifications`
--

CREATE TABLE `payment_verifications` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `action` enum('approve','reject') NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `image`, `category`, `stock`, `created_at`) VALUES
(1, 'Lampu Hias Tempurung Kelapa', 'Lampu hias ini dibuat dari tempurung kelapa pilihan yang diproses dengan detail ukiran artistik.', 75000.00, 'Lamp_Sahang_Kelapa_dengan_Logo__1_.png', 'hiasan', 50, '2025-10-13 11:45:50'),
(2, 'Asbak Tempurung Kelapa', 'Asbak unik dari tempurung kelapa asli, tahan lama dan estetik.', 25000.00, 'asbak.jpg', 'Home Decor', 100, '2025-10-13 11:45:50'),
(3, 'Sapu Lidi Kelapa', 'Sapu tradisional dari lidi kelapa, efektif membersihkan debu.', 15000.00, 'sapu.jpg', 'Alat Rumah Tangga', 200, '2025-10-13 11:45:50'),
(8, 'Wadah Serbaguna Tempurung Kelapa', 'Hadir dengan desain alami dan ramah lingkungan, wadah ini terbuat dari tempurung kelapa asli yang dipoles halus hingga menampilkan serat unik khas alam tropis. Dilengkapi dengan tutup rapat, menjadikannya cocok sebagai tempat menyimpan teh, kopi, gula, rempah, atau camilan kering.', 65000.00, 'ChatGPT_Image_18_Okt_2025__18.05.44__1_.png', 'peralatan dapur', 100, '2025-10-16 08:51:02'),
(9, 'Tas Anyaman Serat Kelapa', 'Tas unik dan ramah lingkungan yang dibuat dari serat kelapa pilihan, dikerjakan dengan teknik anyaman tradisional namun tetap modern. Desainnya elegan dengan sentuhan alami, cocok digunakan untuk berbelanja, jalan santai, hingga acara casual. Logo Coconut Craft menambah identitas eksklusif dan memperkuat kesan handmade.', 125000.00, 'ChatGPT_Image_18_Okt_2025__17.43.40__1_.png', 'Fashion', 18, '2025-10-18 10:47:46'),
(10, 'gantungan kunci kelapa', 'Gantungan kunci unik ini terbuat dari tempurung kelapa asli yang diolah secara alami, ramah lingkungan, dan tahan lama.', 10000.00, 'Gantungan_Kunci_Kerang_Kelapa_Engraving__1___1_.png', 'gantungan', 50, '2025-10-18 11:31:41'),
(11, 'gayung batok', 'Terbuat dari batok kelapa asli pilihan, gayung ini memiliki tekstur alami yang kuat namun ringan, menghadirkan nuansa tropis yang hangat di kamar mandi atau dapurmu.', 35000.00, 'ChatGPT_Image_18_Okt_2025__18.52.20__1_.png', 'peralatan mandi', 55, '2025-10-18 11:56:20'),
(12, 'vas bunga', 'Terbuat dari tempurung kelapa asli pilihan, setiap vas memiliki karakter serat unik yang menambah pesona alami pada dekorasi rumah, kafe, atau ruang kerja.', 150000.00, 'Vas_Kelapa_dengan_Buket_Bunga__1_.png', 'hiasan', 100, '2025-10-18 12:02:38'),
(13, 'tempat lilin', 'dibuat dari tempurung kelapa alami pilihan, tempat lilin ini bukan hanya fungsional, tapi juga menjadi dekorasi yang menghadirkan nuansa alami di setiap ruang.', 25000.00, 'ChatGPT_Image_18_Okt_2025__19.10.40__1_.png', 'hiasan', 30, '2025-10-18 12:12:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT 'uploads/profiles/default-user.png',
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `address`, `photo`, `password`, `role`) VALUES
(1, 'admin', NULL, NULL, 'uploads/profiles/default-user.png', '$2y$10$a9olayTGrVq6M0nNN08TSurH7HWPIOn5NkO.l7Oz55goPnU6G3D9.', 'admin'),
(2, 'user', 'user@gmail.com', 'jl kiwi', 'uploads/profiles/user_2_1760963073_Screenshot (39).png', '$2y$10$LmYPuoB4sSoSJ1wmn67ZouSH4G19Y8aUcbTVwUgw1zkczRiXIEldm', 'user'),
(5, 'aqsal', '', '', 'uploads/profiles/user_5_1765865113_Screenshot (53).png', '$2y$10$IWyQfwODcoE1X5.0ba58jecrIraWiwzGmpKmhiAauSQTAthgd5Xwy', 'user');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indeks untuk tabel `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `payment_verifications`
--
ALTER TABLE `payment_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indeks untuk tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT untuk tabel `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT untuk tabel `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `payment_verifications`
--
ALTER TABLE `payment_verifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `payment_verifications`
--
ALTER TABLE `payment_verifications`
  ADD CONSTRAINT `payment_verifications_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payment_verifications_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
