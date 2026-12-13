-- ============================================================================
-- MODUL PRAKTIKUM 15 — DATA UJI LENGKAP (8 TABEL)
-- Proyek    : Sistem Informasi SehatKu (SDG 3 Kelompok 4 - TRPL 1B)
-- Database  : sistem_sehatku
-- Deskripsi : Mengisi data uji yang relevan untuk seluruh 6 proses bisnis
--             (mempertahankan 8 data asli `laporan_keluhan` proyek).
-- ============================================================================

USE `sistem_sehatku`;

-- ----------------------------------------------------------------------------
-- 1. Data `pengguna` (Mahasiswa, Admin, dan Petugas)
-- ----------------------------------------------------------------------------
INSERT INTO `pengguna` (`id_pengguna`, `nama`, `email`, `nim_nip`, `password`, `peran`, `tanggal_daftar`, `total_laporan`) VALUES
(1, 'Andi', 'andi@gmail.com', '2301001', '12345', 'mahasiswa', '2026-11-01 20:40:27', 4),
(2, 'Budi', 'budi@gmail.com', '2301002', '12345', 'mahasiswa', '2026-11-01 20:40:27', 2),
(3, 'Citra', 'citra@gmail.com', '2301003', '12345', 'mahasiswa', '2026-11-01 20:40:27', 1),
(4, 'Admin', 'admin@gmail.com', 'ADM001', '12345', 'admin', '2026-11-01 20:40:27', 0),
(5, 'Doni', 'doni@gmail.com', '2301004', '12345', 'mahasiswa', '2026-11-10 01:47:17', 1),
(6, 'Rina Kartika', 'rina.petugas@kampus.ac.id', 'PTG001', '12345', 'petugas', '2026-11-01 08:00:00', 0),
(7, 'Hendra Wijaya', 'hendra.petugas@kampus.ac.id', 'PTG002', '12345', 'petugas', '2026-11-01 08:15:00', 0);

-- ----------------------------------------------------------------------------
-- 2. Data `laporan_keluhan` (8 data inti proyek — juga dimigrasikan ke DynamoDB)
-- ----------------------------------------------------------------------------
INSERT INTO `laporan_keluhan` (`id_laporan`, `id_pengguna`, `jenis_keluhan`, `deskripsi`, `detail_fasilitas`, `lokasi`, `waktu_kejadian`, `tanggal_laporan`, `status`) VALUES
(1, 1, 'Sanitasi Toilet', 'Toilet pria lantai 2 gedung kuliah kotor, bau menyengat, dan kran air mati', '{"pasokan_air": "Mati / Kosong", "fasilitas_rusak": ["Kran patah", "Kloset mampet", "Kunci pintu rusak"], "tingkat_urgensi": "Sangat Darurat / Kritis", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Sangat Kotor", "tindakan_dibutuhkan": "Pembersihan segera dan perbaikan instalasi pipa air"}', 'Gedung Kuliah Terpadu Lantai 2', NULL, '2026-11-01 20:40:27', 'diproses'),
(2, 1, 'Higienitas Kantin', 'Stan kantin 03 penyajian makanan tidak ditutup, banyak lalat, dan wastafel cuci berminyak', '{"nama_stan": "Stan Makanan 03", "tingkat_urgensi": "Tinggi", "masalah_sanitasi": ["Makanan tidak ditutup", "Banyak lalat", "Tempat cuci piring berminyak"], "kategori_fasilitas": "Kantin & Makanan", "kondisi_kebersihan": "Kurang Higienis", "tindakan_dibutuhkan": "Teguran sanitasi pengelola kantin dan penyemprotan lalat"}', 'Kantin Utama Kampus (Stan 03)', NULL, '2026-11-01 20:40:27', 'diproses'),
(3, 1, 'Pengolahan Sampah', 'Bak sampah rusak menyebabkan tumpukan sampah plastik dan sisa makanan berserakan', '{"jenis_limbah": ["Sampah organik sisa makanan", "Kemasan plastik"], "potensi_vektor": "Lalat dan kucing liar", "tingkat_urgensi": "Sedang", "volume_estimasi": "3 bak sampah besar", "kategori_fasilitas": "Pengolahan Sampah", "kondisi_kebersihan": "Menumpuk dan Berbau", "tindakan_dibutuhkan": "Pengangkutan sampah berkala dan penggantian bak sampah rusak"}', 'Area Terbuka Belakang Gedung B', NULL, '2026-11-01 20:40:27', 'selesai'),
(4, 2, 'Sanitasi Toilet', 'Wastafel toilet wanita gedung rektorat bocor menimbulkan becek di lantai', '{"pasokan_air": "Mengalir Lemah", "fasilitas_rusak": ["Pipa pembuangan wastafel bocor"], "tingkat_urgensi": "Sedang", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Cukup Bersih", "tindakan_dibutuhkan": "Penggantian pipa siphon wastafel"}', 'Gedung Rektorat Lantai 1', NULL, '2026-11-01 20:40:27', 'menunggu'),
(5, 2, 'Drainase Lingkungan', 'Saluran drainase depan lab TRPL tersumbat sampah dan endapan lumpur berbau busuk', '{"genangan_air": true, "potensi_vektor": "Jentik nyamuk demam berdarah (DBD)", "tingkat_urgensi": "Tinggi", "kategori_fasilitas": "Drainase & Lingkungan", "kondisi_kebersihan": "Tersumbat Lumpur & Sampah", "tindakan_dibutuhkan": "Pembersihan got drainase dan penaburan bubuk larvasida"}', 'Depan Gedung Laboratorium TRPL', NULL, '2026-11-01 20:40:27', 'diproses'),
(6, 3, 'Fasilitas Kebersihan', 'Tempat cuci tangan lantai 2 perpustakaan tidak ada sabun dan tisu pengering', '{"tingkat_urgensi": "Rendah", "kategori_fasilitas": "Fasilitas Kebersihan", "kondisi_kebersihan": "Bersih", "perlengkapan_kurang": ["Sabun cair cuci tangan", "Tisu pengering"], "tindakan_dibutuhkan": "Pengisian ulang sabun cuci tangan dan tisu"}', 'Gedung Perpustakaan Pusat Lantai 2', NULL, '2026-11-01 20:40:27', 'menunggu'),
(11, 5, 'Sanitasi Toilet', 'Kloset toilet asrama mahasiswa tersumbat parah dan air limbah meluap ke koridor', '{"pasokan_air": "Mengalir Normal", "fasilitas_rusak": ["Kloset tersumbat parah"], "tingkat_urgensi": "Tinggi", "kategori_fasilitas": "Sanitasi & Toilet", "kondisi_kebersihan": "Sangat Kotor / Meluap", "tindakan_dibutuhkan": "Pembersihan darurat dan penanganan pipa sedot WC"}', 'Gedung Asrama Mahasiswa Blok A', NULL, '2026-11-10 02:27:57', 'menunggu'),
(13, 1, 'Kualitas Ruangan', 'Ruang kelas 301 berdebu tebal dan filter AC kotor berjamur menimbulkan bau apek', '{"filter_ac": "Berjamur dan kotor", "tingkat_urgensi": "Sedang", "gangguan_kesehatan": "Memicu bersin dan alergi mahasiswa", "kategori_fasilitas": "Kualitas Ruangan", "kondisi_kebersihan": "Berdebu dan Lembab", "tindakan_dibutuhkan": "Service cuci AC dan pembersihan ruangan secara menyeluruh"}', 'Gedung Kuliah Lantai 3 Ruang 301', NULL, '2026-11-13 14:14:14', 'menunggu');

-- ----------------------------------------------------------------------------
-- 3. Data `verifikasi_laporan`
-- ----------------------------------------------------------------------------
INSERT INTO `verifikasi_laporan` (`id_verifikasi`, `id_laporan`, `id_admin`, `tanggal_verifikasi`, `hasil_verifikasi`, `catatan_verifikasi`) VALUES
(123456, 1, 4, '2026-11-02 15:50:43', 'disetujui', 'Laporan kerusakan fasilitas valid, telah dikoordinasikan ke tim sarana prasarana dan teknisi pipa'),
(345678, 2, 4, '2026-11-02 15:55:57', 'disetujui', 'Laporan higienitas valid, surat peringatan sanitasi diterbitkan untuk pengelola stan kantin 03'),
(543326, 3, 4, '2026-11-03 10:15:00', 'disetujui', 'Titik tumpukan sampah diverifikasi, pengangkutan sampah ke TPS utama kampus dijadwalkan sore ini'),
(543327, 4, 4, '2026-11-03 15:54:00', 'disetujui', 'Laporan wastafel bocor diverifikasi, suku cadang pipa pengganti telah disiapkan bagian logistik'),
(543328, 5, 4, '2026-11-04 15:52:00', 'disetujui', 'Laporan selokan tersumbat valid, tim sanitasi lingkungan dijadwalkan melakukan pengerukan lumpur got'),
(543329, 6, 4, '2026-11-04 15:54:00', 'disetujui', 'Laporan fasilitas kebersihan diverifikasi, logistik sabun cair dan tisu telah disetujui untuk di-refill');

-- ----------------------------------------------------------------------------
-- 4. Data `tindak_lanjut` (Penanganan oleh Petugas)
-- ----------------------------------------------------------------------------
INSERT INTO `tindak_lanjut` (`id_tindak_lanjut`, `id_laporan`, `id_petugas`, `tanggal_penanganan`, `catatan_perbaikan`, `status_akhir`) VALUES
(1, 1, 6, '2026-11-02 16:30:00', 'Pembersihan awal selesai; menunggu penggantian kran dan katup pipa utama dari logistik', 'belum_selesai'),
(2, 2, 7, '2026-11-03 09:00:00', 'Inspeksi lapangan dan pembinaan higiene dilakukan kepada pengelola Stan 03; jadwal evaluasi ulang H+3', 'belum_selesai'),
(3, 3, 6, '2026-11-03 16:45:00', 'Seluruh tumpukan sampah diangkut ke TPS utama dan 2 bak sampah baru telah ditempatkan', 'selesai'),
(4, 5, 7, '2026-11-05 08:30:00', 'Pengerukan lumpur saluran drainase sedang berlangsung sepanjang 15 meter depan Lab TRPL', 'belum_selesai');

-- ----------------------------------------------------------------------------
-- 5. Data `riwayat_status_laporan`
-- ----------------------------------------------------------------------------
INSERT INTO `riwayat_status_laporan` (`id_riwayat`, `id_laporan`, `id_pengguna`, `status_sebelumnya`, `status_baru`, `tanggal_perubahan`, `catatan`) VALUES
(212, 1, 4, 'menunggu', 'diproses', '2026-11-02 15:50:57', 'Petugas kebersihan dan teknisi pipa air sedang menuju lokasi toilet Gedung Kuliah Lt 2'),
(234, 2, 4, 'menunggu', 'diproses', '2026-11-02 15:55:59', 'Tim sanitasi telah ditugaskan menindaklanjuti higienitas Stan Kantin 03'),
(255, 3, 6, 'menunggu', 'diproses', '2026-11-03 10:30:00', 'Petugas kebersihan kampus sedang melakukan pengangkutan tumpukan sampah ke TPS utama'),
(256, 3, 6, 'diproses', 'selesai', '2026-11-03 16:45:00', 'Pengangkutan sampah dan penggantian bak sampah belakang Gedung B telah selesai'),
(257, 5, 7, 'menunggu', 'diproses', '2026-11-05 08:30:00', 'Pengerukan endapan lumpur got dan pembersihan sampah plastik drainase sedang dikerjakan');

-- ----------------------------------------------------------------------------
-- 6. Data `notifikasi`
-- ----------------------------------------------------------------------------
INSERT INTO `notifikasi` (`id_notifikasi`, `id_pengguna`, `id_laporan`, `judul_notifikasi`, `isi_notifikasi`, `tanggal_dibuat`, `status_baca`) VALUES
(1, 1, 1, 'Laporan #1 Sedang Diproses', 'Laporan Sanitasi Toilet di Gedung Kuliah Terpadu Lantai 2 telah disetujui admin dan sedang ditangani petugas.', '2026-11-02 15:51:00', 'sudah_dibaca'),
(2, 1, 3, 'Laporan #3 Telah Selesai', 'Penanganan tumpukan sampah di Area Terbuka Belakang Gedung B telah selesai dilaksanakan.', '2026-11-03 16:50:00', 'sudah_dibaca'),
(3, 2, 5, 'Laporan #5 Sedang Diproses', 'Tim sanitasi sedang membersihkan saluran drainase depan Gedung Laboratorium TRPL.', '2026-11-05 08:35:00', 'belum_dibaca'),
(4, 5, 11, 'Laporan #11 Berhasil Diterima', 'Laporan sanitasi toilet Asrama Mahasiswa Blok A telah tercatat dan menunggu verifikasi admin.', '2026-11-10 02:28:05', 'belum_dibaca');

-- ----------------------------------------------------------------------------
-- 7. Data `evaluasi_kesehatan`
-- ----------------------------------------------------------------------------
INSERT INTO `evaluasi_kesehatan` (`id_evaluasi`, `id_petugas`, `periode_evaluasi`, `kategori_keluhan`, `hasil_evaluasi`, `rekomendasi`, `tanggal_evaluasi`) VALUES
(1, 6, 'November 2026', 'Sanitasi Toilet', 'Terdapat 3 laporan kerusakan sanitasi toilet (kran patah, pipa wastafel bocor, kloset tersumbat) yang menjadi kategori keluhan terbanyak.', 'Jadwalkan inspeksi preventif mingguan pada instalasi pipa dan ketersediaan air bersih di seluruh gedung kuliah serta asrama.', '2026-11-30'),
(2, 7, 'November 2026', 'Higienitas Kantin & Drainase', 'Masih ditemukan genangan drainase berpotensi vektor DBD dan kepatuhan penutupan makanan kantin yang belum merata.', 'Lakukan sosialisasi standar sanitasi pangan kepada seluruh pengelola stan kantin dan pembersihan rutin selokan menjelang musim hujan.', '2026-11-30');

-- ----------------------------------------------------------------------------
-- 8. Data `konten_edukasi`
-- ----------------------------------------------------------------------------
INSERT INTO `konten_edukasi` (`id_edukasi`, `id_petugas`, `judul`, `isi_materi`, `kategori`, `tanggal_publikasi`) VALUES
(1, 6, 'Panduan Cuci Tangan 6 Langkah WHO di Lingkungan Kampus', 'Cuci tangan pakai sabun selama minimal 20 detik sebelum makan, setelah menggunakan toilet, dan setelah beraktivitas di laboratorium membantu memutus rantai penularan penyakit.', 'Sanitasi & Higiene', '2026-11-05'),
(2, 7, 'Pencegahan Demam Berdarah (3M Plus) di Area Kampus', 'Laporkan segera genangan air atau saluran drainase tersumbat melalui Sistem SehatKu untuk mencegah berkembangbiaknya jentik nyamuk Aedes aegypti.', 'Kesehatan Lingkungan', '2026-11-12');

-- ----------------------------------------------------------------------------
-- Verifikasi ringkas jumlah data di seluruh 8 tabel
-- ----------------------------------------------------------------------------
SELECT 'pengguna' AS tabel, COUNT(*) AS jumlah_baris FROM pengguna
UNION ALL SELECT 'laporan_keluhan', COUNT(*) FROM laporan_keluhan
UNION ALL SELECT 'verifikasi_laporan', COUNT(*) FROM verifikasi_laporan
UNION ALL SELECT 'tindak_lanjut', COUNT(*) FROM tindak_lanjut
UNION ALL SELECT 'riwayat_status_laporan', COUNT(*) FROM riwayat_status_laporan
UNION ALL SELECT 'notifikasi', COUNT(*) FROM notifikasi
UNION ALL SELECT 'evaluasi_kesehatan', COUNT(*) FROM evaluasi_kesehatan
UNION ALL SELECT 'konten_edukasi', COUNT(*) FROM konten_edukasi;
