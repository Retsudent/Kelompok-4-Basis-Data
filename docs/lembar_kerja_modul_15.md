# Lembar Kerja Praktikum — Modul 15
## Proyek Perancangan Basis Data

**Mata Kuliah:** Praktik Basis Data (`RPL24108`) — Pertemuan 15  
**Model Pembelajaran:** Praktikum Berbasis Proyek (PjBL)  
**Proyek Kelompok:** Sistem Informasi SehatKu (`sistem_sehatku`)

---

## 0. Jawaban Pre-Test (Bagian 4.B Modul 15)

1. **Mengapa perancangan struktur basis data harus berangkat dari pemahaman proses bisnis organisasi?**  
   Karena basis data bertugas merekam, mengolah, dan menyajikan informasi dari aktivitas nyata organisasi. Tanpa memahami proses bisnis (aktor, alur kerja, aturan validasi, dan keluaran yang dibutuhkan), struktur tabel/koleksi berisiko tidak lengkap, terjadi redundansi data, relasi antar-entitas tidak tepat, atau gagal mendukung operasional harian organisasi.

2. **Bagaimana cara memastikan struktur data pada DBMS tujuan tetap selaras dengan kebutuhan data organisasi?**  
   Dengan memetakan secara eksplisit *workload* dan kebutuhan akses proses bisnis terlebih dahulu, menentukan ruang lingkup data yang tepat untuk dimigrasikan, membuat aturan pemetaan atribut (*schema mapping*) dari DBMS sumber ke DBMS tujuan (misal PK `id_laporan` → Partition Key `laporan:<id_laporan>` dan atribut laporan → JSON `value`), serta memvalidasi jumlah data, kelengkapan atribut, dan hasil operasi CRUD setelah migrasi.

3. **Operasi dasar apa saja yang wajib dibuktikan saat unjuk kerja pada DBMS tujuan migrasi?**  
   Empat operasi dasar **CRUD**: **`SELECT`** (membaca/menyaring data), **`INSERT`** (menambahkan data baru), **`UPDATE`** (memperbarui data yang sudah ada secara tepat), dan **`DELETE`** (menghapus data uji secara terkontrol disertai verifikasi hasil dengan `SELECT`).

---

## A. Identitas Proyek Kelompok (Lembar Kerja 6.A)

| Komponen | Keterangan |
| --- | --- |
| **Nama kelompok** | SDG 3 Kelompok 4 (Kelas TRPL 1B) |
| **Anggota kelompok (NIM & Nama)** | 1. `264311034` — Alexsandria C.A<br>2. `264311043` — Glendy Devanno Ardiansyah Putra<br>3. `264311056` — Restu Prayuga |
| **Objek & proses bisnis organisasi** | Unit Layanan Kesehatan, Kebersihan, dan Sarana Prasarana Lingkungan Kampus (**Sistem Informasi SehatKu**) — mencakup 6 proses bisnis utama: (1) Registrasi & manajemen pengguna, (2) Pengajuan laporan keluhan fasilitas & sanitasi, (3) Verifikasi laporan oleh admin, (4) Tindak lanjut penanganan, riwayat status, & notifikasi, (5) Evaluasi kesehatan lingkungan berkala, dan (6) Publikasi konten edukasi kesehatan. |
| **DBMS sumber** | MySQL 8.0 / MariaDB (`InnoDB`, database `sistem_sehatku`; dump final `mysql/sistem_sehatku_modul15.sql` berisi 189 laporan, 142 verifikasi, 142 riwayat, 10 pengguna) |
| **DBMS tujuan migrasi** | Amazon DynamoDB Local (*Key-Value Store*, tabel `laporan_keluhan_key`, endpoint `http://localhost:8000`, diakses via Python `boto3`) |
| **Tautan repositori Git** | https://github.com/Retsudent/Kelompok-4-Basis-Data |

---

## B. Pemetaan Proses Bisnis ke Struktur Database (Lembar Kerja 6.B)

| No. | Proses Bisnis Utama | Tabel di MySQL (`sistem_sehatku`) | Struktur / Koleksi di DBMS Tujuan (Amazon DynamoDB Local) |
| --- | --- | --- | --- |
| 1 | **Registrasi & Manajemen Pengguna** (mahasiswa, petugas, admin) | `pengguna` (PK: `id_pengguna`, UNIQUE: `email`, `nim_nip`) | *Tetap di MySQL* — membutuhkan validasi keunikan akun dan menjadi referensi *Foreign Key* untuk seluruh tabel operasional. |
| 2 | **Pengajuan Laporan Keluhan & Akses Cepat Detail Laporan per ID** | `laporan_keluhan` (PK: `id_laporan`, FK: `id_pengguna`, kolom `detail_fasilitas` JSON, composite index) | **Tabel `laporan_keluhan_key`** — Partition Key `key` (`String`, format `laporan:<id_laporan>` untuk data asli dan `uji:laporan:<id>` untuk mode pengujian aman) & atribut `value` (`String` berisi JSON detail laporan keluhan). |
| 3 | **Verifikasi Laporan Keluhan oleh Admin** | `verifikasi_laporan` (PK: `id_verifikasi`, FK: `id_laporan`, `id_admin`) | *Tetap di MySQL* — membutuhkan transaksi ACID multi-tabel (`COMMIT`/`ROLLBACK`) bersama perubahan status laporan. |
| 4 | **Tindak Lanjut Penanganan, Pelacakan Riwayat Status, & Notifikasi** | `tindak_lanjut`, `riwayat_status_laporan`, `notifikasi` | *Tetap di MySQL* — menyimpan jejak audit relasional, riwayat perubahan status, dan notifikasi dengan integritas *Foreign Key*. |
| 5 | **Evaluasi Kesehatan Lingkungan Berkala** | `evaluasi_kesehatan` (PK: `id_evaluasi`, FK: `id_petugas`) | *Tetap di MySQL* — data pelaporan periodik terstruktur yang berelasi dengan petugas penyusun. |
| 6 | **Publikasi Konten Edukasi Kesehatan** | `konten_edukasi` (PK: `id_edukasi`, FK: `id_petugas`) | *Tetap di MySQL* — katalog artikel edukasi kesehatan kampus yang terhubung dengan petugas penulis. |

---

## C. Bukti Unjuk Kerja CRUD pada DBMS Tujuan (Lembar Kerja 6.C)

> **Skrip eksekusi:** `target-db/crud_key_value_pengujian.py` (mode aman key `uji:laporan:<id>`), `target-db/crud_key_value_data_asli.py` (data asli `laporan:<id>`), `target-db/get_key_value.py`, dan `target-db/crud_unjuk_kerja_otomatis.py` pada tabel `laporan_keluhan_key` (Amazon DynamoDB Local `http://localhost:8000`).

| Operasi | Perintah yang Dijalankan | Hasil / Kondisi Data Setelah Eksekusi |
| --- | --- | --- |
| **`SELECT`** | `table.get_item(Key={"key": "laporan:2"})` (atau `uji:laporan:001`) dan `table.scan(FilterExpression="begins_with(#k, :prefix)", ...)` | `GetItem` mengembalikan 1 item utuh dalam format JSON berdasarkan Partition Key; `Scan` dengan `FilterExpression` menampilkan seluruh daftar item sesuai filter/prefix. *(Bukti: `evidence/screenshots/hasilreaddata.jpg`)* |
| **`INSERT`** | `table.put_item(Item={"key": key, "value": json.dumps(data, ensure_ascii=False)}, ConditionExpression="attribute_not_exists(#k)", ExpressionAttributeNames={"#k": "key"})` | Item baru berhasil ditambahkan tanpa menimpa key yang sudah ada (`ConditionExpression`), terkonfirmasi langsung saat dibaca kembali dengan `GetItem`. *(Bukti: `evidence/screenshots/fotohasilmenambahkandata.jpg`)* |
| **`UPDATE`** | `table.update_item(Key={"key": key}, UpdateExpression="SET #v = :value", ExpressionAttributeNames={"#v": "value"}, ExpressionAttributeValues={":value": json.dumps(data, ensure_ascii=False)})` (atau `put_item` dengan `ConditionExpression="attribute_exists(#k)"`) | Atribut di dalam JSON `value` (misalnya `status` dari `'menunggu'` menjadi `'diproses'`, deskripsi, dan lokasi) berhasil diperbarui secara terkontrol. *(Bukti: `evidence/screenshots/hasilupdatedata.jpg`)* |
| **`DELETE`** | `table.delete_item(Key={"key": key}, ConditionExpression="attribute_exists(#k)", ExpressionAttributeNames={"#k": "key"})` diikuti verifikasi `table.get_item(Key={"key": key})` | Item uji berhasil dihapus dari tabel `laporan_keluhan_key`. Verifikasi ulang dengan `GetItem` mengembalikan `"Data tidak ditemukan"`, membuktikan penghapusan tuntas dan data asli tetap aman. *(Bukti: `evidence/screenshots/hasildeletedata.jpg`)* |

---

## D. Checklist Persiapan Presentasi & Unjuk Kerja (Bagian 7)

- [x] Rancangan proses bisnis & diagram ERD/arsitektur lengkap (`design/`).
- [x] Skrip database MySQL final & data uji siap dijalankan ulang (`mysql/`).
- [x] Skrip migrasi & CRUD pada Amazon DynamoDB Local teruji (`target-db/`).
- [x] Bukti tangkapan layar eksekusi tersimpan rapi (`evidence/screenshots/`).
- [x] Repositori Git (`https://github.com/Retsudent/Kelompok-4-Basis-Data`) telah dirapikan sesuai struktur Modul 15.

---

## E. Jawaban Post-Test (Bagian 8.B Modul 15)

1. **Jelaskan keterkaitan antara proses bisnis organisasi yang Anda pilih dengan struktur database yang dibuat!**  
   Proyek **Sistem Informasi SehatKu** memodelkan alur nyata pengelolaan kesehatan dan sanitasi lingkungan kampus secara menyeluruh. Setiap aktivitas bisnis dipetakan langsung ke wadah data yang sesuai: registrasi civitas akademika ke `pengguna`; pengajuan keluhan sanitasi/fasilitas (beserta atribut fleksibel berformat JSON pada `detail_fasilitas`) ke `laporan_keluhan`; pemeriksaan keabsahan oleh admin ke `verifikasi_laporan`; penanganan lapangan oleh petugas ke `tindak_lanjut`; pelacakan progres dan pemberitahuan pelapor ke `riwayat_status_laporan` dan `notifikasi`; serta pelaporan berkala dan edukasi kampus ke `evaluasi_kesehatan` dan `konten_edukasi`. Untuk mendukung pembacaan cepat detail satu laporan berdasarkan ID tanpa `JOIN`, data `laporan_keluhan` dimigrasikan ke tabel `laporan_keluhan_key` pada Amazon DynamoDB Local berpola *Key-Value Store*.

2. **Apa perbedaan cara menjalankan `SELECT`, `INSERT`, `UPDATE`, dan `DELETE` antara MySQL dan DBMS tujuan kelompok Anda?**  
   - **MySQL (RDBMS / SQL deklaratif):** Menggunakan perintah SQL standar (`SELECT ... FROM ... WHERE ...`, `INSERT INTO ... VALUES (...)`, `UPDATE ... SET ... WHERE ...`, `DELETE FROM ... WHERE ...`) terhadap tabel dan kolom, mendukung `JOIN` multi-tabel, filter fleksibel lintas kolom, serta transaksi ACID.
   - **Amazon DynamoDB Local (*Key-Value Store* via SDK Python `boto3`):** Menggunakan pemanggilan API berbasis *Partition Key*: `SELECT` via `get_item(Key={"key": ...})` atau `scan(FilterExpression=...)`; `INSERT` via `put_item(Item={"key": ..., "value": json_str})` dengan `ConditionExpression="attribute_not_exists(#k)"`; `UPDATE` via `update_item(...)` atau `put_item` bersyarat `attribute_exists(#k)` setelah memodifikasi payload JSON `value`; dan `DELETE` via `delete_item(Key={"key": ...})` diikuti verifikasi `get_item`.

3. **Kendala apa yang muncul saat mengimplementasikan rancangan ke DBMS tujuan dan bagaimana kelompok menyelesaikannya?**  
   - **Perbedaan tipe data & serialisasi JSON:** Kolom `DATETIME`/`DATE` dan `JSON` dari MySQL tidak dapat langsung disimpan tanpa konversi. **Solusi:** Mengonversi tipe tanggal/waktu ke string (`default=str` / ISO-8601) dan menserialisasi seluruh atribut laporan ke dalam string JSON pada atribut `value`.
   - **Reserved keyword pada ekspresi DynamoDB:** Nama atribut `key` dan `value` merupakan *reserved keyword* di DynamoDB sehingga memicu *ValidationException* jika ditulis langsung pada `UpdateExpression`, `FilterExpression`, atau `ConditionExpression`. **Solusi:** Menggunakan alias `ExpressionAttributeNames` (`{"#k": "key"}` dan `{"#v": "value"}`).
   - **Risiko menimpa atau menghapus data asli saat demonstrasi CRUD:** Pengujian langsung terhadap `laporan:<id>` berisiko merusak data hasil migrasi. **Solusi:** Memisahkan skrip pengujian aman (`crud_key_value_pengujian.py` dengan prefix `uji:laporan:<id>`) dari skrip data asli (`crud_key_value_data_asli.py` yang dilengkapi validasi `ConditionExpression` dan konfirmasi ketik `HAPUS <id>`).
