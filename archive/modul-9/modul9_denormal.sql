-- 1. Menghitung total laporan keluhan yang diajukan oleh setiap pengguna
SELECT 
    p.id_pengguna,
    p.nama AS nama_pengguna,
    p.peran,
    COUNT(lk.id_laporan) AS total_laporan_terhitung
FROM pengguna p
LEFT JOIN laporan_keluhan lk ON p.id_pengguna = lk.id_pengguna
GROUP BY p.id_pengguna, p.nama, p.peran;

-- 2. A. Menambahkan atribut redundan (turunan) pada tabel master (pengguna)
-- (Catatan: pada dump sistem_sehatku_new.sql, kolom total_laporan sudah ada;
-- gunakan ALTER TABLE jika ingin membuat kolom baru atau menjalankan ulang dari awal)
ALTER TABLE pengguna 
ADD COLUMN total_laporan INT DEFAULT 0;

-- B. Mengisi kolom turunan tersebut dengan data hasil agregasi dari tabel laporan_keluhan
UPDATE pengguna p
SET total_laporan = (
    SELECT COUNT(lk.id_laporan)
    FROM laporan_keluhan lk
    WHERE lk.id_pengguna = p.id_pengguna
);

-- 3. Query baca yang sangat cepat untuk fitur dasbor tanpa JOIN atau agregasi
SELECT 
    id_pengguna,
    nama AS nama_pengguna,
    peran,
    total_laporan
FROM pengguna
ORDER BY total_laporan DESC, id_pengguna ASC;