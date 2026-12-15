USE sistem_sehatku;

-- Query sebelum optimisasi
SELECT *
FROM laporan_keluhan lk
JOIN pengguna p ON lk.id_pengguna = p.id_pengguna
LEFT JOIN verifikasi_laporan vl ON lk.id_laporan = vl.id_laporan
WHERE lk.status = 'diproses'
  AND vl.hasil_verifikasi = 'disetujui';

-- Analisis EXPLAIN sebelum optimisasi
EXPLAIN
SELECT *
FROM laporan_keluhan lk
JOIN pengguna p ON lk.id_pengguna = p.id_pengguna
LEFT JOIN verifikasi_laporan vl ON lk.id_laporan = vl.id_laporan
WHERE lk.status = 'diproses'
  AND vl.hasil_verifikasi = 'disetujui';