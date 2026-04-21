-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 02 Feb 2026 pada 07.55
-- Versi server: 8.4.3
-- Versi PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_inventory_lsp`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id` int NOT NULL,
  `kode_produk` varchar(10) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `harga_satuan` decimal(15,2) NOT NULL,
  `stok_awal` int DEFAULT '0',
  `gambar` varchar(255) DEFAULT 'no-image.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id`, `kode_produk`, `nama_produk`, `kategori`, `harga_satuan`, `stok_awal`, `gambar`) VALUES
(1, 'TV-001', 'TV LED 42\"', NULL, '2500000.00', 150, 'tv led.jfif'),
(2, 'LAP-002', 'Laptop Acer', NULL, '5000000.00', 200, 'laptop acer.jfif'),
(3, 'PHO-003', 'Smartphone Samsung', NULL, '2000000.00', 100, 'samsung.jpg'),
(4, 'REF-004', 'Kulkas LG', NULL, '3000000.00', 80, 'kulkas.jpg'),
(5, 'MES-005', 'Mesin Cuci Panasonic', NULL, '2200000.00', 70, 'mesin cuci.jpg'),
(6, 'ATK-001', 'Kertas HVS A4', NULL, '47520.00', 22, 'hvs.jfif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int NOT NULL,
  `barang_id` int DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `jenis_transaksi` enum('masuk','keluar') NOT NULL,
  `jumlah` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `transaksi`
--

INSERT INTO `transaksi` (`id`, `barang_id`, `tanggal`, `jenis_transaksi`, `jumlah`) VALUES
(1, 1, '2023-08-05', 'masuk', 50),
(2, 1, '2023-08-10', 'keluar', 30),
(3, 2, '2023-08-02', 'masuk', 60),
(4, 2, '2023-08-15', 'keluar', 40),
(5, 3, '2023-08-03', 'masuk', 60),
(6, 3, '2023-08-12', 'keluar', 50),
(7, 4, '2023-08-04', 'masuk', 50),
(8, 4, '2023-08-20', 'keluar', 20),
(9, 5, '2023-08-06', 'masuk', 40),
(10, 5, '2023-08-25', 'keluar', 30),
(11, 1, '2026-01-29', 'keluar', 2),
(12, 1, '2026-02-02', 'masuk', 2),
(13, 1, '2026-02-02', 'masuk', 2),
(14, 1, '2026-02-02', 'keluar', 2),
(15, 6, '2026-02-02', 'keluar', 6),
(16, 6, '2026-02-02', 'masuk', 10),
(17, 1, '2026-02-02', 'keluar', 16),
(18, 1, '2026-02-02', 'keluar', 4),
(19, 1, '2026-02-02', 'masuk', 4),
(20, 6, '2026-02-02', 'keluar', 4),
(21, 1, '2026-02-02', 'keluar', 5),
(22, 1, '2026-02-02', 'masuk', 21),
(23, 6, '2026-02-02', 'keluar', 6),
(24, 6, '2026-02-02', 'keluar', 16),
(25, 1, '2026-02-02', 'masuk', 22),
(26, 1, '2026-02-02', 'keluar', 22),
(27, 6, '2026-02-02', 'masuk', 22);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(1, 'admin', '0192023a7bbd73250516f069df18b500');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`);

--
-- Indeks untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barang_id` (`barang_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
