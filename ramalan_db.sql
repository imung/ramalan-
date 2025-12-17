-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 17 Des 2025 pada 06.15
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ramalan_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `data_sifat`
--

CREATE TABLE `data_sifat` (
  `id` int(11) NOT NULL,
  `golongan_darah` varchar(2) NOT NULL,
  `kelebihan` text NOT NULL,
  `kekurangan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `data_sifat`
--

INSERT INTO `data_sifat` (`id`, `golongan_darah`, `kelebihan`, `kekurangan`) VALUES
(1, 'A', 'Terorganisir, penyabar, bertanggung jawab, dan setia kawan.', 'Cenderung perfeksionis, sulit rileks, dan mudah stres.'),
(2, 'B', 'Kreatif, penuh semangat, jujur, dan memiliki rasa ingin tahu yang tinggi.', 'Kurang fokus, terkadang individualis, dan sulit diatur.'),
(3, 'AB', 'Rasional, tenang, kritis, dan sangat mudah beradaptasi dengan lingkungan baru.', 'Sulit ditebak, terkadang terlihat dingin, dan sering bimbang.'),
(4, 'O', 'Percaya diri, berjiwa pemimpin, energik, dan memiliki intuisi yang kuat.', 'Keras kepala, terkadang kurang teliti, dan bisa menjadi arogan.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengguna`
--

CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `tanggal_lahir` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `data_sifat`
--
ALTER TABLE `data_sifat`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `data_sifat`
--
ALTER TABLE `data_sifat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
