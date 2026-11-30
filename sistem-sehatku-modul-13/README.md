# Migrasi Database Sistem SehatKu
## Modul 13 – Key-Value Store

Repositori ini berisi struktur pengerjaan migrasi sebagian data dari MySQL ke DynamoDB Local.

### Konfigurasi proyek
- Database sumber: `sistem_sehatku`
- Tabel sumber: `laporan_keluhan`
- DBMS sumber: MySQL
- DBMS tujuan: DynamoDB Local
- Tabel tujuan: `laporan_keluhan_key`
- Partition Key: `key` (String)
- Value: JSON yang disimpan sebagai String
- Format key: `laporan:<id_laporan>`

### Tahapan
1. Extraction: mengambil data dari MySQL.
2. Transformation: mengubah data menjadi pasangan Key-Value.
3. Loading: memasukkan data ke DynamoDB Local.
4. CRUD: menguji Create, Read, Update, dan Delete.
5. Workload query: membaca laporan berdasarkan key.

### Menjalankan proyek
Pasang dependensi dengan:
```bash
pip install -r requirements.txt
```

Pastikan MySQL/Laragon dan DynamoDB Local berjalan sebelum menjalankan script terkait.

> Catatan: File Python di dalam folder saat ini merupakan kerangka/placeholder. Pindahkan atau lengkapi dengan script yang sudah diuji. Jangan unggah kredensial, data pribadi, atau dump database yang berisi informasi sensitif ke repositori publik.
