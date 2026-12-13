-- ============================================================================
-- MODUL PRAKTIKUM 15 — PROYEK PERANCANGAN BASIS DATA
-- Proyek    : Sistem Informasi SehatKu (SDG 3 Kelompok 4 - TRPL 1B)
-- DBMS      : MySQL 8.0 / MariaDB (InnoDB Engine)
-- Deskripsi : Skrip DDL final (re-runnable) membangun struktur 8 tabel,
--             PRIMARY KEY, UNIQUE KEY, FOREIGN KEY, dan Composite Index.
-- ============================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS `sistem_sehatku`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `sistem_sehatku`;

-- Bersihkan tabel jika dijalankan ulang dari awal
DROP TABLE IF EXISTS `notifikasi`;
DROP TABLE IF EXISTS `riwayat_status_laporan`;
DROP TABLE IF EXISTS `tindak_lanjut`;
DROP TABLE IF EXISTS `verifikasi_laporan`;
DROP TABLE IF EXISTS `evaluasi_kesehatan`;
DROP TABLE IF EXISTS `konten_edukasi`;
DROP TABLE IF EXISTS `laporan_keluhan`;
DROP TABLE IF EXISTS `pengguna`;

-- ----------------------------------------------------------------------------
-- 1. Tabel `pengguna` (Proses Bisnis 1: Registrasi & Manajemen Pengguna)
-- ----------------------------------------------------------------------------
CREATE TABLE `pengguna` (
  `id_pengguna`    INT          NOT NULL AUTO_INCREMENT,
  `nama`           VARCHAR(100) NOT NULL,
  `email`          VARCHAR(100) NOT NULL,
  `nim_nip`        VARCHAR(30)  NOT NULL,
  `password`       VARCHAR(255) NOT NULL,
  `peran`          ENUM('mahasiswa', 'petugas', 'admin') NOT NULL,
  `tanggal_daftar` DATETIME     DEFAULT CURRENT_TIMESTAMP,
  `total_laporan`  INT          DEFAULT 0,
  PRIMARY KEY (`id_pengguna`),
  UNIQUE KEY `uq_pengguna_email` (`email`),
  UNIQUE KEY `uq_pengguna_nim_nip` (`nim_nip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 2. Tabel `laporan_keluhan` (Proses Bisnis 2: Pengajuan Laporan Keluhan)
--    Catatan: Sebagian data tabel ini dimigrasikan ke Amazon DynamoDB Local
--             pada tabel `laporan_keluhan_key` (Key-Value Store).
-- ----------------------------------------------------------------------------
CREATE TABLE `laporan_keluhan` (
  `id_laporan`       INT          NOT NULL AUTO_INCREMENT,
  `id_pengguna`      INT          NOT NULL,
  `jenis_keluhan`    VARCHAR(100) NOT NULL,
  `deskripsi`        TEXT,
  `detail_fasilitas` JSON         DEFAULT NULL,
  `lokasi`           VARCHAR(150) DEFAULT NULL,
  `waktu_kejadian`   DATETIME     DEFAULT NULL,
  `tanggal_laporan`  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  `status`           ENUM('menunggu', 'diproses', 'selesai', 'ditolak') DEFAULT 'menunggu',
  PRIMARY KEY (`id_laporan`),
  KEY `idx_id_pengguna` (`id_pengguna`),
  KEY `idx_status_laporan` (`status`),
  KEY `idx_laporan_jenis_tgl_status` (`jenis_keluhan`, `tanggal_laporan`, `status`),
  KEY `idx_laporan_status_tgl_jenis` (`status`, `tanggal_laporan`, `jenis_keluhan`),
  CONSTRAINT `fk_laporan_pengguna`
    FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 3. Tabel `verifikasi_laporan` (Proses Bisnis 3: Verifikasi oleh Admin)
-- ----------------------------------------------------------------------------
CREATE TABLE `verifikasi_laporan` (
  `id_verifikasi`      INT      NOT NULL AUTO_INCREMENT,
  `id_laporan`         INT      NOT NULL,
  `id_admin`           INT      NOT NULL,
  `tanggal_verifikasi` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `hasil_verifikasi`   ENUM('disetujui', 'ditolak') NOT NULL,
  `catatan_verifikasi` TEXT,
  PRIMARY KEY (`id_verifikasi`),
  KEY `fk_verifikasi_laporan` (`id_laporan`),
  KEY `fk_verifikasi_admin` (`id_admin`),
  KEY `idx_verifikasi_laporan_hasil` (`id_laporan`, `hasil_verifikasi`, `tanggal_verifikasi`),
  CONSTRAINT `fk_verifikasi_laporan`
    FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_verifikasi_admin`
    FOREIGN KEY (`id_admin`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 4. Tabel `tindak_lanjut` (Proses Bisnis 4: Penanganan Lapangan Petugas)
-- ----------------------------------------------------------------------------
CREATE TABLE `tindak_lanjut` (
  `id_tindak_lanjut`   INT      NOT NULL AUTO_INCREMENT,
  `id_laporan`         INT      NOT NULL,
  `id_petugas`         INT      NOT NULL,
  `tanggal_penanganan` DATETIME DEFAULT NULL,
  `catatan_perbaikan`  TEXT,
  `status_akhir`       ENUM('selesai', 'belum_selesai') DEFAULT NULL,
  PRIMARY KEY (`id_tindak_lanjut`),
  KEY `fk_tindak_lanjut_laporan` (`id_laporan`),
  KEY `fk_tindak_lanjut_petugas` (`id_petugas`),
  CONSTRAINT `fk_tindak_lanjut_laporan`
    FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_tindak_lanjut_petugas`
    FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 5. Tabel `riwayat_status_laporan` (Proses Bisnis 4: Jejak Audit Status)
-- ----------------------------------------------------------------------------
CREATE TABLE `riwayat_status_laporan` (
  `id_riwayat`        INT         NOT NULL AUTO_INCREMENT,
  `id_laporan`        INT         NOT NULL,
  `id_pengguna`       INT         NOT NULL,
  `status_sebelumnya` VARCHAR(50) DEFAULT NULL,
  `status_baru`       VARCHAR(50) NOT NULL,
  `tanggal_perubahan` DATETIME    DEFAULT CURRENT_TIMESTAMP,
  `catatan`           TEXT,
  PRIMARY KEY (`id_riwayat`),
  KEY `fk_riwayat_laporan` (`id_laporan`),
  KEY `fk_riwayat_pengguna` (`id_pengguna`),
  CONSTRAINT `fk_riwayat_laporan`
    FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_riwayat_pengguna`
    FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 6. Tabel `notifikasi` (Proses Bisnis 4: Notifikasi ke Pengguna)
-- ----------------------------------------------------------------------------
CREATE TABLE `notifikasi` (
  `id_notifikasi`    INT          NOT NULL AUTO_INCREMENT,
  `id_pengguna`      INT          NOT NULL,
  `id_laporan`       INT          DEFAULT NULL,
  `judul_notifikasi` VARCHAR(200) NOT NULL,
  `isi_notifikasi`   TEXT,
  `tanggal_dibuat`   DATETIME     DEFAULT CURRENT_TIMESTAMP,
  `status_baca`      ENUM('belum_dibaca', 'sudah_dibaca') DEFAULT 'belum_dibaca',
  PRIMARY KEY (`id_notifikasi`),
  KEY `fk_notifikasi_pengguna` (`id_pengguna`),
  KEY `fk_notifikasi_laporan` (`id_laporan`),
  CONSTRAINT `fk_notifikasi_pengguna`
    FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_notifikasi_laporan`
    FOREIGN KEY (`id_laporan`) REFERENCES `laporan_keluhan` (`id_laporan`)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 7. Tabel `evaluasi_kesehatan` (Proses Bisnis 5: Evaluasi Berkala Petugas)
-- ----------------------------------------------------------------------------
CREATE TABLE `evaluasi_kesehatan` (
  `id_evaluasi`      INT          NOT NULL AUTO_INCREMENT,
  `id_petugas`       INT          NOT NULL,
  `periode_evaluasi` VARCHAR(50)  DEFAULT NULL,
  `kategori_keluhan` VARCHAR(100) DEFAULT NULL,
  `hasil_evaluasi`   TEXT,
  `rekomendasi`      TEXT,
  `tanggal_evaluasi` DATE         DEFAULT NULL,
  PRIMARY KEY (`id_evaluasi`),
  KEY `fk_evaluasi_petugas` (`id_petugas`),
  CONSTRAINT `fk_evaluasi_petugas`
    FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 8. Tabel `konten_edukasi` (Proses Bisnis 6: Publikasi Edukasi Kesehatan)
-- ----------------------------------------------------------------------------
CREATE TABLE `konten_edukasi` (
  `id_edukasi`        INT          NOT NULL AUTO_INCREMENT,
  `id_petugas`        INT          NOT NULL,
  `judul`             VARCHAR(200) NOT NULL,
  `isi_materi`        TEXT         NOT NULL,
  `kategori`          VARCHAR(100) DEFAULT NULL,
  `tanggal_publikasi` DATE         DEFAULT NULL,
  PRIMARY KEY (`id_edukasi`),
  KEY `fk_edukasi_petugas` (`id_petugas`),
  CONSTRAINT `fk_edukasi_petugas`
    FOREIGN KEY (`id_petugas`) REFERENCES `pengguna` (`id_pengguna`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;
