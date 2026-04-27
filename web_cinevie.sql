-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Des 2023 pada 12.31
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `web_cinevie`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_genre`
--

CREATE TABLE `tbl_genre` (
  `id_genre` int(11) NOT NULL,
  `genre_type` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_genre`
--

INSERT INTO `tbl_genre` (`id_genre`, `genre_type`) VALUES
(1, 'Action'),
(2, 'Romance'),
(3, 'Horror'),
(4, 'Comedy');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_movies`
--

CREATE TABLE `tbl_movies` (
  `id_movie` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `price` varchar(20) NOT NULL,
  `id_producer` int(11) NOT NULL,
  `id_genre` int(11) NOT NULL,
  `id_studio` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_movies`
--

INSERT INTO `tbl_movies` (`id_movie`, `name`, `price`, `id_producer`, `id_genre`, `id_studio`) VALUES
(1, 'The Edi', 'Rp 50.000', 4, 2, 4),
(2, '172 Days', 'Rp 50.000', 2, 2, 1),
(3, 'Evil Dead Rise', 'Rp 50.000', 3, 3, 3),
(4, 'My Stupid Boss', 'Rp 50.000', 4, 4, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_producer`
--

CREATE TABLE `tbl_producer` (
  `id_producer` int(11) NOT NULL,
  `producer_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_producer`
--

INSERT INTO `tbl_producer` (`id_producer`, `producer_name`) VALUES
(1, 'Marvel Studio'),
(2, 'Starvision'),
(3, 'Warner Bros'),
(4, 'Falcon Pictures'),
(5, 'Columbia Pictures'),
(6, 'Pixar Studio');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_studio`
--

CREATE TABLE `tbl_studio` (
  `id_studio` int(11) NOT NULL,
  `studio_name` varchar(50) NOT NULL,
  `schedule` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_studio`
--

INSERT INTO `tbl_studio` (`id_studio`, `studio_name`, `schedule`) VALUES
(1, 'Regular', '09.00 WIB'),
(2, 'Satin', '13.00 WIB'),
(3, 'Velvet', '17.00 WIB'),
(4, 'Premiere', '21.00 WIB');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `level` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `birth_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_user`
--

INSERT INTO `tbl_user` (`id_user`, `username`, `password`, `level`, `first_name`, `last_name`, `birth_date`) VALUES
(1, 'admin', '202cb962ac59075b964b07152d234b70', 'administrator', 'Edi', 'Susanto', '2004-01-03');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbl_genre`
--
ALTER TABLE `tbl_genre`
  ADD PRIMARY KEY (`id_genre`);

--
-- Indeks untuk tabel `tbl_movies`
--
ALTER TABLE `tbl_movies`
  ADD PRIMARY KEY (`id_movie`);

--
-- Indeks untuk tabel `tbl_producer`
--
ALTER TABLE `tbl_producer`
  ADD PRIMARY KEY (`id_producer`);

--
-- Indeks untuk tabel `tbl_studio`
--
ALTER TABLE `tbl_studio`
  ADD PRIMARY KEY (`id_studio`);

--
-- Indeks untuk tabel `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbl_genre`
--
ALTER TABLE `tbl_genre`
  MODIFY `id_genre` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_producer`
--
ALTER TABLE `tbl_producer`
  MODIFY `id_producer` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_studio`
--
ALTER TABLE `tbl_studio`
  MODIFY `id_studio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
