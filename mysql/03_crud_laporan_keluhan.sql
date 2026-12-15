-- ============================================================================
-- SCRIPT CRUD MYSQL — TABEL `laporan_keluhan`
-- Proyek    : Sistem Informasi SehatKu (SDG 3 Kelompok 4 - TRPL 1B)
-- Database  : sistem_sehatku
-- Tabel     : laporan_keluhan
-- Catatan   : Menggunakan id_laporan = 999 khusus data uji agar aman dan
--             tidak mengganggu data asli maupun relasi Foreign Key.
-- ============================================================================

USE `sistem_sehatku`;

-- ============================================================================
-- 1. CREATE (INSERT) — Menambah data laporan keluhan baru (id_laporan = 999)
-- ============================================================================
INSERT INTO `laporan_keluhan` (
    `id_laporan`,
    `id_pengguna`,
    `jenis_keluhan`,
    `deskripsi`,
    `detail_fasilitas`,
    `lokasi`,
    `waktu_kejadian`,
    `tanggal_laporan`,
    `status`
) VALUES (
    999,
    3,
    'Sanitasi Toilet',
    'Uji CRUD MySQL: Kran wastafel toilet lantai 3 gedung kuliah bocor dan lantai licin',
    '{
        "kategori_fasilitas": "Sanitasi & Toilet",
        "pasokan_air": "Mengalir Normal",
        "fasilitas_rusak": ["Kran wastafel bocor"],
        "tingkat_urgensi": "Sedang",
        "tindakan_dibutuhkan": "Penggantian karet seal kran wastafel"
    }',
    'Gedung Kuliah Terpadu Lantai 3',
    '2026-12-15 09:15:00',
    NOW(),
    'menunggu'
);

-- Verifikasi hasil INSERT
SELECT * FROM `laporan_keluhan` WHERE `id_laporan` = 999;


-- ============================================================================
-- 2. READ (SELECT) — Membaca data dari tabel `laporan_keluhan`
-- ============================================================================

-- 2A. Membaca 1 data berdasarkan Primary Key (id_laporan)
SELECT *
FROM `laporan_keluhan`
WHERE `id_laporan` = 4;

-- 2B. Membaca data dengan filter kategori & status (memanfaatkan composite index)
SELECT
    `id_laporan`,
    `id_pengguna`,
    `jenis_keluhan`,
    `lokasi`,
    `status`,
    `tanggal_laporan`
FROM `laporan_keluhan`
WHERE `jenis_keluhan` = 'Sanitasi Toilet'
ORDER BY `tanggal_laporan` DESC
LIMIT 10;

-- 2C. Membaca data dengan JOIN ke tabel `pengguna` + ekstrak atribut JSON
SELECT
    l.`id_laporan`,
    p.`nama` AS `nama_pelapor`,
    p.`nim_nip`,
    l.`jenis_keluhan`,
    l.`lokasi`,
    JSON_UNQUOTE(JSON_EXTRACT(l.`detail_fasilitas`, '$.tingkat_urgensi')) AS `tingkat_urgensi`,
    l.`status`,
    l.`tanggal_laporan`
FROM `laporan_keluhan` l
INNER JOIN `pengguna` p ON l.`id_pengguna` = p.`id_pengguna`
WHERE l.`id_laporan` = 999;


-- ============================================================================
-- 3. UPDATE — Mengubah status, deskripsi, dan detail JSON pada id_laporan = 999
-- ============================================================================
UPDATE `laporan_keluhan`
SET
    `status` = 'diproses',
    `deskripsi` = 'Uji CRUD MySQL (Updated): Kran wastafel bocor sedang ditangani petugas sanitasi',
    `detail_fasilitas` = JSON_SET(
        `detail_fasilitas`,
        '$.tingkat_urgensi', 'Tinggi',
        '$.catatan_update', 'Diverifikasi admin, petugas sedang menuju lokasi'
    )
WHERE `id_laporan` = 999;

-- Verifikasi hasil UPDATE
SELECT
    `id_laporan`,
    `jenis_keluhan`,
    `deskripsi`,
    `detail_fasilitas`,
    `lokasi`,
    `status`
FROM `laporan_keluhan`
WHERE `id_laporan` = 999;


-- ============================================================================
-- 4. DELETE — Menghapus data uji (id_laporan = 999)
-- ============================================================================
DELETE FROM `laporan_keluhan`
WHERE `id_laporan` = 999;

-- Verifikasi hasil DELETE (harus mengembalikan 0 baris / Empty set)
SELECT * FROM `laporan_keluhan` WHERE `id_laporan` = 999;
