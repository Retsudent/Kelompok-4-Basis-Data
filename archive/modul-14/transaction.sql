USE sistem_sehatku;

-- 1. Transaksi berhasil (UPDATE + COMMIT)
START TRANSACTION;
UPDATE laporan_keluhan
SET status = 'diproses'
WHERE id_laporan = 4;
SELECT id_laporan, id_pengguna, jenis_keluhan, status FROM laporan_keluhan WHERE id_laporan = 4;
COMMIT;
SELECT id_laporan, id_pengguna, jenis_keluhan, status FROM laporan_keluhan WHERE id_laporan = 4;

-- 2. Transaksi dibatalkan (UPDATE + ROLLBACK)
START TRANSACTION;
UPDATE laporan_keluhan
SET status = 'ditolak'
WHERE id_laporan = 4;
SELECT id_laporan, id_pengguna, jenis_keluhan, status FROM laporan_keluhan WHERE id_laporan = 4;
ROLLBACK;
SELECT id_laporan, id_pengguna, jenis_keluhan, status FROM laporan_keluhan WHERE id_laporan = 4;

-- 3. Beberapa operasi dalam satu transaksi + COMMIT
START TRANSACTION;
UPDATE laporan_keluhan
SET status = 'selesai'
WHERE id_laporan = 4;
UPDATE laporan_keluhan
SET lokasi = 'Gedung Rektorat Lantai 1 (Area Wastafel Wanita)'
WHERE id_laporan = 4;
SELECT id_laporan, status, lokasi FROM laporan_keluhan WHERE id_laporan = 4;
COMMIT;
SELECT id_laporan, status, lokasi FROM laporan_keluhan WHERE id_laporan = 4;