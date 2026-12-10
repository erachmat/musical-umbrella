-- =====================================================================
-- DM099 Praktikum 8 - P08_cek_awal.sql
-- Langkah A: memeriksa data praktikum 7 sebelum mengubah dan menghapus data
--
-- KAPAN DIPAKAI
--   Saat masuk lab, sambil menunggu absensi (07.00-07.15).
--   Berkas ini hanya membaca data (SELECT dan SHOW). Aman dijalankan ulang.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Lihat tabel hasil "STATUS". Semua baris harus OK atau INFO.
--   4. Simpan tangkapan layar bagian 1, STATUS, dan bagian 3 untuk Bukti 1.
--
-- JIKA ADA YANG BUKAN OK
--   Ikuti kolom "tindakan". Jika muncul error "Table ... doesn't exist",
--   jalankan P08_pulihkan_p7.sql, lalu jalankan berkas ini lagi.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- 1. Lingkungan praktik (Bukti 1)
-- ---------------------------------------------------------------------
SELECT DATABASE()            AS database_aktif,
       VERSION()             AS versi_server,
       @@autocommit          AS autocommit,
       @@foreign_key_checks  AS fk_aktif;

SHOW TABLES;

-- ---------------------------------------------------------------------
-- 2. STATUS
-- ---------------------------------------------------------------------
SELECT 'Enam tabel induk dan transaksi tersedia (InnoDB)' AS cek,
  IF((SELECT COUNT(*) FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = DATABASE() AND ENGINE = 'InnoDB'
        AND TABLE_NAME IN ('categories', 'products', 'customers',
                           'products_v2', 'sales', 'sale_items')) = 6,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan P08_pulihkan_p7.sql' AS tindakan
UNION ALL
SELECT 'Pemeriksaan foreign key aktif (fk_aktif = 1)',
  IF(@@foreign_key_checks = 1, 'OK', 'CEK'),
  'Jika CEK: panggil dosen (uji DELETE tidak akan ditolak)'
UNION ALL
SELECT 'Aturan praktikum 4: products ON UPDATE CASCADE, ON DELETE RESTRICT',
  IF(EXISTS(SELECT 1 FROM information_schema.REFERENTIAL_CONSTRAINTS
            WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'products'
              AND REFERENCED_TABLE_NAME = 'categories'
              AND UPDATE_RULE = 'CASCADE' AND DELETE_RULE = 'RESTRICT'),
     'OK', 'CEK'),
  'Jika CEK: langkah E2 tidak akan memperlihatkan CASCADE; panggil dosen'
UNION ALL
SELECT 'Penjualan 601-605 ada, 8 detail, total nilai 116000',
  IF((SELECT COUNT(*) FROM sales WHERE sale_id BETWEEN 601 AND 605) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00,
     'OK', 'BELUM'),
  'Jika BELUM: jalankan P08_pulihkan_p7.sql; jika tetap BELUM, panggil dosen'
UNION ALL
SELECT 'Stok awal P01-P04 = 20, 15, 30, 10',
  CASE
    WHEN (SELECT COUNT(*) FROM products
          WHERE (product_id = 1 AND stock_qty = 20) OR (product_id = 2 AND stock_qty = 15)
             OR (product_id = 3 AND stock_qty = 30) OR (product_id = 4 AND stock_qty = 10)) = 4
      THEN 'OK'
    WHEN EXISTS(SELECT 1 FROM sales WHERE sale_id = 603 AND status = 'FINAL')
      THEN 'INFO'
    ELSE 'CEK'
  END,
  'INFO = langkah C1 sudah dijalankan (603 FINAL). CEK = stok berubah tanpa sebab: panggil dosen'
UNION ALL
SELECT 'Status semua penjualan DRAFT',
  IF(NOT EXISTS(SELECT 1 FROM sales WHERE status <> 'DRAFT'), 'OK', 'INFO'),
  'INFO = sudah ada nota FINAL: lewati langkah yang sudah selesai, lalu jalankan P08_cek_mandiri.sql'
UNION ALL
SELECT 'Email Bima (pelanggan 2) masih kosong',
  IF(EXISTS(SELECT 1 FROM customers WHERE customer_id = 2 AND email IS NULL), 'OK', 'INFO'),
  'INFO = langkah B sudah dijalankan: lewati UPDATE di langkah B'
UNION ALL
SELECT 'Nota latihan 606 belum ada',
  IF(NOT EXISTS(SELECT 1 FROM sales WHERE sale_id = 606), 'OK', 'INFO'),
  'INFO = 606 sudah ada: lewati INSERT di langkah D1, lanjutkan ke D3';

-- ---------------------------------------------------------------------
-- 3. Data yang akan diubah (Bukti 1)
-- ---------------------------------------------------------------------
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;

SELECT product_id, sku, category_id, stock_qty
FROM products ORDER BY product_id;
