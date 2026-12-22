-- =====================================================================
-- DM099 Praktikum 10 - P10_cek_awal.sql
-- Langkah A: memeriksa data praktikum 9 sebelum menulis subquery dan view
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
--   Teks panjang dipotong phpMyAdmin (diakhiri ...). Untuk membaca
--   seluruhnya, klik Extra options, pilih Full texts, lalu klik Go.
--
-- JIKA ADA YANG BUKAN OK
--   Ikuti kolom "tindakan". Jika muncul error "Table ... doesn't exist",
--   jalankan P10_pulihkan_p9.sql, lalu jalankan berkas ini lagi.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- 1. Lingkungan praktik (Bukti 1)
--    Table_type: BASE TABLE = tabel biasa, VIEW = view.
-- ---------------------------------------------------------------------
SELECT DATABASE()  AS database_aktif,
       VERSION()   AS versi_server;

SHOW FULL TABLES;

-- ---------------------------------------------------------------------
-- 2. STATUS
-- ---------------------------------------------------------------------
SELECT 'Enam tabel praktikum 2-9 tersedia (InnoDB)' AS cek,
  IF((SELECT COUNT(*) FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = DATABASE() AND ENGINE = 'InnoDB'
        AND TABLE_NAME IN ('categories', 'products', 'customers',
                           'products_v2', 'sales', 'sale_items')) = 6,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan P10_pulihkan_p9.sql' AS tindakan
UNION ALL
SELECT 'Penjualan 601-605 ada, 8 detail, total nilai 116000',
  IF((SELECT COUNT(*) FROM sales WHERE sale_id BETWEEN 601 AND 605) = 5
     AND (SELECT COUNT(*) FROM sales) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00,
     'OK', 'BELUM'),
  'Jika BELUM: jalankan P10_pulihkan_p9.sql; jika tetap BELUM, panggil dosen'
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
  'BELUM = jalankan P10_pulihkan_p9.sql. CEK = panggil dosen'
UNION ALL
SELECT 'Data praktikum 9: pelanggan 4 Dewi dan produk 5 P05 tersedia tanpa nota',
  CASE
    WHEN EXISTS(SELECT 1 FROM customers WHERE customer_id = 4 AND full_name = 'Dewi Sintetis')
     AND EXISTS(SELECT 1 FROM products
                WHERE product_id = 5 AND sku = 'P05' AND unit_price = 6000.00 AND stock_qty = 25)
     AND NOT EXISTS(SELECT 1 FROM sales WHERE customer_id = 4)
     AND NOT EXISTS(SELECT 1 FROM sale_items WHERE product_id = 5)
      THEN 'OK'
    WHEN NOT EXISTS(SELECT 1 FROM customers WHERE customer_id = 4)
      OR NOT EXISTS(SELECT 1 FROM products WHERE product_id = 5)
      THEN 'BELUM'
    ELSE 'CEK'
  END,
  'BELUM = jalankan P10_pulihkan_p9.sql. CEK = Dewi atau P05 sudah punya nota: panggil dosen'
UNION ALL
SELECT 'View v_rincian_nota belum ada',
  IF(NOT EXISTS(SELECT 1 FROM information_schema.TABLES
                WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'v_rincian_nota'),
     'OK', 'INFO'),
  'INFO = langkah D1 sudah dijalankan: lewati CREATE VIEW di D1'
UNION ALL
SELECT 'View v_total_nota belum ada',
  IF(NOT EXISTS(SELECT 1 FROM information_schema.TABLES
                WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'v_total_nota'),
     'OK', 'INFO'),
  'INFO = langkah D2 sudah dijalankan: lewati CREATE VIEW di D2';

-- ---------------------------------------------------------------------
-- 3. Data yang akan dipakai (Bukti 1)
-- ---------------------------------------------------------------------
SELECT product_id, sku, product_name, unit_price
FROM products ORDER BY product_id;

SELECT sale_id, product_id, quantity, unit_price
FROM sale_items ORDER BY sale_id, product_id;
