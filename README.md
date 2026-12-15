# Praktikum Basis Data — Modul 15
## Proyek Perancangan Basis Data: Sistem Informasi SehatKu

**Mata Kuliah:** Praktik Basis Data (`RPL24108`) — Pertemuan 15  
**Kelompok:** SDG 3 Kelompok 4 (Kelas TRPL 1B)  
**Anggota:**
1. Alexsandria Cahaya Adzani (`264311034`)
2. Glendy Devanno Ardiansyah Putra (`264311043`)
3. Restu Prayuga (`264311056`)

**Objek Organisasi:** Unit Layanan Kesehatan, Kebersihan, dan Sarana Prasarana Lingkungan Kampus (**Sistem Informasi SehatKu** — `sistem_sehatku`)  
**DBMS Sumber (Utama):** MySQL 8.0 / MariaDB (`InnoDB`)  
**DBMS Tujuan Migrasi:** Amazon DynamoDB Local (*Key-Value Store* — tabel `laporan_keluhan_key`)  
**Repositori Git:** https://github.com/Retsudent/Kelompok-4-Basis-Data

---

## Ringkasan Proses Bisnis & Rancangan Database

Sistem Informasi SehatKu memetakan **6 proses bisnis utama** di lingkungan kampus ke dalam arsitektur *Polyglot Persistence* (MySQL + Amazon DynamoDB Local):

1. **Registrasi & Manajemen Pengguna** → `pengguna` (MySQL)
2. **Pengajuan Laporan Keluhan & Akses Cepat Detail per ID** → `laporan_keluhan` (MySQL) + migrasi ke tabel **`laporan_keluhan_key`** (Amazon DynamoDB Local, Partition Key `key` = `laporan:<id_laporan>`, atribut `value` = JSON)
3. **Verifikasi Laporan oleh Admin** → `verifikasi_laporan` (MySQL)
4. **Tindak Lanjut Penanganan, Riwayat Status, & Notifikasi** → `tindak_lanjut`, `riwayat_status_laporan`, `notifikasi` (MySQL)
5. **Evaluasi Kesehatan Lingkungan Berkala** → `evaluasi_kesehatan` (MySQL)
6. **Publikasi Konten Edukasi Kesehatan** → `konten_edukasi` (MySQL)

Rancangan lengkap dan diagram tersedia pada [design/rancangan_proses_bisnis_dan_database.md](design/rancangan_proses_bisnis_dan_database.md), [design/arsitektur_proses_bisnis_polyglot.png](design/arsitektur_proses_bisnis_polyglot.png), dan [design/erd_sistem_sehatku.png](design/erd_sistem_sehatku.png).

---

## Struktur Repositori (Sesuai Modul 15)

```text
Kelompok-4-Basis-Data/
│
├── README.md                                  # Ringkasan proses bisnis, rancangan, & panduan jalan
├── requirements.txt                           # Dependensi Python (boto3, pymysql)
├── design/                                    # Diagram & rancangan basis data berbasis proses bisnis
│   ├── rancangan_proses_bisnis_dan_database.md
│   ├── arsitektur_proses_bisnis_polyglot.png
│   └── erd_sistem_sehatku.png
├── mysql/                                     # Skrip DDL & data uji MySQL/MariaDB
│   ├── sistem_sehatku_modul15.sql             # Dump database final proyek (8 tabel, 189 laporan, 142 verifikasi, 142 riwayat, 10 pengguna)
│   ├── 01_schema_sistem_sehatku.sql           # Skrip DDL bersih (re-runnable, 8 tabel InnoDB + composite index)
│   └── 02_seed_data_uji.sql                   # Skrip data uji lengkap di seluruh 8 tabel
├── target-db/                                 # Struktur, migrasi, & skrip CRUD Amazon DynamoDB Local
│   ├── dynamodb_schema.md                     # Spesifikasi skema Key-Value tabel `laporan_keluhan_key`
│   ├── test_connection.py                     # Uji koneksi & daftar tabel DynamoDB Local
│   ├── 01_setup_dan_migrasi_dynamodb.py       # Pembuatan tabel `laporan_keluhan_key` & migrasi batch (dengan fallback SQL)
│   ├── migrate_key_value.py                   # Skrip ETL migrasi MySQL -> DynamoDB Local
│   ├── get_key_value.py                       # Workload query pembacaan 1 laporan berdasarkan Partition Key
│   ├── crud_key_value_pengujian.py            # Menu CRUD interaktif mode aman (key `uji:laporan:<id>`)
│   ├── crud_key_value_data_asli.py            # Menu CRUD interaktif langsung pada data asli (key `laporan:<id>`)
│   ├── crud_unjuk_kerja_otomatis.py           # Skrip demonstrasi cepat CLI (`--step select|insert|update|delete|all`)
│   └── crud_aws_cli_referensi.md              # Referensi perintah Python Boto3 & AWS CLI
├── evidence/                                  # Screenshot bukti unjuk kerja CRUD DBMS tujuan
│   ├── README.md
│   └── screenshots/                           # Tangkapan layar bukti migrasi & CRUD (Create, Read, Update, Delete)
├── docs/
│   ├── lembar_kerja_modul_15.md               # Lembar Kerja Praktikum Modul 15 & jawaban Pre/Post-Test
│   └── LAPORAN_MODUL_15_KELOMPOK_4.docx       # Laporan & Lembar Kerja Resmi Modul 15 (berbasis crud_key_value_data_asli.py)
└── archive/                                   # Arsip rapi modul-modul sebelumnya (Modul 10–13)
```

---

## Panduan Menjalankan Proyek

### 1. Menyiapkan Database MySQL/MariaDB (`sistem_sehatku`)
1. Aktifkan layanan MySQL/MariaDB (Laragon / XAMPP) lalu buka **phpMyAdmin**.
2. Buat database `sistem_sehatku` dan pilih salah satu opsi impor:
   - **Opsi A (Dump Final Proyek — 189 data laporan & indeks Modul 14):** Impor `mysql/sistem_sehatku_modul15.sql`.
   - **Opsi B (Setup Bersih & Data Uji 8 Tabel Lengkap):** Jalankan `mysql/01_schema_sistem_sehatku.sql` lalu `mysql/02_seed_data_uji.sql`.

### 2. Menyiapkan & Migrasi ke Amazon DynamoDB Local
1. Pastikan **Amazon DynamoDB Local** aktif di `http://localhost:8000`.
2. Pasang dependensi Python:
   ```bash
   pip install -r requirements.txt
   ```
3. Cek koneksi dan migrasi data ke tabel `laporan_keluhan_key`:
   ```bash
   python target-db/test_connection.py
   python target-db/01_setup_dan_migrasi_dynamodb.py
   # atau jalankan skrip ETL langsung dari MySQL:
   python target-db/migrate_key_value.py
   ```

### 3. Demonstrasi Unjuk Kerja CRUD pada Amazon DynamoDB Local
- **Mode Interaktif Aman (data uji `uji:laporan:<id>`, tidak mengubah data asli):**
  ```bash
  python target-db/crud_key_value_pengujian.py
  ```
- **Mode Interaktif Data Asli (key `laporan:<id>` dengan konfirmasi pengaman):**
  ```bash
  python target-db/crud_key_value_data_asli.py
  ```
- **Mode Cepat Berbasis Argumen (ideal untuk demonstrasi & *screenshot* per operasi):**
  ```bash
  python target-db/crud_unjuk_kerja_otomatis.py --step select
  python target-db/crud_unjuk_kerja_otomatis.py --step insert
  python target-db/crud_unjuk_kerja_otomatis.py --step update
  python target-db/crud_unjuk_kerja_otomatis.py --step delete
  ```

---

## Alur Singkat Presentasi & Unjuk Kerja (40 Menit)

1. **Proses Bisnis & Rancangan (8 menit):** Paparkan 6 proses bisnis Sistem SehatKu, diagram arsitektur (`design/arsitektur_proses_bisnis_polyglot.png`), dan ERD (`design/erd_sistem_sehatku.png`).
2. **Database MySQL (`sistem_sehatku`) (10 menit):** Tunjukkan 8 tabel, relasi *Foreign Key*, indeks komposit, dan data uji di phpMyAdmin.
3. **Unjuk Kerja Langsung CRUD DynamoDB Local (17 menit):** Jalankan `test_connection.py`, `migrate_key_value.py`, dan demonstrasikan langsung `SELECT`, `INSERT`, `UPDATE`, serta `DELETE` melalui `crud_key_value_pengujian.py` / `crud_unjuk_kerja_otomatis.py`.
4. **Tanya Jawab & Evaluasi (5 menit):** Jelaskan pembagian beban kerja MySQL vs DynamoDB Local dan kesiapan menuju Gelar Proyek (Pertemuan 16).
