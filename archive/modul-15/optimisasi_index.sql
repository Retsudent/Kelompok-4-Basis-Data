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
```[cite: 1]

### Catatan Penyesuaian
* Tabel pada `sistem_sehatku_new.sql` tidak memiliki kolom seperti `kecamatan`, `ulasan_lokasi`, atau `tarif_lokasi`, sehingga indeks di atas dibuat berdasarkan kolom nyata dari tabel `laporan_keluhan`, `riwayat_status_laporan`, `verifikasi_laporan`, dan `notifikasi`[cite: 1].
* Jika Anda menjalankan skrip ini di atas *dump* `sistem_sehatku_new.sql` yang sudah memiliki beberapa indeks bawaan, pastikan nama indeks tidak bentrok dengan indeks yang sudah ada pada file tersebut[cite: 1].

Apakah Anda juga membutuhkan perintah `EXPLAIN` atau `SHOW INDEX` untuk membuktikan efek indeks-indeks di atas pada *query* di `sistem_sehatku`?