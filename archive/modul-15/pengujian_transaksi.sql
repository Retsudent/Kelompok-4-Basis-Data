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
```[cite: 1]

### Catatan Penyesuaian
* Tabel `laporan_keluhan` pada `sistem_sehatku_new.sql` memiliki kolom `id_laporan` dan `status` (dengan nilai `ENUM('menunggu','diproses','selesai','ditolak')`), tanpa kolom `status_verifikasi`, `catatan_admin`, atau `verified_by`[cite: 1].
* Tabel riwayat yang tersedia pada dump adalah `riwayat_status_laporan` (dengan kolom `id_laporan`, `id_pengguna`, `status_sebelumnya`, `status_baru`, `tanggal_perubahan`, dan `catatan`), serta `id_pengguna = 4` merujuk pada `Admin` di tabel `pengguna`[cite: 1].
* Kolom `id_riwayat` bersifat `AUTO_INCREMENT` pada definisi indeks/dump, sehingga bisa dilewatkan agar otomatis terisi atau diisi manual sesuai kebutuhan[cite: 1].

Apakah Anda juga ingin versi transaksi yang sekaligus menyisipkan baris baru ke tabel `verifikasi_laporan`?