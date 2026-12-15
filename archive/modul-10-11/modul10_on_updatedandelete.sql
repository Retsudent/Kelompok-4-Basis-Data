-- Membuat Database
CREATE DATABASE IF NOT EXISTS sistem_sehatku;
USE sistem_sehatku;

-- Membuat tabel-tabel utama & relasi
-- 1. Tabel Utama: pengguna (Master Pengguna, Mahasiswa, Petugas & Admin)
CREATE TABLE pengguna (
  id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  nim_nip VARCHAR(30) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  peran ENUM('mahasiswa','petugas','admin') NOT NULL,
  tanggal_daftar DATETIME DEFAULT CURRENT_TIMESTAMP,
  total_laporan INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 2. Tabel Transaksi: laporan_keluhan
CREATE TABLE laporan_keluhan (
  id_laporan INT AUTO_INCREMENT PRIMARY KEY,
  id_pengguna INT NOT NULL,
  jenis_keluhan VARCHAR(100) NOT NULL,
  deskripsi TEXT,
  detail_fasilitas JSON DEFAULT NULL,
  lokasi VARCHAR(150) DEFAULT NULL,
  waktu_kejadian DATETIME DEFAULT NULL,
  tanggal_laporan DATETIME DEFAULT CURRENT_TIMESTAMP,
  status ENUM('menunggu','diproses','selesai','ditolak') DEFAULT 'menunggu',

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_laporan_pengguna FOREIGN KEY (id_pengguna)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 3. Tabel Relasi/Riwayat: riwayat_status_laporan
CREATE TABLE riwayat_status_laporan (
  id_riwayat INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_pengguna INT NOT NULL,
  status_sebelumnya VARCHAR(50) DEFAULT NULL,
  status_baru VARCHAR(50) NOT NULL,
  tanggal_perubahan DATETIME DEFAULT CURRENT_TIMESTAMP,
  catatan TEXT,

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_riwayat_laporan FOREIGN KEY (id_laporan)
    REFERENCES laporan_keluhan(id_laporan) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_riwayat_pengguna FOREIGN KEY (id_pengguna)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 4. Tabel Relasi: verifikasi_laporan
CREATE TABLE verifikasi_laporan (
  id_verifikasi INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_admin INT NOT NULL,
  tanggal_verifikasi DATETIME DEFAULT CURRENT_TIMESTAMP,
  hasil_verifikasi ENUM('disetujui','ditolak') NOT NULL,
  catatan_verifikasi TEXT,

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_verifikasi_laporan FOREIGN KEY (id_laporan)
    REFERENCES laporan_keluhan(id_laporan) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_verifikasi_admin FOREIGN KEY (id_admin)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 5. Tabel Relasi: tindak_lanjut
CREATE TABLE tindak_lanjut (
  id_tindak_lanjut INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_petugas INT NOT NULL,
  tanggal_penanganan DATETIME DEFAULT NULL,
  catatan_perbaikan TEXT,
  status_akhir ENUM('selesai','belum_selesai') DEFAULT NULL,

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_tindak_lanjut_laporan FOREIGN KEY (id_laporan)
    REFERENCES laporan_keluhan(id_laporan) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_tindak_lanjut_petugas FOREIGN KEY (id_petugas)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 6. Tabel Pendukung: konten_edukasi
CREATE TABLE konten_edukasi (
  id_edukasi INT AUTO_INCREMENT PRIMARY KEY,
  id_petugas INT NOT NULL,
  judul VARCHAR(200) NOT NULL,
  isi_materi TEXT NOT NULL,
  kategori VARCHAR(100) DEFAULT NULL,
  tanggal_publikasi DATE DEFAULT NULL,

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_edukasi_petugas FOREIGN KEY (id_petugas)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 7. Tabel Pendukung: evaluasi_kesehatan
CREATE TABLE evaluasi_kesehatan (
  id_evaluasi INT AUTO_INCREMENT PRIMARY KEY,
  id_petugas INT NOT NULL,
  periode_evaluasi VARCHAR(50) DEFAULT NULL,
  kategori_keluhan VARCHAR(100) DEFAULT NULL,
  hasil_evaluasi TEXT,
  rekomendasi TEXT,
  tanggal_evaluasi DATE DEFAULT NULL,

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_evaluasi_petugas FOREIGN KEY (id_petugas)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- 8. Tabel Pendukung: notifikasi
CREATE TABLE notifikasi (
  id_notifikasi INT AUTO_INCREMENT PRIMARY KEY,
  id_pengguna INT NOT NULL,
  id_laporan INT DEFAULT NULL,
  judul_notifikasi VARCHAR(200) NOT NULL,
  isi_notifikasi TEXT,
  tanggal_dibuat DATETIME DEFAULT CURRENT_TIMESTAMP,
  status_baca ENUM('belum_dibaca','sudah_dibaca') DEFAULT 'belum_dibaca',

  -- Definisi Foreign Key & Aturan Integritas Referensial
  CONSTRAINT fk_notifikasi_pengguna FOREIGN KEY (id_pengguna)
    REFERENCES pengguna(id_pengguna) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_notifikasi_laporan FOREIGN KEY (id_laporan)
    REFERENCES laporan_keluhan(id_laporan) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- Dummy Data
-- Isi data pengguna
INSERT INTO pengguna (id_pengguna, nama, email, nim_nip, password, peran, tanggal_daftar, total_laporan) VALUES
(1, 'Andi', 'andi@gmail.com', '2301001', '12345', 'mahasiswa', '2026-11-01 20:40:27', 3),
(2, 'Budi', 'budi@gmail.com', '2301002', '12345', 'mahasiswa', '2026-11-01 20:40:27', 2),
(3, 'Citra', 'citra@gmail.com', '2301003', '12345', 'mahasiswa', '2026-11-01 20:40:27', 1),
(4, 'Admin', 'admin@gmail.com', 'ADM001', '12345', 'admin', '2026-11-01 20:40:27', 0),
(5, 'Doni', 'doni@gmail.com', '2301004', '12345', 'mahasiswa', '2026-11-10 01:47:17', 0);

-- Isi data laporan_keluhan (memerlukan id_pengguna yang sudah ada di tabel pengguna)
INSERT INTO laporan_keluhan (id_laporan, id_pengguna, jenis_keluhan, deskripsi, detail_fasilitas, lokasi, waktu_kejadian, tanggal_laporan, status) VALUES
(1, 1, 'Sanitasi Toilet', 'Toilet pria lantai 2 gedung kuliah kotor, bau menyengat, dan kran air mati', '{"pasokan_air": "Mati / Kosong", "fasilitas_rusak": ["Kran patah", "Kloset mampet", "Kunci pintu rusak"], "tingkat_urgensi": "Sangat Darurat / Kritis", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Sangat Kotor", "tindakan_dibutuhkan": "Pembersihan segera dan perbaikan instalasi pipa air"}', 'Gedung Kuliah Terpadu Lantai 2', NULL, '2026-11-01 20:40:27', 'diproses'),
(2, 1, 'Higienitas Kantin', 'Stan kantin 03 penyajian makanan tidak ditutup, banyak lalat, dan wastafel cuci berminyak', '{"nama_stan": "Stan Makanan 03", "tingkat_urgensi": "Tinggi", "masalah_sanitasi": ["Makanan tidak ditutup", "Banyak lalat", "Tempat cuci piring berminyak"], "kategori_fasilitas": "Kantin & Makanan", "kondisi_kebersihan": "Kurang Higienis", "tindakan_dibutuhkan": "Teguran sanitasi pengelola kantin dan penyemprotan lalat"}', 'Kantin Utama Kampus (Stan 03)', NULL, '2026-11-01 20:40:27', 'diproses'),
(4, 2, 'Sanitasi Toilet', 'Wastafel toilet wanita gedung rektorat bocor menimbulkan becek di lantai', '{"pasokan_air": "Mengalir Lemah", "fasilitas_rusak": ["Pipa pembuangan wastafel bocor"], "tingkat_urgensi": "Sedang", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Cukup Bersih", "tindakan_dibutuhkan": "Penggantian pipa siphon wastafel"}', 'Gedung Rektorat Lantai 1', NULL, '2026-11-01 20:40:27', 'menunggu');

-- Isi data verifikasi_laporan (memerlukan id_laporan dan id_admin yang sudah ada)
INSERT INTO verifikasi_laporan (id_verifikasi, id_laporan, id_admin, tanggal_verifikasi, hasil_verifikasi, catatan_verifikasi) VALUES
(123456, 1, 4, '2026-11-02 15:50:43', 'disetujui', 'Laporan kerusakan fasilitas valid, telah dikoordinasikan ke tim sarana prasarana dan teknisi pipa'),
(345678, 2, 4, '2026-11-02 15:55:57', 'disetujui', 'Laporan higienitas valid, surat peringatan sanitasi diterbitkan untuk pengelola stan kantin 03');

-- Isi data riwayat_status_laporan (memerlukan id_laporan dan id_pengguna yang sudah ada)
INSERT INTO riwayat_status_laporan (id_riwayat, id_laporan, id_pengguna, status_sebelumnya, status_baru, tanggal_perubahan, catatan) VALUES
(212, 1, 1, 'menunggu', 'diproses', '2026-11-02 15:50:57', 'Petugas kebersihan dan teknisi pipa air sedang menuju lokasi toilet Gedung Kuliah Lt 2'),
(234, 2, 1, 'diproses', 'selesai', '2026-11-02 15:55:59', 'Pembersihan stan kantin dan penyemprotan lalat telah selesai dilaksanakan oleh tim kebersihan');