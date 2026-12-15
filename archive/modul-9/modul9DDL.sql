-- ==========================================
-- STRUKTUR TABEL (DDL) - sistem_sehatku
-- ==========================================

-- 1. Tabel Pengguna
CREATE TABLE pengguna (
  id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  nim_nip VARCHAR(30) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  peran ENUM('mahasiswa','petugas','admin') NOT NULL,
  tanggal_daftar DATETIME DEFAULT CURRENT_TIMESTAMP,
  total_laporan INT DEFAULT 0
);

-- 2. Tabel Laporan Keluhan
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
  CONSTRAINT fk_laporan_pengguna FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna)
);

-- 3. Tabel Riwayat Status Laporan
CREATE TABLE riwayat_status_laporan (
  id_riwayat INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_pengguna INT NOT NULL,
  status_sebelumnya VARCHAR(50) DEFAULT NULL,
  status_baru VARCHAR(50) NOT NULL,
  tanggal_perubahan DATETIME DEFAULT CURRENT_TIMESTAMP,
  catatan TEXT,
  CONSTRAINT fk_riwayat_laporan FOREIGN KEY (id_laporan) REFERENCES laporan_keluhan(id_laporan),
  CONSTRAINT fk_riwayat_pengguna FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna)
);

-- 4. Tabel Verifikasi Laporan
CREATE TABLE verifikasi_laporan (
  id_verifikasi INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_admin INT NOT NULL,
  tanggal_verifikasi DATETIME DEFAULT CURRENT_TIMESTAMP,
  hasil_verifikasi ENUM('disetujui','ditolak') NOT NULL,
  catatan_verifikasi TEXT,
  CONSTRAINT fk_verifikasi_laporan FOREIGN KEY (id_laporan) REFERENCES laporan_keluhan(id_laporan),
  CONSTRAINT fk_verifikasi_admin FOREIGN KEY (id_admin) REFERENCES pengguna(id_pengguna)
);

-- 5. Tabel Tindak Lanjut
CREATE TABLE tindak_lanjut (
  id_tindak_lanjut INT AUTO_INCREMENT PRIMARY KEY,
  id_laporan INT NOT NULL,
  id_petugas INT NOT NULL,
  tanggal_penanganan DATETIME DEFAULT NULL,
  catatan_perbaikan TEXT,
  status_akhir ENUM('selesai','belum_selesai') DEFAULT NULL,
  CONSTRAINT fk_tindak_lanjut_laporan FOREIGN KEY (id_laporan) REFERENCES laporan_keluhan(id_laporan),
  CONSTRAINT fk_tindak_lanjut_petugas FOREIGN KEY (id_petugas) REFERENCES pengguna(id_pengguna)
);

-- 6. Tabel Konten Edukasi
CREATE TABLE konten_edukasi (
  id_edukasi INT AUTO_INCREMENT PRIMARY KEY,
  id_petugas INT NOT NULL,
  judul VARCHAR(200) NOT NULL,
  isi_materi TEXT NOT NULL,
  kategori VARCHAR(100) DEFAULT NULL,
  tanggal_publikasi DATE DEFAULT NULL,
  CONSTRAINT fk_edukasi_petugas FOREIGN KEY (id_petugas) REFERENCES pengguna(id_pengguna)
);

-- 7. Tabel Evaluasi Kesehatan
CREATE TABLE evaluasi_kesehatan (
  id_evaluasi INT AUTO_INCREMENT PRIMARY KEY,
  id_petugas INT NOT NULL,
  periode_evaluasi VARCHAR(50) DEFAULT NULL,
  kategori_keluhan VARCHAR(100) DEFAULT NULL,
  hasil_evaluasi TEXT,
  rekomendasi TEXT,
  tanggal_evaluasi DATE DEFAULT NULL,
  CONSTRAINT fk_evaluasi_petugas FOREIGN KEY (id_petugas) REFERENCES pengguna(id_pengguna)
);

-- 8. Tabel Notifikasi
CREATE TABLE notifikasi (
  id_notifikasi INT AUTO_INCREMENT PRIMARY KEY,
  id_pengguna INT NOT NULL,
  id_laporan INT DEFAULT NULL,
  judul_notifikasi VARCHAR(200) NOT NULL,
  isi_notifikasi TEXT,
  tanggal_dibuat DATETIME DEFAULT CURRENT_TIMESTAMP,
  status_baca ENUM('belum_dibaca','sudah_dibaca') DEFAULT 'belum_dibaca',
  CONSTRAINT fk_notifikasi_pengguna FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna),
  CONSTRAINT fk_notifikasi_laporan FOREIGN KEY (id_laporan) REFERENCES laporan_keluhan(id_laporan) ON DELETE SET NULL
);


-- ==========================================
-- DATA DUMMY (DML)
-- ==========================================

-- Data Dummy Pengguna
INSERT INTO pengguna (id_pengguna, nama, email, nim_nip, password, peran, tanggal_daftar, total_laporan) VALUES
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

-- Data Dummy Laporan Keluhan (sampel awal & akhir dari dump)
INSERT INTO laporan_keluhan (id_laporan, id_pengguna, jenis_keluhan, deskripsi, detail_fasilitas, lokasi, waktu_kejadian, tanggal_laporan, status) VALUES
(1, 1, 'Sanitasi Toilet', 'Toilet pria lantai 2 gedung kuliah kotor, bau menyengat, dan kran air mati', '{"pasokan_air": "Mati / Kosong", "fasilitas_rusak": ["Kran patah", "Kloset mampet", "Kunci pintu rusak"], "tingkat_urgensi": "Sangat Darurat / Kritis", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Sangat Kotor", "tindakan_dibutuhkan": "Pembersihan segera dan perbaikan instalasi pipa air"}', 'Gedung Kuliah Terpadu Lantai 2', NULL, '2026-11-01 20:40:27', 'diproses'),
(2, 1, 'Higienitas Kantin', 'Stan kantin 03 penyajian makanan tidak ditutup, banyak lalat, dan wastafel cuci berminyak', '{"nama_stan": "Stan Makanan 03", "tingkat_urgensi": "Tinggi", "masalah_sanitasi": ["Makanan tidak ditutup", "Banyak lalat", "Tempat cuci piring berminyak"], "kategori_fasilitas": "Kantin & Makanan", "kondisi_kebersihan": "Kurang Higienis", "tindakan_dibutuhkan": "Teguran sanitasi pengelola kantin dan penyemprotan lalat"}', 'Kantin Utama Kampus (Stan 03)', NULL, '2026-11-01 20:40:27', 'diproses'),
(3, 1, 'Pengolahan Sampah', 'Bak sampah rusak menyebabkan tumpukan sampah plastik dan sisa makanan berserakan', '{"jenis_limbah": ["Sampah organik sisa makanan", "Kemasan plastik"], "potensi_vektor": "Lalat dan kucing liar", "tingkat_urgensi": "Sedang", "volume_estimasi": "3 bak sampah besar", "kategori_fasilitas": "Pengolahan Sampah", "kondisi_kebersihan": "Menumpuk dan Berbau", "tindakan_dibutuhkan": "Pengangkutan sampah berkala dan penggantian bak sampah rusak"}', 'Area Terbuka Belakang Gedung B', NULL, '2026-11-01 20:40:27', 'selesai'),
(4, 2, 'Sanitasi Toilet', 'Wastafel toilet wanita gedung rektorat bocor menimbulkan becek di lantai', '{"pasokan_air": "Mengalir Lemah", "fasilitas_rusak": ["Pipa pembuangan wastafel bocor"], "tingkat_urgensi": "Sedang", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Cukup Bersih", "tindakan_dibutuhkan": "Penggantian pipa siphon wastafel"}', 'Gedung Rektorat Lantai 1', NULL, '2026-11-01 20:40:27', 'menunggu'),
(5, 2, 'Drainase Lingkungan', 'Saluran drainase depan lab TRPL tersumbat sampah dan endapan lumpur berbau busuk', '{"genangan_air": true, "potensi_vektor": "Jentik nyamuk demam berdarah (DBD)", "tingkat_urgensi": "Tinggi", "kategori_fasilitas": "Drainase & Lingkungan", "kondisi_kebersihan": "Tersumbat Lumpur & Sampah", "tindakan_dibutuhkan": "Pengerukan endapan got drainase dan penaburan bubuk larvasida"}', 'Depan Gedung Laboratorium TRPL', NULL, '2026-11-01 20:40:27', 'diproses'),
(6, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan lantai 2 perpustakaan tidak ada sabun dan tisu pengering', '{"tingkat_urgensi": "Rendah", "kategori_fasilitas": "Fasilitas Kebersihan", "kondisi_kebersihan": "Bersih", "perlengkapan_kurang": ["Sabun cair cuci tangan", "Tisu pengering"], "tindakan_dibutuhkan": "Pengisian ulang sabun cuci tangan dan tisu"}', 'Gedung Perpustakaan Pusat Lantai 2', NULL, '2026-11-01 20:40:27', 'menunggu'),
(269, 5, 'Sanitasi Toilet', 'Kran wastafel toilet lantai 1 gedung kuliah B bocor dan air menggenang di lantai', '{"tingkat_urgensi": "Sedang", "kategori_fasilitas": "Sanitasi & Toilet"}', 'Gedung Kuliah B Lantai 1', '2026-12-06 09:00:00', '2026-12-07 21:35:05', 'selesai');

-- Data Dummy Riwayat Status Laporan (sampel awal & akhir)
INSERT INTO riwayat_status_laporan (id_riwayat, id_laporan, id_pengguna, status_sebelumnya, status_baru, tanggal_perubahan, catatan) VALUES
(212, 1, 1, 'menunggu', 'diproses', '2026-11-02 15:50:57', 'Petugas kebersihan dan teknisi pipa air sedang menuju lokasi toilet Gedung Kuliah Lt 2'),
(234, 2, 1, 'diproses', 'selesai', '2026-11-02 15:55:59', 'Pembersihan stan kantin dan penyemprotan lalat telah selesai dilaksanakan oleh tim kebersihan'),
(255, 3, 2, 'menunggu', 'diproses', '2026-11-03 15:50:57', 'Petugas kebersihan kampus sedang melakukan pengangkutan tumpukan sampah ke TPS utama'),
(256, 4, 2, 'diproses', 'selesai', '2026-11-03 15:55:59', 'Perbaikan pipa saluran pembuangan wastafel toilet rektorat telah rampung dan tidak bocor lagi'),
(257, 5, 3, 'menunggu', 'selesai', '2026-12-04 15:50:57', 'Pengerukan endapan lumpur got dan pembersihan sampah plastik drainase telah tuntas'),
(258, 6, 3, 'menunggu', 'selesai', '2026-12-04 15:55:59', 'Pengisian ulang sabun cuci tangan dan tisu pada wastafel perpustakaan telah selesai dilakukan'),
(514, 269, 4, 'diproses', 'selesai', '2026-12-07 21:55:28', 'Penggantian seal kran wastafel selesai dikerjakan');

-- Data Dummy Verifikasi Laporan (sampel awal & akhir)
INSERT INTO verifikasi_laporan (id_verifikasi, id_laporan, id_admin, tanggal_verifikasi, hasil_verifikasi, catatan_verifikasi) VALUES
(123456, 1, 4, '2026-11-02 15:50:43', 'disetujui', 'Laporan kerusakan fasilitas valid, telah dikoordinasikan ke tim sarana prasarana dan teknisi pipa'),
(345678, 2, 4, '2026-11-02 15:55:57', 'disetujui', 'Laporan higienitas valid, surat peringatan sanitasi diterbitkan untuk pengelola stan kantin 03'),
(543326, 3, 4, '2026-12-04 15:50:57', 'disetujui', 'Titik tumpukan sampah diverifikasi, pengangkutan sampah ke TPS utama kampus dijadwalkan sore ini'),
(543327, 4, 4, '2026-11-03 15:54:00', 'disetujui', 'Laporan wastafel bocor diverifikasi, suku cadang pipa pengganti telah disiapkan bagian logistik'),
(543328, 5, 4, '2026-11-04 15:52:00', 'disetujui', 'Laporan selokan tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan lumpur got'),
(543329, 6, 4, '2026-11-04 15:54:00', 'disetujui', 'Laporan fasilitas kebersihan diverifikasi, logistik sabun cair dan tisu telah disetujui untuk di-refill'),
(543585, 269, 4, '2026-12-07 21:55:28', 'disetujui', 'Laporan kran wastafel bocor valid, diteruskan ke teknisi');
```[cite: 1]

### Catatan Penyesuaian
* Tabel `evaluasi_kesehatan`, `konten_edukasi`, `notifikasi`, dan `tindak_lanjut` pada file asli tidak memiliki baris data (`INSERT`), sehingga bagian DDL-nya tetap disertakan[cite: 1].
* Pada `laporan_keluhan`, `riwayat_status_laporan`, dan `verifikasi_laporan`, baris data di atas menampilkan contoh baris awal dan baris terakhir (ID `269`, `514`, `543585`); seluruh baris data lainnya ada pada file `sistem_sehatku_new.sql`[cite: 1].

Apakah Anda ingin saya sertakan **seluruh** baris `INSERT` (semua 194 baris `laporan_keluhan`, `riwayat_status_laporan`, dan `verifikasi_laporan`) tanpa dipotong?