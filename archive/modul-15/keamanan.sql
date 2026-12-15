-- ==========================================
-- KONTROL AKSES BERBASIS PERAN (RBAC) - sistem_sehatku
-- ==========================================
CREATE ROLE IF NOT EXISTS 
    'sehatku_dba', 
    'sehatku_web_service', 
    'sehatku_verifikator', 
    'sehatku_petugas', 
    'sehatku_auditor';

-- Hak akses penuh untuk DBA
GRANT ALL PRIVILEGES ON sistem_sehatku.* TO 'sehatku_dba' WITH GRANT OPTION;

-- Hak akses operasional standar untuk layanan aplikasi web
GRANT SELECT, INSERT, UPDATE, DELETE ON sistem_sehatku.* TO 'sehatku_web_service';

-- Hak akses verifikator/admin: baca laporan & pengguna, perbarui status laporan, serta catat verifikasi & riwayat status
GRANT SELECT ON sistem_sehatku.pengguna TO 'sehatku_verifikator';
GRANT SELECT ON sistem_sehatku.laporan_keluhan TO 'sehatku_verifikator';
GRANT UPDATE (status) ON sistem_sehatku.laporan_keluhan TO 'sehatku_verifikator';
GRANT SELECT, INSERT ON sistem_sehatku.verifikasi_laporan TO 'sehatku_verifikator';
GRANT SELECT, INSERT ON sistem_sehatku.riwayat_status_laporan TO 'sehatku_verifikator';

-- Hak akses petugas: baca laporan & pengguna, catat tindak lanjut, konten edukasi, evaluasi, serta riwayat status
GRANT SELECT ON sistem_sehatku.pengguna TO 'sehatku_petugas';
GRANT SELECT ON sistem_sehatku.laporan_keluhan TO 'sehatku_petugas';
GRANT SELECT, INSERT, UPDATE ON sistem_sehatku.tindak_lanjut TO 'sehatku_petugas';
GRANT SELECT, INSERT, UPDATE ON sistem_sehatku.konten_edukasi TO 'sehatku_petugas';
GRANT SELECT, INSERT, UPDATE ON sistem_sehatku.evaluasi_kesehatan TO 'sehatku_petugas';
GRANT SELECT, INSERT ON sistem_sehatku.riwayat_status_laporan TO 'sehatku_petugas';

-- Hak akses baca saja untuk auditor
GRANT SELECT ON sistem_sehatku.* TO 'sehatku_auditor';

FLUSH PRIVILEGES;