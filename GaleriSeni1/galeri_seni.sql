-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 31 Des 2025 pada 10.35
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
-- Database: `galeri_seni`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `karya_seni`
--

CREATE TABLE `karya_seni` (
  `id` int(11) NOT NULL,
  `seniman_id` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga` decimal(10,2) NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `status` enum('pending','disetujui','ditolak','terjual') DEFAULT 'pending',
  `tanggal_upload` timestamp NOT NULL DEFAULT current_timestamp(),
  `deleted` tinyint(1) DEFAULT 0,
  `tanggal_disetujui` datetime DEFAULT NULL,
  `tanggal_ditolak` datetime DEFAULT NULL,
  `alasan_penolakan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `karya_seni`
--

INSERT INTO `karya_seni` (`id`, `seniman_id`, `judul`, `deskripsi`, `kategori`, `harga`, `gambar`, `status`, `tanggal_upload`, `deleted`, `tanggal_disetujui`, `tanggal_ditolak`, `alasan_penolakan`) VALUES
(1, 2, 'MY OC', 'jnhj', 'Digital Art', 500000.00, 'uploads/art_1765962419699_2.jpg', 'terjual', '2025-12-17 09:06:59', 0, NULL, NULL, NULL),
(3, 2, 'jnd', 'jhbjh', 'Digital Art', 1000000.00, 'uploads/art_1765969951260_2.jpg', 'disetujui', '2025-12-17 11:12:31', 1, NULL, NULL, NULL),
(4, 2, 'swahghag', 'aghgahghg', 'Digital Art', 500000.00, 'uploads/art_1765980480582_2.jpg', 'disetujui', '2025-12-17 14:08:00', 1, NULL, NULL, NULL),
(5, 2, 'MY OC', 'ig/@artbyhnr_', 'Digital Art', 500000.00, 'uploads/art_1765987421294_2.jpg', 'ditolak', '2025-12-17 16:03:41', 0, NULL, NULL, NULL),
(6, 2, 'collab', 'with intan', 'Digital Art', 1000000.00, 'uploads/art_1765987765977_2.jpg', 'terjual', '2025-12-17 16:09:25', 0, NULL, NULL, NULL),
(7, 2, 'arriety', 'ig@artbyhnr_', 'Digital Art', 100000.00, 'uploads/art_1765997506368_2.jpg', 'ditolak', '2025-12-17 18:51:46', 1, NULL, NULL, NULL),
(9, 4, 'hghjghggh', 'gfhghghbhj', 'Digital Art', 100000.00, 'uploads/art_1765999437665_4.jpg', 'terjual', '2025-12-17 19:23:57', 0, NULL, NULL, NULL),
(10, 4, 'Nishi LARP', '....', 'Digital Art', 100000.00, 'uploads/art_1767089419434_4.jpg', 'terjual', '2025-12-30 10:10:19', 0, NULL, NULL, NULL),
(11, 2, 'Nishi&Kai', 'Collaboration art', 'Digital Art', 1000000.00, 'uploads/art_1767152620062_2.jpg', 'terjual', '2025-12-31 03:43:40', 0, NULL, NULL, NULL),
(12, 4, 'Arriety fan art', 'ig:/@artbyhnr_', 'Digital Art', 300000.00, 'uploads/art_1767171999035_4.jpg', 'disetujui', '2025-12-31 09:06:39', 0, NULL, NULL, NULL),
(13, 4, 'Cat in the Back Alley', 'ig/@artbyhnr_', 'Digital Art', 100000.00, 'uploads/art_1767172546978_4.jpeg', 'disetujui', '2025-12-31 09:15:46', 0, NULL, NULL, NULL),
(14, 4, 'Fashion Design Green theme', 'ig@artbyhnr_ order by costume', 'Digital Art', 1000000.00, 'uploads/art_1767172628164_4.jpeg', 'disetujui', '2025-12-31 09:17:08', 0, NULL, NULL, NULL),
(15, 4, 'rough skecth', 'ig@artbyhnr_', 'Sketsa', 50000.00, 'uploads/art_1767172681383_4.jpeg', 'disetujui', '2025-12-31 09:18:01', 0, NULL, NULL, NULL),
(16, 4, 'Nico Robin Fanart', 'ig@artbynr', 'Digital Art', 300000.00, 'uploads/art_1767172722534_4.jpeg', 'ditolak', '2025-12-31 09:18:42', 1, NULL, NULL, NULL),
(17, 4, 'MBTI INFP Funart', 'ig@artbthnr_', 'Digital Art', 150000.00, 'uploads/art_1767172805938_4.jpeg', 'disetujui', '2025-12-31 09:20:05', 0, NULL, NULL, NULL),
(18, 4, 'Nishi LARP', '...', 'Digital Art', 55000.00, 'uploads/art_1767172885958_4.jpg', 'disetujui', '2025-12-31 09:21:25', 0, NULL, NULL, NULL),
(19, 4, 'Original Art', 'ig@artbyhnr_', 'Fotografi', 350000.00, 'uploads/art_1767172938911_4.jpeg', 'disetujui', '2025-12-31 09:22:18', 0, NULL, NULL, NULL),
(20, 4, 'PostCard', 'ig@artbyhnr_', 'Digital Art', 100000.00, 'uploads/art_1767172981973_4.jpeg', 'terjual', '2025-12-31 09:23:01', 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `persetujuan_karya`
--

CREATE TABLE `persetujuan_karya` (
  `id` int(11) NOT NULL,
  `karya_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `status` enum('disetujui','ditolak') NOT NULL,
  `alasan` text DEFAULT NULL,
  `tanggal_persetujuan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `persetujuan_karya`
--

INSERT INTO `persetujuan_karya` (`id`, `karya_id`, `admin_id`, `status`, `alasan`, `tanggal_persetujuan`) VALUES
(1, 1, 1, 'disetujui', NULL, '2025-12-17 09:43:38'),
(2, 3, 1, 'disetujui', NULL, '2025-12-17 11:13:05'),
(3, 4, 1, 'disetujui', NULL, '2025-12-17 14:09:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(11) NOT NULL,
  `karya_id` int(11) NOT NULL,
  `pembeli_id` int(11) NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `status_pembayaran` enum('pending','lunas','gagal') DEFAULT 'pending',
  `metode_pembayaran` varchar(50) DEFAULT NULL,
  `nama_pembeli` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `bukti_pembayaran` varchar(255) DEFAULT NULL,
  `tanggal_transaksi` datetime DEFAULT current_timestamp(),
  `tanggal_konfirmasi` datetime DEFAULT NULL,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `tanggal_upload_bukti` timestamp NULL DEFAULT current_timestamp(),
  `status_verifikasi` enum('pending','verified','rejected') DEFAULT 'pending',
  `bukti_file` longblob DEFAULT NULL,
  `bukti_type` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id`, `karya_id`, `pembeli_id`, `jumlah`, `status_pembayaran`, `metode_pembayaran`, `nama_pembeli`, `email`, `telepon`, `alamat`, `catatan`, `bukti_pembayaran`, `tanggal_transaksi`, `tanggal_konfirmasi`, `bukti_transfer`, `tanggal_upload_bukti`, `status_verifikasi`, `bukti_file`, `bukti_type`, `file_name`, `file_type`) VALUES
(1, 1, 3, 500000.00, 'lunas', 'transfer_bank', 'Hafirah Nur Ramadhani', 'hafirahnur1@gmail.com', '089509417624', 'gghfhggh', 'gvghvgh', NULL, '2025-12-17 23:51:40', NULL, NULL, NULL, 'pending', NULL, NULL, NULL, NULL),
(5, 10, 3, 100000.00, 'pending', 'transfer_bank', 'Hafirah Nur Ramadhani', 'hafirahnur1@gmail.com', '089509417624', 'jl. ciracas lama kaujon baru', '', NULL, '2025-12-30 17:11:40', NULL, NULL, '2025-12-31 05:20:42', 'pending', 0x42554b54495f55504c4f41444544, 'image/jpeg', NULL, NULL),
(6, 11, 3, 1000000.00, 'lunas', 'transfer_bank', 'Hafirah Nur Ramadhani', 'hafirahnur1@gmail.com', '089509417624', 'jl. ciracas lama kaujon baru', '', NULL, '2025-12-31 12:26:34', NULL, NULL, '2025-12-31 05:27:18', 'pending', 0x55504c4f414445445f31373637313538383338383236, 'image/jpeg', NULL, NULL),
(7, 20, 3, 100000.00, 'lunas', 'transfer_bank', 'Hafirah Nur Ramadhani', 'hafirahnur1@gmail.com', '089509417624', 'jl. ciracas lama kaujon baru', '', NULL, '2025-12-31 16:28:57', NULL, NULL, '2025-12-31 09:30:03', 'pending', 0x55504c4f414445445f31373637313733343033343136, 'image/jpeg', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('admin','seniman','visitor') DEFAULT 'visitor',
  `tanggal_daftar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `email`, `role`, `tanggal_daftar`) VALUES
(1, 'admin', 'admin123', 'Admin Galeri', 'admin@galeri.com', 'admin', '2025-12-17 07:47:10'),
(2, 'seniman1', 'seniman123', 'Seniman Pertama', 'seniman1@galeri.com', 'seniman', '2025-12-17 07:47:18'),
(3, 'hafirah', 'hafirah123', 'Hafirah Nur Ramadhani', 'hafirahnur1@gmail.com', 'visitor', '2025-12-17 14:36:27'),
(4, 'vunyuuu', 'vunyu123', 'vunyuuu', 'vunyu@gmail.com', 'seniman', '2025-12-17 18:53:50');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `karya_seni`
--
ALTER TABLE `karya_seni`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seniman_id` (`seniman_id`);

--
-- Indeks untuk tabel `persetujuan_karya`
--
ALTER TABLE `persetujuan_karya`
  ADD PRIMARY KEY (`id`),
  ADD KEY `karya_id` (`karya_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `karya_id` (`karya_id`),
  ADD KEY `pembeli_id` (`pembeli_id`);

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
-- AUTO_INCREMENT untuk tabel `karya_seni`
--
ALTER TABLE `karya_seni`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT untuk tabel `persetujuan_karya`
--
ALTER TABLE `persetujuan_karya`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `karya_seni`
--
ALTER TABLE `karya_seni`
  ADD CONSTRAINT `karya_seni_ibfk_1` FOREIGN KEY (`seniman_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `persetujuan_karya`
--
ALTER TABLE `persetujuan_karya`
  ADD CONSTRAINT `persetujuan_karya_ibfk_1` FOREIGN KEY (`karya_id`) REFERENCES `karya_seni` (`id`),
  ADD CONSTRAINT `persetujuan_karya_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`);

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`karya_id`) REFERENCES `karya_seni` (`id`),
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`pembeli_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
