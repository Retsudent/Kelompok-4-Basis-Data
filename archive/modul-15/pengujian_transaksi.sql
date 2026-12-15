-- ==========================================
-- TRANSAKSI AUDIT PERUBAHAN STATUS - sistem_sehatku
-- ==========================================
START TRANSACTION;

-- Operasi 1: Perbarui status laporan keluhan id_laporan = 4 menjadi 'diproses'
UPDATE laporan_keluhan 
SET status = 'diproses'
WHERE id_laporan = 4;

-- Operasi 2: Catat jejak audit ke tabel riwayat_status_laporan
INSERT INTO riwayat_status_laporan (id_laporan, id_pengguna, status_sebelumnya, status_baru, tanggal_perubahan, catatan)
VALUES (4, 4, 'menunggu', 'diproses', NOW(), 'Diverifikasi admin dan diteruskan ke petugas untuk penanganan di lokasi');

COMMIT;
