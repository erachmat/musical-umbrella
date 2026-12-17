-- =====================================================================
-- DM099 Praktikum 9 - P09_cek_awal.sql
-- Langkah A: memeriksa data praktikum 8 sebelum menggabungkan tabel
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
--   jalankan P09_pulihkan_p8.sql, lalu jalankan berkas ini lagi.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- 1. Lingkungan praktik (Bukti 1)
-- ---------------------------------------------------------------------
SELECT DATABASE()  AS database_aktif,
       VERSION()   AS versi_server;

SHOW TABLES;

-- ---------------------------------------------------------------------
-- 2. STATUS
-- ---------------------------------------------------------------------
SELECT 'Enam tabel praktikum 2-8 tersedia (InnoDB)' AS cek,
  IF((SELECT COUNT(*) FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = DATABASE() AND ENGINE = 'InnoDB'
        AND TABLE_NAME IN ('categories', 'products', 'customers',
                           'products_v2', 'sales', 'sale_items')) = 6,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan P09_pulihkan_p8.sql' AS tindakan
UNION ALL
SELECT 'Empat foreign key yang akan diikuti JOIN tersedia',
  IF((SELECT COUNT(*) FROM information_schema.KEY_COLUMN_USAGE
      WHERE TABLE_SCHEMA = DATABASE() AND REFERENCED_TABLE_NAME IS NOT NULL
        AND ((TABLE_NAME = 'sales'      AND COLUMN_NAME = 'customer_id'
              AND REFERENCED_TABLE_NAME = 'customers')
          OR (TABLE_NAME = 'sale_items' AND COLUMN_NAME = 'sale_id'
              AND REFERENCED_TABLE_NAME = 'sales')
          OR (TABLE_NAME = 'sale_items' AND COLUMN_NAME = 'product_id'
              AND REFERENCED_TABLE_NAME = 'products')
          OR (TABLE_NAME = 'products'   AND COLUMN_NAME = 'category_id'
              AND REFERENCED_TABLE_NAME = 'categories'))) = 4,
     'OK', 'CEK'),
  'Jika CEK: jalankan P09_pulihkan_p8.sql; jika tetap CEK, panggil dosen'
UNION ALL
SELECT 'Penjualan 601-605 ada, 8 detail, total nilai 116000',
  IF((SELECT COUNT(*) FROM sales WHERE sale_id BETWEEN 601 AND 605) = 5
     AND (SELECT COUNT(*) FROM sales) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00,
     'OK', 'BELUM'),
  'Jika BELUM: jalankan P09_pulihkan_p8.sql; jika tetap BELUM, panggil dosen'
UNION ALL
SELECT 'Kondisi akhir praktikum 8: 603 FINAL, email Bima terisi, stok 18, 15, 24, 10',
  CASE
    WHEN (SELECT status FROM sales WHERE sale_id = 603) = 'FINAL'
     AND (SELECT COUNT(*) FROM sales
          WHERE sale_id IN (601, 602, 604, 605) AND status = 'DRAFT') = 4
     AND EXISTS(SELECT 1 FROM customers
                WHERE customer_id = 2 AND email = 'bima@example.com')
     AND (SELECT COUNT(*) FROM products
          WHERE (product_id = 1 AND stock_qty = 18) OR (product_id = 2 AND stock_qty = 15)
             OR (product_id = 3 AND stock_qty = 24) OR (product_id = 4 AND stock_qty = 10)) = 4
      THEN 'OK'
    WHEN (SELECT status FROM sales WHERE sale_id = 603) = 'DRAFT'
      THEN 'BELUM'
    ELSE 'CEK'
  END,
  'BELUM = langkah praktikum 8 belum dijalankan: jalankan P09_pulihkan_p8.sql. CEK = panggil dosen'
UNION ALL
SELECT 'Pelanggan 4 (Dewi) belum ada',
  IF(NOT EXISTS(SELECT 1 FROM customers WHERE customer_id = 4), 'OK', 'INFO'),
  'INFO = langkah B sudah dijalankan: lewati INSERT pelanggan di langkah B'
UNION ALL
SELECT 'Produk 5 (P05) belum ada',
  IF(NOT EXISTS(SELECT 1 FROM products WHERE product_id = 5 OR sku = 'P05'), 'OK', 'INFO'),
  'INFO = langkah B sudah dijalankan: lewati INSERT produk di langkah B';

-- ---------------------------------------------------------------------
-- 3. Data yang akan digabung (Bukti 1)
--    Tabel sales hanya menyimpan customer_id, bukan nama pelanggan.
-- ---------------------------------------------------------------------
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;

SELECT customer_id, full_name
FROM customers ORDER BY customer_id;
