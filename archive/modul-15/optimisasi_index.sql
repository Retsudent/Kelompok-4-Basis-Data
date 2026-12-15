-- ==========================================
-- OPTIMASI INDEKS - sistem_sehatku
-- ==========================================
USE sistem_sehatku;

-- 1. Indeks komposit untuk filter status dan tanggal pada laporan_keluhan
-- (Catatan: di dump sudah ada idx_laporan_jenis_tgl_status dan idx_laporan_status_tgl_jenis)
CREATE INDEX idx_laporan_status_lokasi_tgl 
ON laporan_keluhan (status, lokasi, tanggal_laporan);

-- 2. Indeks komposit untuk pencarian riwayat status per laporan secara kronologis
CREATE INDEX idx_riwayat_laporan_tgl 
ON riwayat_status_laporan (id_laporan, tanggal_perubahan);

-- 3. Indeks komposit untuk rekap verifikasi per admin dan hasil verifikasi
-- (Catatan: di dump sudah ada idx_verifikasi_laporan_hasil)
CREATE INDEX idx_verifikasi_admin_hasil_tgl 
ON verifikasi_laporan (id_admin, hasil_verifikasi, tanggal_verifikasi);

-- 4. Indeks komposit untuk daftar notifikasi pengguna berdasarkan status baca dan waktu
CREATE INDEX idx_notifikasi_pengguna_baca_tgl 
ON notifikasi (id_pengguna, status_baca, tanggal_dibuat);
