USE sistem_sehatku;

-- Query setelah optimisasi (pemilihan kolom spesifik & agregasi)
SELECT
    p.id_pengguna,
    p.nama AS nama_pengguna,
    lk.jenis_keluhan,
    COUNT(lk.id_laporan) AS jumlah_laporan,
    SUM(CASE WHEN lk.status = 'selesai' THEN 1 ELSE 0 END) AS jumlah_selesai
FROM laporan_keluhan lk
JOIN pengguna p ON lk.id_pengguna = p.id_pengguna
LEFT JOIN verifikasi_laporan vl ON lk.id_laporan = vl.id_laporan
WHERE lk.status = 'diproses'
  AND vl.hasil_verifikasi = 'disetujui'
GROUP BY p.id_pengguna, p.nama, lk.jenis_keluhan
ORDER BY p.id_pengguna, lk.jenis_keluhan;

-- Analisis EXPLAIN setelah optimisasi
EXPLAIN
SELECT
    p.id_pengguna,
    p.nama AS nama_pengguna,
    lk.jenis_keluhan,
    COUNT(lk.id_laporan) AS jumlah_laporan,
    SUM(CASE WHEN lk.status = 'selesai' THEN 1 ELSE 0 END) AS jumlah_selesai
FROM laporan_keluhan lk
JOIN pengguna p ON lk.id_pengguna = p.id_pengguna
LEFT JOIN verifikasi_laporan vl ON lk.id_laporan = vl.id_laporan
WHERE lk.status = 'diproses'
  AND vl.hasil_verifikasi = 'disetujui'
GROUP BY p.id_pengguna, p.nama, lk.jenis_keluhan
ORDER BY p.id_pengguna, lk.jenis_keluhan;