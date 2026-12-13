# Bukti Unjuk Kerja Modul 15 (`evidence/`)

Folder `evidence/screenshots/` menyimpan seluruh tangkapan layar (*screenshot*) bukti implementasi MySQL, migrasi ke Amazon DynamoDB Local (`laporan_keluhan_key`), serta unjuk kerja operasi CRUD (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).

## Daftar Bukti yang Sudah Tersedia (`evidence/screenshots/`)

| No | Nama File | Kategori Bukti |
|---|---|---|
| 1 | `Mysqlphpmyadmin.jpg` | Tampilan database `sistem_sehatku` di phpMyAdmin |
| 2 | `Strukturdatabase.jpg` | Struktur tabel & skema database sumber |
| 3 | `datayangakandimigrasikan_laporan_keluhan.jpg` | Data sumber tabel `laporan_keluhan` di MySQL sebelum migrasi |
| 4 | `buktiberhasilmigrasi.jpg` | Output berhasil migrasi dari MySQL ke DynamoDB Local |
| 5 | `datasetelahmigrasidynamodb.jpg` | Tampilan data hasil migrasi di tabel `laporan_keluhan_key` |
| 6 | `bentukdatapenyimpanan.jpg` | Bentuk penyimpanan item JSON Key-Value (`key` & `value`) |
| 7 | `hanya_keydanvalue.jpg` | Struktur atribut tabel Key-Value (`key` & `value`) |
| 8 | `hasilreaddata.jpg` | Bukti unjuk kerja operasi **`SELECT` / `READ`** (`GetItem`) |
| 9 | `fotohasilmenambahkandata.jpg` | Bukti unjuk kerja operasi **`INSERT` / `CREATE`** (`PutItem`) |
| 10 | `hasilupdatedata.jpg` | Bukti unjuk kerja operasi **`UPDATE`** (`UpdateItem`) |
| 11 | `hasildeletedata.jpg` | Bukti unjuk kerja operasi **`DELETE`** (`DeleteItem`) |

> **Catatan:** Apabila kelompok mengambil tangkapan layar baru saat demo Modul 15 (misalnya dari `crud_key_value_pengujian.py`, `crud_key_value_data_asli.py`, atau `crud_unjuk_kerja_otomatis.py`), simpan ke folder `evidence/screenshots/` ini agar seluruh bukti tetap terpusat.
