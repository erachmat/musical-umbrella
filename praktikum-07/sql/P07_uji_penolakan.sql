-- =====================================================================
-- DM099 Praktikum 7 - P07_uji_penolakan.sql
-- Uji E: GROUP BY dengan kolom yang tidak dikelompokkan
--
-- Berkas ini hanya berisi SELECT. Tidak ada data yang diubah.
-- Jalankan setiap blok secara terpisah dan catat pesannya.
--
-- Perintah SET SESSION hanya memengaruhi sesi phpMyAdmin kamu. Perintah
-- ini tidak mengubah konfigurasi server. Jika akun tidak diizinkan
-- menjalankannya, lewati uji 2 dan catat pesannya.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- Simpan mode SQL awal sesi agar bisa dikembalikan di akhir.
SET @mode_awal = @@SESSION.sql_mode;

-- ---------------------------------------------------------------------
-- Uji 1: mode SQL bawaan MariaDB (tanpa ONLY_FULL_GROUP_BY)
--   Kolom product_id tidak ada di GROUP BY dan tidak diberi fungsi
--   agregat. MariaDB tetap menjalankannya dan memilih satu nilai.
--   Nilai product_id yang muncul TIDAK dijamin dan tidak boleh dipakai.
-- ---------------------------------------------------------------------
SELECT sale_id, product_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id;

-- ---------------------------------------------------------------------
-- Uji 2: aktifkan ONLY_FULL_GROUP_BY untuk sesi ini
--   Perintah yang sama sekarang harus ditolak.
--   Catat nomor error dan nama kolom yang disebut.
-- ---------------------------------------------------------------------
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

SELECT sale_id, product_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id;

-- ---------------------------------------------------------------------
-- Perbaikan: hanya kolom di GROUP BY dan fungsi agregat yang dipilih
-- ---------------------------------------------------------------------
SELECT sale_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id
ORDER BY sale_id;

-- Kembalikan mode SQL sesi ke kondisi awal.
SET SESSION sql_mode = @mode_awal;
