# Rancangan Proses Bisnis dan Basis Data — Sistem Informasi SehatKu

**Mata Kuliah:** Praktik Basis Data (`RPL24108`) — Modul 15  
**Kelompok:** SDG 3 Kelompok 4 (Kelas TRPL 1B)  
**Anggota:**
1. Alexsandria C.A (`264311034`)
2. Glendy Devanno Ardiansyah Putra (`264311043`)
3. Restu Prayuga (`264311056`)

**Objek Organisasi:** Unit Layanan Kesehatan, Kebersihan, dan Sarana Prasarana Lingkungan Kampus (Proyek **Sistem Informasi SehatKu** — mendukung *SDG 3: Good Health and Well-Being*).  
**Arsitektur Penyimpanan (*Polyglot Persistence*):**
- **DBMS Sumber / Utama:** MySQL 8.0 / MariaDB (`InnoDB`) — database `sistem_sehatku`
- **DBMS Tujuan Migrasi:** Amazon DynamoDB Local (*Key-Value Store*) — tabel `laporan_keluhan_key`

---

## 1. Identifikasi Aktor dan Proses Bisnis Utama Organisasi

Di lingkungan kampus, pengelolaan keluhan sanitasi, kebersihan kantin, drainase, pengolahan sampah, serta edukasi kesehatan melibatkan tiga peran utama (`mahasiswa`, `admin`, `petugas`). Alur proses bisnis nyata yang diangkat ke dalam perancangan basis data meliputi **6 proses bisnis utama**:

| No | Proses Bisnis Utama | Aktor Terlibat | Deskripsi Aktivitas Nyata Organisasi |
|---|---|---|---|
| **PB-1** | **Registrasi & Manajemen Pengguna** | Mahasiswa, Petugas, Admin | Civitas akademika mendaftar akun dengan email dan NIM/NIP unik sesuai peran untuk mengakses fitur pelaporan, verifikasi, atau penanganan. |
| **PB-2** | **Pengajuan Laporan Keluhan & Akses Cepat Detail Laporan** | Mahasiswa (Pelapor) | Mahasiswa melaporkan keluhan fasilitas kesehatan/sanitasi kampus (toilet, kantin, sampah, drainase, ruang kelas) lengkap dengan lokasi, deskripsi, dan detail fasilitas berformat JSON. Data laporan juga disinkronkan ke DynamoDB Local agar detail satu laporan dapat diakses langsung berbasis *key* (`laporan:<id_laporan>`). |
| **PB-3** | **Verifikasi Laporan Keluhan** | Admin | Admin meninjau keabsahan laporan yang berstatus `menunggu`, lalu memutuskan hasil verifikasi (`disetujui` atau `ditolak`) disertai catatan koordinasi. |
| **PB-4** | **Tindak Lanjut Penanganan, Riwayat Status, & Notifikasi** | Petugas, Admin, Mahasiswa | Petugas menangani laporan yang disetujui di lapangan, mencatat perbaikan dan status akhir (`selesai`/`belum_selesai`). Setiap perubahan status direkam sebagai jejak audit pada riwayat status dan dikirimkan sebagai notifikasi ke pelapor. |
| **PB-5** | **Evaluasi Kesehatan Lingkungan Berkala** | Petugas | Petugas menyusun laporan evaluasi periodik per kategori keluhan (mis. bulanan/triwulanan) beserta rekomendasi perbaikan jangka panjang untuk pimpinan kampus. |
| **PB-6** | **Publikasi Konten Edukasi Kesehatan** | Petugas, Mahasiswa | Petugas mempublikasikan artikel/panduan edukasi kesehatan dan sanitasi lingkungan kampus agar dibaca oleh civitas akademika. |

---

## 2. Alur Proses Bisnis & Arsitektur Polyglot Persistence

```mermaid
flowchart LR
    A["1. Registrasi Pengguna\n(pengguna)"] --> B["2. Pengajuan Keluhan\n(laporan_keluhan)"]
    B --> C["3. Verifikasi Admin\n(verifikasi_laporan)"]
    C -->|Disetujui| D["4. Tindak Lanjut Petugas\n(tindak_lanjut)"]
    C -->|Catat Audit| E["Riwayat Status & Notifikasi\n(riwayat_status_laporan, notifikasi)"]
    D --> E
    D --> F["5. Evaluasi Berkala\n(evaluasi_kesehatan)"]
    F --> G["6. Publikasi Edukasi\n(konten_edukasi)"]
    B -.->|"Migrasi / Sinkronisasi\nKey-Value (Python Boto3)"| H[("Amazon DynamoDB Local\nTabel: laporan_keluhan_key\nPK: key = laporan:<id>\nAttr: value = JSON")]
```

---

## 3. Pemetaan Proses Bisnis ke Struktur Database (MySQL & DynamoDB Local)

| No. | Proses Bisnis Utama | Tabel di MySQL (`sistem_sehatku`) | Struktur / Koleksi di DBMS Tujuan (DynamoDB Local) |
|---|---|---|---|
| 1 | Registrasi & manajemen pengguna | `pengguna` | *Tetap di MySQL* (butuh constraint `UNIQUE` email/NIM-NIP & relasi FK ke seluruh tabel transaksi) |
| 2 | Pengajuan laporan keluhan & akses cepat detail laporan per ID | `laporan_keluhan` (sumber kebenaran / *System of Record*) | Tabel **`laporan_keluhan_key`** — Partition Key `key` (`String`, format `laporan:<id_laporan>`) & atribut `value` (`String` JSON seluruh detail laporan) |
| 3 | Verifikasi laporan oleh admin | `verifikasi_laporan` | *Tetap di MySQL* (butuh transaksi ACID multi-tabel & FK ke `laporan_keluhan` serta `pengguna`) |
| 4 | Penanganan tindak lanjut, jejak riwayat status, & notifikasi | `tindak_lanjut`, `riwayat_status_laporan`, `notifikasi` | *Tetap di MySQL* (audit trail relasional & konsistensi status dengan transaksi InnoDB) |
| 5 | Evaluasi kesehatan lingkungan berkala | `evaluasi_kesehatan` | *Tetap di MySQL* (data pelaporan periodik yang berelasi dengan `pengguna` petugas) |
| 6 | Publikasi konten edukasi kesehatan | `konten_edukasi` | *Tetap di MySQL* (katalog konten terstruktur dengan FK `id_petugas`) |

---

## 4. Entity Relationship Diagram (ERD) — MySQL (`sistem_sehatku`)

```mermaid
erDiagram
    PENGGUNA ||--o{ LAPORAN_KELUHAN : "melaporkan"
    PENGGUNA ||--o{ VERIFIKASI_LAPORAN : "memverifikasi (admin)"
    PENGGUNA ||--o{ TINDAK_LANJUT : "menangani (petugas)"
    PENGGUNA ||--o{ RIWAYAT_STATUS_LAPORAN : "mengubah status"
    PENGGUNA ||--o{ NOTIFIKASI : "menerima"
    PENGGUNA ||--o{ EVALUASI_KESEHATAN : "menyusun (petugas)"
    PENGGUNA ||--o{ KONTEN_EDUKASI : "mempublikasikan (petugas)"

    LAPORAN_KELUHAN ||--o{ VERIFIKASI_LAPORAN : "diverifikasi pada"
    LAPORAN_KELUHAN ||--o{ TINDAK_LANJUT : "ditindaklanjuti pada"
    LAPORAN_KELUHAN ||--o{ RIWAYAT_STATUS_LAPORAN : "memiliki riwayat"
    LAPORAN_KELUHAN ||--o{ NOTIFIKASI : "memicu (ON DELETE SET NULL)"

    PENGGUNA {
        int id_pengguna PK
        varchar nama
        varchar email UK
        varchar nim_nip UK
        varchar password
        enum peran
        datetime tanggal_daftar
        int total_laporan
    }

    LAPORAN_KELUHAN {
        int id_laporan PK
        int id_pengguna FK
        varchar jenis_keluhan
        text deskripsi
        json detail_fasilitas
        varchar lokasi
        datetime waktu_kejadian
        datetime tanggal_laporan
        enum status
    }

    VERIFIKASI_LAPORAN {
        int id_verifikasi PK
        int id_laporan FK
        int id_admin FK
        datetime tanggal_verifikasi
        enum hasil_verifikasi
        text catatan_verifikasi
    }

    TINDAK_LANJUT {
        int id_tindak_lanjut PK
        int id_laporan FK
        int id_petugas FK
        datetime tanggal_penanganan
        text catatan_perbaikan
        enum status_akhir
    }

    RIWAYAT_STATUS_LAPORAN {
        int id_riwayat PK
        int id_laporan FK
        int id_pengguna FK
        varchar status_sebelumnya
        varchar status_baru
        datetime tanggal_perubahan
        text catatan
    }

    NOTIFIKASI {
        int id_notifikasi PK
        int id_pengguna FK
        int id_laporan FK
        varchar judul_notifikasi
        text isi_notifikasi
        datetime tanggal_dibuat
        enum status_baca
    }

    EVALUASI_KESEHATAN {
        int id_evaluasi PK
        int id_petugas FK
        varchar periode_evaluasi
        varchar kategori_keluhan
        text hasil_evaluasi
        text rekomendasi
        date tanggal_evaluasi
    }

    KONTEN_EDUKASI {
        int id_edukasi PK
        int id_petugas FK
        varchar judul
        text isi_materi
        varchar kategori
        date tanggal_publikasi
    }
```

---

## 5. Pemetaan Struktur Data MySQL ke Amazon DynamoDB Local

### A. Skema Tabel Tujuan (`laporan_keluhan_key`)

| Atribut DynamoDB | Tipe Data | Peran | Keterangan |
|---|---|---|---|
| `key` | `S` (String) | **Partition Key (HASH)** | Kunci unik dengan format `laporan:<id_laporan>`, contoh: `laporan:4` |
| `value` | `S` (String) | Non-key Attribute | Objek JSON hasil serialisasi seluruh atribut penting laporan keluhan |

### B. Transformasi Atribut

| Kolom MySQL (`laporan_keluhan`) | Tujuan di DynamoDB (`laporan_keluhan_key`) | Aturan Transformasi |
|---|---|---|
| `id_laporan` (`INT`, PK) | `key` & `value.id_laporan` | Dibentuk menjadi string Partition Key `laporan:<id_laporan>` dan tetap disimpan di JSON `value` |
| `id_pengguna` (`INT`, FK) | `value.id_pengguna` | Disimpan sebagai integer di dalam JSON `value` |
| `jenis_keluhan` (`VARCHAR`) | `value.jenis_keluhan` | Disimpan sebagai string di dalam JSON `value` |
| `deskripsi` (`TEXT`) | `value.deskripsi` | Disimpan sebagai string di dalam JSON `value` |
| `detail_fasilitas` (`JSON`) | `value.detail_fasilitas` | Diparse menjadi objek JSON bersarang (*nested object*) di dalam `value` |
| `lokasi` (`VARCHAR`) | `value.lokasi` | Disimpan sebagai string di dalam JSON `value` |
| `waktu_kejadian` (`DATETIME`) | `value.waktu_kejadian` | Dikonversi menjadi string ISO-8601 (atau `null` jika kosong) |
| `tanggal_laporan` (`DATETIME`) | `value.tanggal_laporan` | Dikonversi menjadi string ISO-8601 |
| `status` (`ENUM`) | `value.status` | Disimpan sebagai string (`menunggu`, `diproses`, `selesai`, `ditolak`) |

### C. Contoh Representasi Item di DynamoDB Local

```json
{
  "key": "laporan:4",
  "value": "{\"id_laporan\": 4, \"id_pengguna\": 2, \"jenis_keluhan\": \"Sanitasi Toilet\", \"deskripsi\": \"Wastafel toilet wanita gedung rektorat bocor menimbulkan becek di lantai\", \"detail_fasilitas\": {\"pasokan_air\": \"Mengalir Lemah\", \"fasilitas_rusak\": [\"Pipa pembuangan wastafel bocor\"], \"tingkat_urgensi\": \"Sedang\"}, \"lokasi\": \"Gedung Rektorat Lantai 1\", \"waktu_kejadian\": null, \"tanggal_laporan\": \"2026-11-01T20:40:27\", \"status\": \"menunggu\"}"
}
```
