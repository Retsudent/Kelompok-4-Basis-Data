-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 08, 2026 at 06:29 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem_sehatku`
--

-- --------------------------------------------------------

--
-- Table structure for table `evaluasi_kesehatan`
--

CREATE TABLE `evaluasi_kesehatan` (
  `id_evaluasi` int NOT NULL,
  `id_petugas` int NOT NULL,
  `periode_evaluasi` varchar(50) DEFAULT NULL,
  `kategori_keluhan` varchar(100) DEFAULT NULL,
  `hasil_evaluasi` text,
  `rekomendasi` text,
  `tanggal_evaluasi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `konten_edukasi`
--

CREATE TABLE `konten_edukasi` (
  `id_edukasi` int NOT NULL,
  `id_petugas` int NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi_materi` text NOT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `tanggal_publikasi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan_keluhan`
--

CREATE TABLE `laporan_keluhan` (
  `id_laporan` int NOT NULL,
  `id_pengguna` int NOT NULL,
  `jenis_keluhan` varchar(100) NOT NULL,
  `deskripsi` text,
  `detail_fasilitas` json DEFAULT NULL,
  `lokasi` varchar(150) DEFAULT NULL,
  `waktu_kejadian` datetime DEFAULT NULL,
  `tanggal_laporan` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` enum('menunggu','diproses','selesai','ditolak') DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `laporan_keluhan`
--

INSERT INTO `laporan_keluhan` (`id_laporan`, `id_pengguna`, `jenis_keluhan`, `deskripsi`, `detail_fasilitas`, `lokasi`, `waktu_kejadian`, `tanggal_laporan`, `status`) VALUES
(1, 1, 'Sanitasi Toilet', 'Toilet pria lantai 2 gedung kuliah kotor, bau menyengat, dan kran air mati', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran patah\", \"Kloset mampet\", \"Kunci pintu rusak\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan segera dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 2', NULL, '2026-11-01 20:40:27', 'diproses'),
(2, 1, 'Higienitas Kantin', 'Stan kantin 03 penyajian makanan tidak ditutup, banyak lalat, dan wastafel cuci berminyak', '{\"nama_stan\": \"Stan Makanan 03\", \"tingkat_urgensi\": \"Tinggi\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Banyak lalat\", \"Tempat cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Kurang Higienis\", \"tindakan_dibutuhkan\": \"Teguran sanitasi pengelola kantin dan penyemprotan lalat\"}', 'Kantin Utama Kampus (Stan 03)', NULL, '2026-11-01 20:40:27', 'diproses'),
(3, 1, 'Pengolahan Sampah', 'Bak sampah rusak menyebabkan tumpukan sampah plastik dan sisa makanan berserakan', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan kucing liar\", \"tingkat_urgensi\": \"Sedang\", \"volume_estimasi\": \"3 bak sampah besar\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah rusak\"}', 'Area Terbuka Belakang Gedung B', NULL, '2026-11-01 20:40:27', 'selesai'),
(4, 2, 'Sanitasi Toilet', 'Wastafel toilet wanita gedung rektorat bocor menimbulkan becek di lantai', '{\"pasokan_air\": \"Mengalir Lemah\", \"fasilitas_rusak\": [\"Pipa pembuangan wastafel bocor\"], \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"tindakan_dibutuhkan\": \"Penggantian pipa siphon wastafel\"}', 'Gedung Rektorat Lantai 1', NULL, '2026-11-01 20:40:27', 'menunggu'),
(5, 2, 'Drainase Lingkungan', 'Saluran drainase depan lab TRPL tersumbat sampah dan endapan lumpur berbau busuk', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pembersihan got drainase dan penaburan bubuk larvasida\"}', 'Depan Gedung Laboratorium TRPL', NULL, '2026-11-01 20:40:27', 'diproses'),
(6, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan lantai 2 perpustakaan tidak ada sabun dan tisu pengering', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu\"}', 'Gedung Perpustakaan Pusat Lantai 2', NULL, '2026-11-01 20:40:27', 'menunggu'),
(11, 5, 'Sanitasi Toilet', 'Kloset toilet asrama mahasiswa tersumbat parah dan air limbah meluap ke koridor', '{\"pasokan_air\": \"Mengalir Normal\", \"fasilitas_rusak\": [\"Kloset tersumbat parah\"], \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor / Meluap\", \"tindakan_dibutuhkan\": \"Pembersihan darurat dan penanganan pipa sedot WC\"}', 'Gedung Asrama Mahasiswa Blok A', NULL, '2026-11-10 02:27:57', 'menunggu'),
(13, 1, 'Kualitas Ruangan', 'Ruang kelas 301 berdebu tebal dan filter AC kotor berjamur menimbulkan bau apek', '{\"filter_ac\": \"Berjamur dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan secara menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 301', NULL, '2026-11-13 14:14:14', 'menunggu'),
(14, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-15 14:30:00', '2026-10-15 15:00:00', 'diproses'),
(15, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-10-15 21:30:00', '2026-10-15 22:00:00', 'selesai'),
(16, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-16 04:30:00', '2026-10-16 05:00:00', 'ditolak'),
(17, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-16 11:30:00', '2026-10-16 12:00:00', 'menunggu'),
(18, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-10-16 18:30:00', '2026-10-16 19:00:00', 'diproses'),
(19, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-17 01:30:00', '2026-10-17 02:00:00', 'selesai'),
(20, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-17 08:30:00', '2026-10-17 09:00:00', 'ditolak'),
(21, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-10-17 15:30:00', '2026-10-17 16:00:00', 'menunggu'),
(22, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-17 22:30:00', '2026-10-17 23:00:00', 'diproses'),
(23, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-18 05:30:00', '2026-10-18 06:00:00', 'selesai'),
(24, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-10-18 12:30:00', '2026-10-18 13:00:00', 'ditolak'),
(25, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-18 19:30:00', '2026-10-18 20:00:00', 'menunggu'),
(26, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-19 02:30:00', '2026-10-19 03:00:00', 'diproses'),
(27, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-10-19 09:30:00', '2026-10-19 10:00:00', 'selesai'),
(28, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-19 16:30:00', '2026-10-19 17:00:00', 'ditolak'),
(29, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-19 23:30:00', '2026-10-20 00:00:00', 'menunggu'),
(30, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-10-20 06:30:00', '2026-10-20 07:00:00', 'diproses'),
(31, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-20 13:30:00', '2026-10-20 14:00:00', 'selesai'),
(32, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-20 20:30:00', '2026-10-20 21:00:00', 'ditolak'),
(33, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-10-21 03:30:00', '2026-10-21 04:00:00', 'menunggu'),
(34, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-21 10:30:00', '2026-10-21 11:00:00', 'diproses'),
(35, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-21 17:30:00', '2026-10-21 18:00:00', 'selesai'),
(36, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-10-22 00:30:00', '2026-10-22 01:00:00', 'ditolak'),
(37, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-22 07:30:00', '2026-10-22 08:00:00', 'menunggu'),
(38, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-22 14:30:00', '2026-10-22 15:00:00', 'diproses'),
(39, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-10-22 21:30:00', '2026-10-22 22:00:00', 'selesai'),
(40, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-23 04:30:00', '2026-10-23 05:00:00', 'ditolak'),
(41, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-23 11:30:00', '2026-10-23 12:00:00', 'menunggu'),
(42, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-10-23 18:30:00', '2026-10-23 19:00:00', 'diproses'),
(43, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-24 01:30:00', '2026-10-24 02:00:00', 'selesai'),
(44, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-24 08:30:00', '2026-10-24 09:00:00', 'ditolak'),
(45, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-10-24 15:30:00', '2026-10-24 16:00:00', 'menunggu'),
(46, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-24 22:30:00', '2026-10-24 23:00:00', 'diproses'),
(47, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-25 05:30:00', '2026-10-25 06:00:00', 'selesai'),
(48, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-10-25 12:30:00', '2026-10-25 13:00:00', 'ditolak'),
(49, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-25 19:30:00', '2026-10-25 20:00:00', 'menunggu'),
(50, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-26 02:30:00', '2026-10-26 03:00:00', 'diproses'),
(51, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-10-26 09:30:00', '2026-10-26 10:00:00', 'selesai'),
(52, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-26 16:30:00', '2026-10-26 17:00:00', 'ditolak'),
(53, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-26 23:30:00', '2026-10-27 00:00:00', 'menunggu'),
(54, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-10-27 06:30:00', '2026-10-27 07:00:00', 'diproses'),
(55, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-27 13:30:00', '2026-10-27 14:00:00', 'selesai'),
(56, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-27 20:30:00', '2026-10-27 21:00:00', 'ditolak'),
(57, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-10-28 03:30:00', '2026-10-28 04:00:00', 'menunggu'),
(58, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-28 10:30:00', '2026-10-28 11:00:00', 'diproses'),
(59, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-28 17:30:00', '2026-10-28 18:00:00', 'selesai'),
(60, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-10-29 00:30:00', '2026-10-29 01:00:00', 'ditolak'),
(61, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-29 07:30:00', '2026-10-29 08:00:00', 'menunggu'),
(62, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-29 14:30:00', '2026-10-29 15:00:00', 'diproses'),
(63, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-10-29 21:30:00', '2026-10-29 22:00:00', 'selesai'),
(64, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-30 04:30:00', '2026-10-30 05:00:00', 'ditolak'),
(65, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-10-30 11:30:00', '2026-10-30 12:00:00', 'menunggu'),
(66, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-10-30 18:30:00', '2026-10-30 19:00:00', 'diproses'),
(67, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-10-31 01:30:00', '2026-10-31 02:00:00', 'selesai'),
(68, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-10-31 08:30:00', '2026-10-31 09:00:00', 'ditolak'),
(69, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-10-31 15:30:00', '2026-10-31 16:00:00', 'menunggu'),
(70, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-10-31 22:30:00', '2026-10-31 23:00:00', 'diproses'),
(71, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-01 05:30:00', '2026-11-01 06:00:00', 'selesai'),
(72, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-01 12:30:00', '2026-11-01 13:00:00', 'ditolak'),
(73, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-01 19:30:00', '2026-11-01 20:00:00', 'menunggu'),
(74, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-02 02:30:00', '2026-11-02 03:00:00', 'diproses'),
(75, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-02 09:30:00', '2026-11-02 10:00:00', 'selesai'),
(76, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-02 16:30:00', '2026-11-02 17:00:00', 'ditolak'),
(77, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-02 23:30:00', '2026-11-03 00:00:00', 'menunggu'),
(78, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-03 06:30:00', '2026-11-03 07:00:00', 'diproses'),
(79, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-03 13:30:00', '2026-11-03 14:00:00', 'selesai'),
(80, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-03 20:30:00', '2026-11-03 21:00:00', 'ditolak'),
(81, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-04 03:30:00', '2026-11-04 04:00:00', 'menunggu'),
(82, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-04 10:30:00', '2026-11-04 11:00:00', 'diproses'),
(83, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-04 17:30:00', '2026-11-04 18:00:00', 'selesai'),
(84, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-05 00:30:00', '2026-11-05 01:00:00', 'ditolak'),
(85, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-05 07:30:00', '2026-11-05 08:00:00', 'menunggu'),
(86, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-05 14:30:00', '2026-11-05 15:00:00', 'diproses'),
(87, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-05 21:30:00', '2026-11-05 22:00:00', 'selesai'),
(88, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-06 04:30:00', '2026-11-06 05:00:00', 'ditolak'),
(89, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-06 11:30:00', '2026-11-06 12:00:00', 'menunggu'),
(90, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-06 18:30:00', '2026-11-06 19:00:00', 'diproses'),
(91, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-07 01:30:00', '2026-11-07 02:00:00', 'selesai'),
(92, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-07 08:30:00', '2026-11-07 09:00:00', 'ditolak'),
(93, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-07 15:30:00', '2026-11-07 16:00:00', 'menunggu'),
(94, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-07 22:30:00', '2026-11-07 23:00:00', 'diproses'),
(95, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-08 05:30:00', '2026-11-08 06:00:00', 'selesai'),
(96, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-08 12:30:00', '2026-11-08 13:00:00', 'ditolak'),
(97, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-08 19:30:00', '2026-11-08 20:00:00', 'menunggu'),
(98, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-09 02:30:00', '2026-11-09 03:00:00', 'diproses'),
(99, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-09 09:30:00', '2026-11-09 10:00:00', 'selesai'),
(100, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-09 16:30:00', '2026-11-09 17:00:00', 'ditolak'),
(101, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-09 23:30:00', '2026-11-10 00:00:00', 'menunggu'),
(102, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-10 06:30:00', '2026-11-10 07:00:00', 'diproses');
INSERT INTO `laporan_keluhan` (`id_laporan`, `id_pengguna`, `jenis_keluhan`, `deskripsi`, `detail_fasilitas`, `lokasi`, `waktu_kejadian`, `tanggal_laporan`, `status`) VALUES
(103, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-10 13:30:00', '2026-11-10 14:00:00', 'selesai'),
(104, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-10 20:30:00', '2026-11-10 21:00:00', 'ditolak'),
(105, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-11 03:30:00', '2026-11-11 04:00:00', 'menunggu'),
(106, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-11 10:30:00', '2026-11-11 11:00:00', 'diproses'),
(107, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-11 17:30:00', '2026-11-11 18:00:00', 'selesai'),
(108, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-12 00:30:00', '2026-11-12 01:00:00', 'ditolak'),
(109, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-12 07:30:00', '2026-11-12 08:00:00', 'menunggu'),
(110, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-12 14:30:00', '2026-11-12 15:00:00', 'diproses'),
(111, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-12 21:30:00', '2026-11-12 22:00:00', 'selesai'),
(112, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-13 04:30:00', '2026-11-13 05:00:00', 'ditolak'),
(113, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-13 11:30:00', '2026-11-13 12:00:00', 'menunggu'),
(114, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-13 18:30:00', '2026-11-13 19:00:00', 'diproses'),
(115, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-14 01:30:00', '2026-11-14 02:00:00', 'selesai'),
(116, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-14 08:30:00', '2026-11-14 09:00:00', 'ditolak'),
(117, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-14 15:30:00', '2026-11-14 16:00:00', 'menunggu'),
(118, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-14 22:30:00', '2026-11-14 23:00:00', 'diproses'),
(119, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-15 05:30:00', '2026-11-15 06:00:00', 'selesai'),
(120, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-15 12:30:00', '2026-11-15 13:00:00', 'ditolak'),
(121, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-15 19:30:00', '2026-11-15 20:00:00', 'menunggu'),
(122, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-16 02:30:00', '2026-11-16 03:00:00', 'diproses'),
(123, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-16 09:30:00', '2026-11-16 10:00:00', 'selesai'),
(124, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-16 16:30:00', '2026-11-16 17:00:00', 'ditolak'),
(125, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-16 23:30:00', '2026-11-17 00:00:00', 'menunggu'),
(126, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-17 06:30:00', '2026-11-17 07:00:00', 'diproses'),
(127, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-17 13:30:00', '2026-11-17 14:00:00', 'selesai'),
(128, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-17 20:30:00', '2026-11-17 21:00:00', 'ditolak'),
(129, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-18 03:30:00', '2026-11-18 04:00:00', 'menunggu'),
(130, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-18 10:30:00', '2026-11-18 11:00:00', 'diproses'),
(131, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-18 17:30:00', '2026-11-18 18:00:00', 'selesai'),
(132, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-19 00:30:00', '2026-11-19 01:00:00', 'ditolak'),
(133, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-19 07:30:00', '2026-11-19 08:00:00', 'menunggu'),
(134, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-19 14:30:00', '2026-11-19 15:00:00', 'diproses'),
(135, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-19 21:30:00', '2026-11-19 22:00:00', 'selesai'),
(136, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-20 04:30:00', '2026-11-20 05:00:00', 'ditolak'),
(137, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-20 11:30:00', '2026-11-20 12:00:00', 'menunggu'),
(138, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-20 18:30:00', '2026-11-20 19:00:00', 'diproses'),
(139, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-21 01:30:00', '2026-11-21 02:00:00', 'selesai'),
(140, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-21 08:30:00', '2026-11-21 09:00:00', 'ditolak'),
(141, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-21 15:30:00', '2026-11-21 16:00:00', 'menunggu'),
(142, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-21 22:30:00', '2026-11-21 23:00:00', 'diproses'),
(143, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-22 05:30:00', '2026-11-22 06:00:00', 'selesai'),
(144, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-22 12:30:00', '2026-11-22 13:00:00', 'ditolak'),
(145, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-22 19:30:00', '2026-11-22 20:00:00', 'menunggu'),
(146, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-23 02:30:00', '2026-11-23 03:00:00', 'diproses'),
(147, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-23 09:30:00', '2026-11-23 10:00:00', 'selesai'),
(148, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-23 16:30:00', '2026-11-23 17:00:00', 'ditolak'),
(149, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-23 23:30:00', '2026-11-24 00:00:00', 'menunggu'),
(150, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-24 06:30:00', '2026-11-24 07:00:00', 'diproses'),
(151, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-24 13:30:00', '2026-11-24 14:00:00', 'selesai'),
(152, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-24 20:30:00', '2026-11-24 21:00:00', 'ditolak'),
(153, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-25 03:30:00', '2026-11-25 04:00:00', 'menunggu'),
(154, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-25 10:30:00', '2026-11-25 11:00:00', 'diproses'),
(155, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-25 17:30:00', '2026-11-25 18:00:00', 'selesai'),
(156, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-26 00:30:00', '2026-11-26 01:00:00', 'ditolak'),
(157, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-26 07:30:00', '2026-11-26 08:00:00', 'menunggu'),
(158, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-26 14:30:00', '2026-11-26 15:00:00', 'diproses'),
(159, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-26 21:30:00', '2026-11-26 22:00:00', 'selesai'),
(160, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-27 04:30:00', '2026-11-27 05:00:00', 'ditolak'),
(161, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-27 11:30:00', '2026-11-27 12:00:00', 'menunggu'),
(162, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-11-27 18:30:00', '2026-11-27 19:00:00', 'diproses'),
(163, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-28 01:30:00', '2026-11-28 02:00:00', 'selesai'),
(164, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-28 08:30:00', '2026-11-28 09:00:00', 'ditolak'),
(165, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-11-28 15:30:00', '2026-11-28 16:00:00', 'menunggu'),
(166, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-28 22:30:00', '2026-11-28 23:00:00', 'diproses'),
(167, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-29 05:30:00', '2026-11-29 06:00:00', 'selesai'),
(168, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-11-29 12:30:00', '2026-11-29 13:00:00', 'ditolak'),
(169, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-11-29 19:30:00', '2026-11-29 20:00:00', 'menunggu'),
(170, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-11-30 02:30:00', '2026-11-30 03:00:00', 'diproses'),
(171, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-11-30 09:30:00', '2026-11-30 10:00:00', 'selesai'),
(172, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-11-30 16:30:00', '2026-11-30 17:00:00', 'ditolak'),
(173, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-11-30 23:30:00', '2026-12-01 00:00:00', 'menunggu'),
(174, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-12-01 06:30:00', '2026-12-01 07:00:00', 'diproses'),
(175, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-12-01 13:30:00', '2026-12-01 14:00:00', 'selesai'),
(176, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-12-01 20:30:00', '2026-12-01 21:00:00', 'ditolak'),
(177, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-12-02 03:30:00', '2026-12-02 04:00:00', 'menunggu'),
(178, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-12-02 10:30:00', '2026-12-02 11:00:00', 'diproses'),
(179, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-12-02 17:30:00', '2026-12-02 18:00:00', 'selesai'),
(180, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-12-03 00:30:00', '2026-12-03 01:00:00', 'ditolak'),
(181, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-12-03 07:30:00', '2026-12-03 08:00:00', 'menunggu'),
(182, 2, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-12-03 14:30:00', '2026-12-03 15:00:00', 'diproses'),
(183, 3, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung C', '2026-12-03 21:30:00', '2026-12-03 22:00:00', 'selesai'),
(184, 5, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-12-04 04:30:00', '2026-12-04 05:00:00', 'ditolak'),
(185, 1, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-12-04 11:30:00', '2026-12-04 12:00:00', 'menunggu'),
(186, 2, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 106', '2026-12-04 18:30:00', '2026-12-04 19:00:00', 'diproses'),
(187, 3, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-12-05 01:30:00', '2026-12-05 02:00:00', 'selesai'),
(188, 5, 'Higienitas Kantin', 'Tempat cuci piring kantin berminyak serta saluran air berbau tidak sedap', '{\"nama_stan\": \"Stan Makanan 02\", \"tingkat_urgensi\": \"Sedang\", \"masalah_sanitasi\": [\"Makanan tidak ditutup\", \"Area cuci piring berminyak\"], \"kategori_fasilitas\": \"Kantin & Makanan\", \"kondisi_kebersihan\": \"Perlu Pembersihan\", \"tindakan_dibutuhkan\": \"Pembinaan sanitasi pengelola kantin dan pembersihan area makan\"}', 'Kantin Utama Kampus (Stan 02)', '2026-12-05 08:30:00', '2026-12-05 09:00:00', 'ditolak'),
(189, 1, 'Pengolahan Sampah', 'Tumpukan sampah sisa makanan belum diangkut dan mengundang lalat', '{\"jenis_limbah\": [\"Sampah organik sisa makanan\", \"Kemasan plastik\"], \"potensi_vektor\": \"Lalat dan serangga\", \"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Pengolahan Sampah\", \"kondisi_kebersihan\": \"Menumpuk dan Berbau\", \"tindakan_dibutuhkan\": \"Pengangkutan sampah berkala dan penggantian bak sampah\"}', 'Area Terbuka Belakang Gedung A', '2026-12-05 15:30:00', '2026-12-05 16:00:00', 'menunggu'),
(190, 2, 'Drainase Lingkungan', 'Saluran drainase tersumbat sampah daun dan endapan lumpur berbau', '{\"genangan_air\": true, \"potensi_vektor\": \"Jentik nyamuk demam berdarah (DBD)\", \"tingkat_urgensi\": \"Tinggi\", \"kategori_fasilitas\": \"Drainase & Lingkungan\", \"kondisi_kebersihan\": \"Tersumbat Lumpur & Sampah\", \"tindakan_dibutuhkan\": \"Pengerukan endapan got drainase dan penaburan larvasida\"}', 'Depan Gedung Laboratorium TRPL', '2026-12-05 22:30:00', '2026-12-05 23:00:00', 'diproses'),
(191, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan di koridor gedung dalam kondisi kotor dan keran macet', '{\"tingkat_urgensi\": \"Rendah\", \"kategori_fasilitas\": \"Fasilitas Kebersihan\", \"kondisi_kebersihan\": \"Cukup Bersih\", \"perlengkapan_kurang\": [\"Sabun cair cuci tangan\", \"Tisu pengering\"], \"tindakan_dibutuhkan\": \"Pengisian ulang sabun cuci tangan dan tisu pengering\"}', 'Gedung Perpustakaan Pusat Lantai 2', '2026-12-06 05:30:00', '2026-12-06 06:00:00', 'selesai'),
(192, 5, 'Kualitas Ruangan', 'Lantai ruang belajar kotor dan jendela sulit dibuka untuk ventilasi', '{\"filter_ac\": \"Berdebu dan kotor\", \"tingkat_urgensi\": \"Sedang\", \"gangguan_kesehatan\": \"Memicu bersin dan alergi mahasiswa\", \"kategori_fasilitas\": \"Kualitas Ruangan\", \"kondisi_kebersihan\": \"Berdebu dan Lembab\", \"tindakan_dibutuhkan\": \"Service cuci AC dan pembersihan ruangan menyeluruh\"}', 'Gedung Kuliah Lantai 3 Ruang 112', '2026-12-06 12:30:00', '2026-12-06 13:00:00', 'ditolak'),
(193, 1, 'Sanitasi Toilet', 'Toilet mahasiswa kotor, bau menyengat, dan kran air tidak mengalir lancar', '{\"pasokan_air\": \"Mati / Kosong\", \"fasilitas_rusak\": [\"Kran air\", \"Saluran pembuangan\"], \"tingkat_urgensi\": \"Sangat Darurat / Kritis\", \"kategori_fasilitas\": \"Sanitasi & Toilet\", \"kondisi_kebersihan\": \"Sangat Kotor\", \"tindakan_dibutuhkan\": \"Pembersihan menyeluruh dan perbaikan instalasi pipa air\"}', 'Gedung Kuliah Terpadu Lantai 1', '2026-12-06 19:30:00', '2026-12-06 20:00:00', 'menunggu'),
(269, 5, 'Sanitasi Toilet', 'Kran wastafel toilet lantai 1 gedung kuliah B bocor dan air menggenang di lantai', '{\"tingkat_urgensi\": \"Sedang\", \"kategori_fasilitas\": \"Sanitasi & Toilet\"}', 'Gedung Kuliah B Lantai 1', '2026-12-06 09:00:00', '2026-12-07 21:35:05', 'selesai');

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notifikasi` int NOT NULL,
  `id_pengguna` int NOT NULL,
  `id_laporan` int DEFAULT NULL,
  `judul_notifikasi` varchar(200) NOT NULL,
  `isi_notifikasi` text,
  `tanggal_dibuat` datetime DEFAULT CURRENT_TIMESTAMP,
  `status_baca` enum('belum_dibaca','sudah_dibaca') DEFAULT 'belum_dibaca'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `nim_nip` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `peran` enum('mahasiswa','petugas','admin') NOT NULL,
  `tanggal_daftar` datetime DEFAULT CURRENT_TIMESTAMP,
  `total_laporan` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `nama`, `email`, `nim_nip`, `password`, `peran`, `tanggal_daftar`, `total_laporan`) VALUES
(1, 'Andi', 'andi@gmail.com', '2301001', '12345', 'mahasiswa', '2026-11-01 20:40:27', 3),
(2, 'Budi', 'budi@gmail.com', '2301002', '12345', 'mahasiswa', '2026-11-01 20:40:27', 2),
(3, 'Citra', 'citra@gmail.com', '2301003', '12345', 'mahasiswa', '2026-11-01 20:40:27', 1),
(4, 'Admin', 'admin@gmail.com', 'ADM001', '12345', 'admin', '2026-11-01 20:40:27', 0),
(5, 'Doni', 'doni@gmail.com', '2301004', '12345', 'mahasiswa', '2026-11-10 01:47:17', 0),
(6, 'Eka Pratama', 'eka.pratama@gmail.com', '2301005', '12345', 'mahasiswa', '2026-12-07 20:07:47', 0),
(7, 'Farah Nabila', 'farah.nabila@gmail.com', '2301006', '12345', 'mahasiswa', '2026-12-07 20:07:47', 0),
(8, 'Gilang Ramadhan', 'gilang.ramadhan@gmail.com', '2301007', '12345', 'mahasiswa', '2026-12-07 20:07:47', 0),
(9, 'Hana Pertiwi', 'hana.pertiwi@gmail.com', '2301008', '12345', 'mahasiswa', '2026-12-07 20:07:47', 0),
(10, 'Petugas Kebersihan', 'petugas.sanitasi@gmail.com', 'PTG001', '12345', 'petugas', '2026-12-07 20:07:47', 0);

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_status_laporan`
--

CREATE TABLE `riwayat_status_laporan` (
  `id_riwayat` int NOT NULL,
  `id_laporan` int NOT NULL,
  `id_pengguna` int NOT NULL,
  `status_sebelumnya` varchar(50) DEFAULT NULL,
  `status_baru` varchar(50) NOT NULL,
  `tanggal_perubahan` datetime DEFAULT CURRENT_TIMESTAMP,
  `catatan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `riwayat_status_laporan`
--

INSERT INTO `riwayat_status_laporan` (`id_riwayat`, `id_laporan`, `id_pengguna`, `status_sebelumnya`, `status_baru`, `tanggal_perubahan`, `catatan`) VALUES
(212, 1, 1, 'menunggu', 'diproses', '2026-11-02 15:50:57', 'Petugas kebersihan dan teknisi pipa air sedang menuju lokasi toilet Gedung Kuliah Lt 2'),
(234, 2, 1, 'diproses', 'selesai', '2026-11-02 15:55:59', 'Pembersihan stan kantin dan penyemprotan lalat telah selesai dilaksanakan oleh tim kebersihan'),
(255, 3, 2, 'menunggu', 'diproses', '2026-11-03 15:50:57', 'Petugas kebersihan kampus sedang melakukan pengangkutan tumpukan sampah ke TPS utama'),
(256, 4, 2, 'diproses', 'selesai', '2026-11-03 15:55:59', 'Perbaikan pipa saluran pembuangan wastafel toilet rektorat telah rampung dan tidak bocor lagi'),
(257, 5, 3, 'menunggu', 'selesai', '2026-12-04 15:50:57', 'Pengerukan endapan lumpur got dan pembersihan sampah plastik drainase telah tuntas'),
(258, 6, 3, 'menunggu', 'selesai', '2026-12-04 15:55:59', 'Pengisian ulang sabun cuci tangan dan tisu pada wastafel perpustakaan telah selesai dilakukan'),
(259, 14, 4, 'menunggu', 'diproses', '2026-10-15 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(260, 15, 4, 'menunggu', 'selesai', '2026-10-16 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(261, 16, 4, 'menunggu', 'ditolak', '2026-10-16 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(262, 18, 4, 'menunggu', 'diproses', '2026-10-17 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(263, 19, 4, 'menunggu', 'selesai', '2026-10-17 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(264, 20, 4, 'menunggu', 'ditolak', '2026-10-17 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(265, 22, 4, 'menunggu', 'diproses', '2026-10-18 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(266, 23, 4, 'menunggu', 'selesai', '2026-10-18 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(267, 24, 4, 'menunggu', 'ditolak', '2026-10-18 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(268, 26, 4, 'menunggu', 'diproses', '2026-10-19 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(269, 27, 4, 'menunggu', 'selesai', '2026-10-19 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(270, 28, 4, 'menunggu', 'ditolak', '2026-10-19 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(271, 30, 4, 'menunggu', 'diproses', '2026-10-20 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(272, 31, 4, 'menunggu', 'selesai', '2026-10-20 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(273, 32, 4, 'menunggu', 'ditolak', '2026-10-21 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(274, 34, 4, 'menunggu', 'diproses', '2026-10-21 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(275, 35, 4, 'menunggu', 'selesai', '2026-10-21 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(276, 36, 4, 'menunggu', 'ditolak', '2026-10-22 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(277, 38, 4, 'menunggu', 'diproses', '2026-10-22 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(278, 39, 4, 'menunggu', 'selesai', '2026-10-23 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(279, 40, 4, 'menunggu', 'ditolak', '2026-10-23 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(280, 42, 4, 'menunggu', 'diproses', '2026-10-24 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(281, 43, 4, 'menunggu', 'selesai', '2026-10-24 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(282, 44, 4, 'menunggu', 'ditolak', '2026-10-24 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(283, 46, 4, 'menunggu', 'diproses', '2026-10-25 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(284, 47, 4, 'menunggu', 'selesai', '2026-10-25 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(285, 48, 4, 'menunggu', 'ditolak', '2026-10-25 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(286, 50, 4, 'menunggu', 'diproses', '2026-10-26 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(287, 51, 4, 'menunggu', 'selesai', '2026-10-26 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(288, 52, 4, 'menunggu', 'ditolak', '2026-10-26 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(289, 54, 4, 'menunggu', 'diproses', '2026-10-27 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(290, 55, 4, 'menunggu', 'selesai', '2026-10-27 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(291, 56, 4, 'menunggu', 'ditolak', '2026-10-28 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(292, 58, 4, 'menunggu', 'diproses', '2026-10-28 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(293, 59, 4, 'menunggu', 'selesai', '2026-10-28 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(294, 60, 4, 'menunggu', 'ditolak', '2026-10-29 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(295, 62, 4, 'menunggu', 'diproses', '2026-10-29 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(296, 63, 4, 'menunggu', 'selesai', '2026-10-30 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(297, 64, 4, 'menunggu', 'ditolak', '2026-10-30 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(298, 66, 4, 'menunggu', 'diproses', '2026-10-31 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(299, 67, 4, 'menunggu', 'selesai', '2026-10-31 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(300, 68, 4, 'menunggu', 'ditolak', '2026-10-31 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(301, 70, 4, 'menunggu', 'diproses', '2026-11-01 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(302, 71, 4, 'menunggu', 'selesai', '2026-11-01 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(303, 72, 4, 'menunggu', 'ditolak', '2026-11-01 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(304, 74, 4, 'menunggu', 'diproses', '2026-11-02 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(305, 75, 4, 'menunggu', 'selesai', '2026-11-02 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(306, 76, 4, 'menunggu', 'ditolak', '2026-11-02 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(307, 78, 4, 'menunggu', 'diproses', '2026-11-03 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(308, 79, 4, 'menunggu', 'selesai', '2026-11-03 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(309, 80, 4, 'menunggu', 'ditolak', '2026-11-04 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(310, 82, 4, 'menunggu', 'diproses', '2026-11-04 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(311, 83, 4, 'menunggu', 'selesai', '2026-11-04 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(312, 84, 4, 'menunggu', 'ditolak', '2026-11-05 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(313, 86, 4, 'menunggu', 'diproses', '2026-11-05 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(314, 87, 4, 'menunggu', 'selesai', '2026-11-06 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(315, 88, 4, 'menunggu', 'ditolak', '2026-11-06 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(316, 90, 4, 'menunggu', 'diproses', '2026-11-07 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(317, 91, 4, 'menunggu', 'selesai', '2026-11-07 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(318, 92, 4, 'menunggu', 'ditolak', '2026-11-07 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(319, 94, 4, 'menunggu', 'diproses', '2026-11-08 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(320, 95, 4, 'menunggu', 'selesai', '2026-11-08 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(321, 96, 4, 'menunggu', 'ditolak', '2026-11-08 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(322, 98, 4, 'menunggu', 'diproses', '2026-11-09 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(323, 99, 4, 'menunggu', 'selesai', '2026-11-09 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(324, 100, 4, 'menunggu', 'ditolak', '2026-11-09 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(325, 102, 4, 'menunggu', 'diproses', '2026-11-10 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(326, 103, 4, 'menunggu', 'selesai', '2026-11-10 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(327, 104, 4, 'menunggu', 'ditolak', '2026-11-11 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(328, 106, 4, 'menunggu', 'diproses', '2026-11-11 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(329, 107, 4, 'menunggu', 'selesai', '2026-11-11 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(330, 108, 4, 'menunggu', 'ditolak', '2026-11-12 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(331, 110, 4, 'menunggu', 'diproses', '2026-11-12 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(332, 111, 4, 'menunggu', 'selesai', '2026-11-13 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(333, 112, 4, 'menunggu', 'ditolak', '2026-11-13 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(334, 114, 4, 'menunggu', 'diproses', '2026-11-14 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(335, 115, 4, 'menunggu', 'selesai', '2026-11-14 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(336, 116, 4, 'menunggu', 'ditolak', '2026-11-14 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(337, 118, 4, 'menunggu', 'diproses', '2026-11-15 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(338, 119, 4, 'menunggu', 'selesai', '2026-11-15 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(339, 120, 4, 'menunggu', 'ditolak', '2026-11-15 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(340, 122, 4, 'menunggu', 'diproses', '2026-11-16 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(341, 123, 4, 'menunggu', 'selesai', '2026-11-16 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(342, 124, 4, 'menunggu', 'ditolak', '2026-11-16 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(343, 126, 4, 'menunggu', 'diproses', '2026-11-17 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(344, 127, 4, 'menunggu', 'selesai', '2026-11-17 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(345, 128, 4, 'menunggu', 'ditolak', '2026-11-18 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(346, 130, 4, 'menunggu', 'diproses', '2026-11-18 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(347, 131, 4, 'menunggu', 'selesai', '2026-11-18 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(348, 132, 4, 'menunggu', 'ditolak', '2026-11-19 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(349, 134, 4, 'menunggu', 'diproses', '2026-11-19 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(350, 135, 4, 'menunggu', 'selesai', '2026-11-20 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(351, 136, 4, 'menunggu', 'ditolak', '2026-11-20 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(352, 138, 4, 'menunggu', 'diproses', '2026-11-21 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(353, 139, 4, 'menunggu', 'selesai', '2026-11-21 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(354, 140, 4, 'menunggu', 'ditolak', '2026-11-21 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(355, 142, 4, 'menunggu', 'diproses', '2026-11-22 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(356, 143, 4, 'menunggu', 'selesai', '2026-11-22 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(357, 144, 4, 'menunggu', 'ditolak', '2026-11-22 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(358, 146, 4, 'menunggu', 'diproses', '2026-11-23 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(359, 147, 4, 'menunggu', 'selesai', '2026-11-23 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(360, 148, 4, 'menunggu', 'ditolak', '2026-11-23 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(361, 150, 4, 'menunggu', 'diproses', '2026-11-24 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(362, 151, 4, 'menunggu', 'selesai', '2026-11-24 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(363, 152, 4, 'menunggu', 'ditolak', '2026-11-25 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(364, 154, 4, 'menunggu', 'diproses', '2026-11-25 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(365, 155, 4, 'menunggu', 'selesai', '2026-11-25 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(366, 156, 4, 'menunggu', 'ditolak', '2026-11-26 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(367, 158, 4, 'menunggu', 'diproses', '2026-11-26 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(368, 159, 4, 'menunggu', 'selesai', '2026-11-27 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(369, 160, 4, 'menunggu', 'ditolak', '2026-11-27 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(370, 162, 4, 'menunggu', 'diproses', '2026-11-28 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(371, 163, 4, 'menunggu', 'selesai', '2026-11-28 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(372, 164, 4, 'menunggu', 'ditolak', '2026-11-28 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(373, 166, 4, 'menunggu', 'diproses', '2026-11-29 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(374, 167, 4, 'menunggu', 'selesai', '2026-11-29 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(375, 168, 4, 'menunggu', 'ditolak', '2026-11-29 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(376, 170, 4, 'menunggu', 'diproses', '2026-11-30 08:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(377, 171, 4, 'menunggu', 'selesai', '2026-11-30 15:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(378, 172, 4, 'menunggu', 'ditolak', '2026-11-30 22:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(379, 174, 4, 'menunggu', 'diproses', '2026-12-01 12:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(380, 175, 4, 'menunggu', 'selesai', '2026-12-01 19:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(381, 176, 4, 'menunggu', 'ditolak', '2026-12-02 02:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(382, 178, 4, 'menunggu', 'diproses', '2026-12-02 16:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(383, 179, 4, 'menunggu', 'selesai', '2026-12-02 23:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(384, 180, 4, 'menunggu', 'ditolak', '2026-12-03 06:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(385, 182, 4, 'menunggu', 'diproses', '2026-12-03 20:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(386, 183, 4, 'menunggu', 'selesai', '2026-12-04 03:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(387, 184, 4, 'menunggu', 'ditolak', '2026-12-04 10:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(388, 186, 4, 'menunggu', 'diproses', '2026-12-05 00:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(389, 187, 4, 'menunggu', 'selesai', '2026-12-05 07:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(390, 188, 4, 'menunggu', 'ditolak', '2026-12-05 14:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(391, 190, 4, 'menunggu', 'diproses', '2026-12-06 04:00:00', 'Petugas kebersihan dan teknisi terkait sedang menuju lokasi untuk penanganan'),
(392, 191, 4, 'menunggu', 'selesai', '2026-12-06 11:00:00', 'Penanganan dan perbaikan fasilitas di lokasi telah selesai dilaksanakan dengan baik'),
(393, 192, 4, 'menunggu', 'ditolak', '2026-12-06 18:00:00', 'Laporan ditolak setelah hasil verifikasi admin menyatakan kondisi tidak sesuai atau duplikat'),
(514, 269, 4, 'diproses', 'selesai', '2026-12-07 21:55:28', 'Penggantian seal kran wastafel selesai dikerjakan');

-- --------------------------------------------------------

--
-- Table structure for table `tindak_lanjut`
--

CREATE TABLE `tindak_lanjut` (
  `id_tindak_lanjut` int NOT NULL,
  `id_laporan` int NOT NULL,
  `id_petugas` int NOT NULL,
  `tanggal_penanganan` datetime DEFAULT NULL,
  `catatan_perbaikan` text,
  `status_akhir` enum('selesai','belum_selesai') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `verifikasi_laporan`
--

CREATE TABLE `verifikasi_laporan` (
  `id_verifikasi` int NOT NULL,
  `id_laporan` int NOT NULL,
  `id_admin` int NOT NULL,
  `tanggal_verifikasi` datetime DEFAULT CURRENT_TIMESTAMP,
  `hasil_verifikasi` enum('disetujui','ditolak') NOT NULL,
  `catatan_verifikasi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `verifikasi_laporan`
--

INSERT INTO `verifikasi_laporan` (`id_verifikasi`, `id_laporan`, `id_admin`, `tanggal_verifikasi`, `hasil_verifikasi`, `catatan_verifikasi`) VALUES
(123456, 1, 4, '2026-11-02 15:50:43', 'disetujui', 'Laporan kerusakan fasilitas valid, telah dikoordinasikan ke tim sarana prasarana dan teknisi pipa'),
(345678, 2, 4, '2026-11-02 15:55:57', 'disetujui', 'Laporan higienitas valid, surat peringatan sanitasi diterbitkan untuk pengelola stan kantin 03'),
(543326, 3, 4, '2026-12-04 15:50:57', 'disetujui', 'Titik tumpukan sampah diverifikasi, pengangkutan sampah ke TPS utama kampus dijadwalkan sore ini'),
(543327, 4, 4, '2026-11-03 15:54:00', 'disetujui', 'Laporan wastafel bocor diverifikasi, suku cadang pipa pengganti telah disiapkan bagian logistik'),
(543328, 5, 4, '2026-11-04 15:52:00', 'disetujui', 'Laporan selokan tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan lumpur got'),
(543329, 6, 4, '2026-11-04 15:54:00', 'disetujui', 'Laporan fasilitas kebersihan diverifikasi, logistik sabun cair dan tisu telah disetujui untuk di-refill'),
(543330, 14, 4, '2026-10-15 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543331, 15, 4, '2026-10-16 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543332, 16, 4, '2026-10-16 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543333, 18, 4, '2026-10-16 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543334, 19, 4, '2026-10-17 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543335, 20, 4, '2026-10-17 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543336, 22, 4, '2026-10-18 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543337, 23, 4, '2026-10-18 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543338, 24, 4, '2026-10-18 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543339, 26, 4, '2026-10-19 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543340, 27, 4, '2026-10-19 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543341, 28, 4, '2026-10-19 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543342, 30, 4, '2026-10-20 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543343, 31, 4, '2026-10-20 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543344, 32, 4, '2026-10-21 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543345, 34, 4, '2026-10-21 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543346, 35, 4, '2026-10-21 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543347, 36, 4, '2026-10-22 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543348, 38, 4, '2026-10-22 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543349, 39, 4, '2026-10-23 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543350, 40, 4, '2026-10-23 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543351, 42, 4, '2026-10-23 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543352, 43, 4, '2026-10-24 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543353, 44, 4, '2026-10-24 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543354, 46, 4, '2026-10-25 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543355, 47, 4, '2026-10-25 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543356, 48, 4, '2026-10-25 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543357, 50, 4, '2026-10-26 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543358, 51, 4, '2026-10-26 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543359, 52, 4, '2026-10-26 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543360, 54, 4, '2026-10-27 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543361, 55, 4, '2026-10-27 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543362, 56, 4, '2026-10-28 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543363, 58, 4, '2026-10-28 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543364, 59, 4, '2026-10-28 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543365, 60, 4, '2026-10-29 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543366, 62, 4, '2026-10-29 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543367, 63, 4, '2026-10-30 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543368, 64, 4, '2026-10-30 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543369, 66, 4, '2026-10-30 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543370, 67, 4, '2026-10-31 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543371, 68, 4, '2026-10-31 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543372, 70, 4, '2026-11-01 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543373, 71, 4, '2026-11-01 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543374, 72, 4, '2026-11-01 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543375, 74, 4, '2026-11-02 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543376, 75, 4, '2026-11-02 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543377, 76, 4, '2026-11-02 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543378, 78, 4, '2026-11-03 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543379, 79, 4, '2026-11-03 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543380, 80, 4, '2026-11-04 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543381, 82, 4, '2026-11-04 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543382, 83, 4, '2026-11-04 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543383, 84, 4, '2026-11-05 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543384, 86, 4, '2026-11-05 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543385, 87, 4, '2026-11-06 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543386, 88, 4, '2026-11-06 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543387, 90, 4, '2026-11-06 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543388, 91, 4, '2026-11-07 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543389, 92, 4, '2026-11-07 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543390, 94, 4, '2026-11-08 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543391, 95, 4, '2026-11-08 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543392, 96, 4, '2026-11-08 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543393, 98, 4, '2026-11-09 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543394, 99, 4, '2026-11-09 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543395, 100, 4, '2026-11-09 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543396, 102, 4, '2026-11-10 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543397, 103, 4, '2026-11-10 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543398, 104, 4, '2026-11-11 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543399, 106, 4, '2026-11-11 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543400, 107, 4, '2026-11-11 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543401, 108, 4, '2026-11-12 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543402, 110, 4, '2026-11-12 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543403, 111, 4, '2026-11-13 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543404, 112, 4, '2026-11-13 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543405, 114, 4, '2026-11-13 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543406, 115, 4, '2026-11-14 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543407, 116, 4, '2026-11-14 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543408, 118, 4, '2026-11-15 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543409, 119, 4, '2026-11-15 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543410, 120, 4, '2026-11-15 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543411, 122, 4, '2026-11-16 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543412, 123, 4, '2026-11-16 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543413, 124, 4, '2026-11-16 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543414, 126, 4, '2026-11-17 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543415, 127, 4, '2026-11-17 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543416, 128, 4, '2026-11-18 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543417, 130, 4, '2026-11-18 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543418, 131, 4, '2026-11-18 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543419, 132, 4, '2026-11-19 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543420, 134, 4, '2026-11-19 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543421, 135, 4, '2026-11-20 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543422, 136, 4, '2026-11-20 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543423, 138, 4, '2026-11-20 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543424, 139, 4, '2026-11-21 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543425, 140, 4, '2026-11-21 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543426, 142, 4, '2026-11-22 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543427, 143, 4, '2026-11-22 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543428, 144, 4, '2026-11-22 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543429, 146, 4, '2026-11-23 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543430, 147, 4, '2026-11-23 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543431, 148, 4, '2026-11-23 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543432, 150, 4, '2026-11-24 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543433, 151, 4, '2026-11-24 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543434, 152, 4, '2026-11-25 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543435, 154, 4, '2026-11-25 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543436, 155, 4, '2026-11-25 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543437, 156, 4, '2026-11-26 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543438, 158, 4, '2026-11-26 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543439, 159, 4, '2026-11-27 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543440, 160, 4, '2026-11-27 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543441, 162, 4, '2026-11-27 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543442, 163, 4, '2026-11-28 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543443, 164, 4, '2026-11-28 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543444, 166, 4, '2026-11-29 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543445, 167, 4, '2026-11-29 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543446, 168, 4, '2026-11-29 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543447, 170, 4, '2026-11-30 06:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543448, 171, 4, '2026-11-30 13:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543449, 172, 4, '2026-11-30 20:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543450, 174, 4, '2026-12-01 10:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543451, 175, 4, '2026-12-01 17:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543452, 176, 4, '2026-12-02 00:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543453, 178, 4, '2026-12-02 14:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543454, 179, 4, '2026-12-02 21:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543455, 180, 4, '2026-12-03 04:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543456, 182, 4, '2026-12-03 18:00:00', 'disetujui', 'Laporan higienitas kantin valid, teguran sanitasi diterbitkan untuk pengelola stan terkait'),
(543457, 183, 4, '2026-12-04 01:00:00', 'disetujui', 'Titik penumpukan sampah terverifikasi, pengangkutan ke TPS utama dijadwalkan petugas kebersihan'),
(543458, 184, 4, '2026-12-04 08:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543459, 186, 4, '2026-12-04 22:00:00', 'disetujui', 'Laporan kondisi ruangan terverifikasi, jadwal pembersihan dan perawatan AC telah diterbitkan'),
(543460, 187, 4, '2026-12-05 05:00:00', 'disetujui', 'Laporan kerusakan fasilitas toilet valid, telah diteruskan ke tim sarana prasarana dan teknisi pipa'),
(543461, 188, 4, '2026-12-05 12:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543462, 190, 4, '2026-12-06 02:00:00', 'disetujui', 'Laporan saluran drainase tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan'),
(543463, 191, 4, '2026-12-06 09:00:00', 'disetujui', 'Laporan perlengkapan kebersihan diverifikasi, permintaan isi ulang sabun dan tisu disetujui logistik'),
(543464, 192, 4, '2026-12-06 16:00:00', 'ditolak', 'Laporan belum dilengkapi detail lokasi spesifik atau merupakan duplikasi laporan sebelumnya'),
(543585, 269, 4, '2026-12-07 21:55:28', 'disetujui', 'Laporan kran wastafel bocor valid, diteruskan ke teknisi');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `evaluasi_kesehatan`
--
ALTER TABLE `evaluasi_kesehatan`
  ADD PRIMARY KEY (`id_evaluasi`),
  ADD KEY `fk_evaluasi_petugas` (`id_petugas`);

--
-- Indexes for table `konten_edukasi`
--
ALTER TABLE `konten_edukasi`
  ADD PRIMARY KEY (`id_edukasi`),
  ADD KEY `fk_edukasi_petugas` (`id_petugas`);

--
-- Indexes for table `laporan_keluhan`
--
ALTER TABLE `laporan_keluhan`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `idx_status_laporan` (`status`),
  ADD KEY `idx_id_pengguna` (`id_pengguna`),
  ADD KEY `idx_laporan_jenis_tgl_status` (`jenis_keluhan`,`tanggal_laporan`,`status`),
  ADD KEY `idx_laporan_status_tgl_jenis` (`status`,`tanggal_laporan`,`jenis_keluhan`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notifikasi`),
  ADD KEY `fk_notifikasi_pengguna` (`id_pengguna`),
  ADD KEY `fk_notifikasi_laporan` (`id_laporan`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `nim_nip` (`nim_nip`);

--
-- Indexes for table `riwayat_status_laporan`
--
ALTER TABLE `riwayat_status_laporan`
  ADD PRIMARY KEY (`id_riwayat`),
  ADD KEY `fk_riwayat_laporan` (`id_laporan`),
  ADD KEY `fk_riwayat_pengguna` (`id_pengguna`);

--
-- Indexes for table `tindak_lanjut`
--
ALTER TABLE `tindak_lanjut`
  ADD PRIMARY KEY (`id_tindak_lanjut`),
  ADD KEY `fk_tindak_lanjut_laporan` (`id_laporan`),
  ADD KEY `fk_tindak_lanjut_petugas` (`id_petugas`);

--
-- Indexes for table `verifikasi_laporan`
--
ALTER TABLE `verifikasi_laporan`
  ADD PRIMARY KEY (`id_verifikasi`),
  ADD KEY `fk_verifikasi_laporan` (`id_laporan`),
  ADD KEY `fk_verifikasi_admin` (`id_admin`),
  ADD KEY `idx_verifikasi_laporan_hasil` (`id_laporan`,`hasil_verifikasi`,`tanggal_verifikasi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `evaluasi_kesehatan`
--
ALTER TABLE `evaluasi_kesehatan`
  MODIFY `id_evaluasi` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `konten_edukasi`
--
ALTER TABLE `konten_edukasi`
  MODIFY `id_edukasi` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan_keluhan`
--
ALTER TABLE `laporan_keluhan`
  MODIFY `id_laporan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=270;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notifikasi` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `riwayat_status_laporan`
--
ALTER TABLE `riwayat_status_laporan`
  MODIFY `id_riwayat` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=516;

--
-- AUTO_INCREMENT for table `tindak_lanjut`
--
ALTER TABLE `tindak_lanjut`
  MODIFY `id_tindak_lanjut` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `verifikasi_laporan`
--
ALTER TABLE `verifikasi_laporan`
  MODIFY `id_verifikasi` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=543586;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `evaluasi_kesehatan`
--
ALTER TABLE `evaluasi_kesehatan`
  ADD CONSTRAINT `fk_evaluasi_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `konten_edukasi`
--
ALTER TABLE `konten_edukasi`
  ADD CONSTRAINT `fk_edukasi_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `laporan_keluhan`
--
ALTER TABLE `laporan_keluhan`
  ADD CONSTRAINT `fk_laporan_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `fk_notifikasi_laporan` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_notifikasi_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `riwayat_status_laporan`
--
ALTER TABLE `riwayat_status_laporan`
  ADD CONSTRAINT `fk_riwayat_laporan` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`),
  ADD CONSTRAINT `fk_riwayat_pengguna` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `tindak_lanjut`
--
ALTER TABLE `tindak_lanjut`
  ADD CONSTRAINT `fk_tindak_lanjut_laporan` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`),
  ADD CONSTRAINT `fk_tindak_lanjut_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`);

--
-- Constraints for table `verifikasi_laporan`
--
ALTER TABLE `verifikasi_laporan`
  ADD CONSTRAINT `fk_verifikasi_admin` FOREIGN KEY (`id_admin`) REFERENCES `pengguna` (`id_pengguna`),
  ADD CONSTRAINT `fk_verifikasi_laporan` FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
