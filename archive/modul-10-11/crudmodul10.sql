-- ==========================================
-- PRAKTIK OPERASI CRUD - sistem_sehatku
-- ==========================================

-- Create (tambah data baru ke pengguna)
INSERT INTO pengguna (nama, email, nim_nip, password, peran) 
VALUES ('Rina Wijaya', 'rina.wijaya@gmail.com', '2301009', '12345', 'mahasiswa');

-- Read (tampilkan laporan keluhan beserta nama pelapor & perannya)
SELECT 
    lk.id_laporan,
    p.nama AS nama_pelapor,
    p.peran,
    lk.jenis_keluhan,
    lk.lokasi,
    lk.status
FROM laporan_keluhan lk
JOIN pengguna p ON lk.id_pengguna = p.id_pengguna;

-- Update (perbarui status dan lokasi laporan keluhan)
UPDATE laporan_keluhan 
SET status = 'diproses', lokasi = 'Gedung Rektorat Lantai 1 (Area Wastafel)' 
WHERE id_laporan = 4;

-- Delete (hapus data laporan keluhan tertentu)
DELETE FROM laporan_keluhan WHERE id_laporan = 269;


-- ==========================================
-- PENGUJIAN INTEGRITAS REFERENSIAL
-- ==========================================

-- Gagal jika FOREIGN KEY ke pengguna memakai ON DELETE RESTRICT dan id_pengguna masih dipakai di laporan_keluhan
DELETE FROM pengguna
WHERE id_pengguna = 1;
-- Tidak bisa dihapus karena id_pengguna = 1 masih dirujuk oleh baris pada tabel laporan_keluhan (mencegah orphan data).

-- Gagal karena id_pengguna = 999 tidak ada di tabel pengguna
INSERT INTO laporan_keluhan (id_laporan, id_pengguna, jenis_keluhan, deskripsi, lokasi, status)
VALUES (300, 999, 'Fasilitas Kebersihan', 'Tempat sampah penuh di koridor', 'Gedung B Lantai 1', 'menunggu');


-- ==========================================
-- PENGUJIAN COMMIT
-- ==========================================

-- Mulai transaksi
START TRANSACTION;

-- 1. Tambah data pengguna baru
INSERT INTO pengguna (id_pengguna, nama, email, nim_nip, password, peran) 
VALUES (11, 'Sinta Lestari', 'sinta.lestari@gmail.com', '2301010', '12345', 'mahasiswa');

-- 2. Tambah data laporan keluhan yang terikat pada id_pengguna = 11
INSERT INTO laporan_keluhan (id_laporan, id_pengguna, jenis_keluhan, deskripsi, lokasi, status) 
VALUES (301, 11, 'Kualitas Ruangan', 'Lampu kelas redup dan ventilasi kurang lancar', 'Gedung Kuliah Lantai 2 Ruang 204', 'menunggu');

-- Simpan perubahan secara permanen ke database
COMMIT;


-- ==========================================
-- PENGUJIAN ROLLBACK
-- ==========================================

-- Mulai transaksi
START TRANSACTION;

-- Tambah data uji coba yang salah atau batal
INSERT INTO pengguna (id_pengguna, nama, email, nim_nip, password, peran) 
VALUES (12, 'Pengguna Batal', 'batal.user@gmail.com', '2301099', '12345', 'mahasiswa');

-- Batalkan seluruh operasi sejak perintah START TRANSACTION
ROLLBACK;


-- ==========================================
-- PENGUJIAN INDEX
-- ==========================================

-- Cek rencana eksekusi query sebelum membuat index tambahan pada lokasi
EXPLAIN SELECT * FROM laporan_keluhan WHERE lokasi = 'Gedung Kuliah Terpadu Lantai 2';

-- Buat index pada kolom lokasi
CREATE INDEX idx_laporan_lokasi ON laporan_keluhan(lokasi);

-- Pengujian setelah membuat index
EXPLAIN SELECT * FROM laporan_keluhan WHERE lokasi = 'Gedung Kuliah Terpadu Lantai 2';
```[cite: 1]

### Catatan Penyesuaian
* Pada dump asli `sistem_sehatku_new.sql`, relasi `fk_laporan_pengguna` dibuat tanpa `ON DELETE` eksplisit (default `RESTRICT` di MySQL/InnoDB), dan baris `id_laporan = 269` sudah ada di tabel `laporan_keluhan` sehingga cocok dipakai sebagai contoh `DELETE`[cite: 1].
* Pada tabel `laporan_keluhan` sudah terdapat beberapa indeks bawaan seperti `idx_status_laporan` dan `idx_id_pengguna`, sehingga pengujian `CREATE INDEX` di atas menggunakan kolom `lokasi` yang belum terindeks[cite: 1].

Apakah ada bagian skrip lain (misalnya `JOIN` antar tabel `verifikasi_laporan` atau `riwayat_status_laporan`) yang juga ingin dibuatkan versinya?