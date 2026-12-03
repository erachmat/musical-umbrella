-- =====================================================================
-- DM099 Praktikum 7 - P07_cek_awal.sql
-- Langkah A: memeriksa data praktikum 6 sebelum menambah penjualan latihan
--
-- KAPAN DIPAKAI
--   Saat masuk lab, sambil menunggu absensi (07.00-07.15).
--   Berkas ini hanya membaca data (SELECT dan SHOW). Aman dijalankan ulang.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Lihat tabel hasil "STATUS". Semua baris harus OK atau INFO.
--   4. Simpan tangkapan layar bagian 1 dan STATUS untuk Bukti 1.
--
-- JIKA ADA YANG BUKAN OK
--   Ikuti kolom "tindakan". Jika muncul error "Table ... doesn't exist",
--   jalankan P07_pulihkan_p6.sql, lalu jalankan berkas ini lagi.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- 1. Lingkungan praktik (Bukti 1)
-- ---------------------------------------------------------------------
SELECT DATABASE()            AS database_aktif,
       VERSION()             AS versi_server,
       @@sql_mode            AS mode_sql,
       @@foreign_key_checks  AS fk_aktif;

SHOW TABLES;

-- ---------------------------------------------------------------------
-- 2. STATUS: struktur praktikum 2-6
--    Bagian ini hanya membaca information_schema, sehingga tetap
--    berjalan walaupun tabel belum ada.
-- ---------------------------------------------------------------------
SELECT 'Enam tabel induk dan transaksi tersedia' AS cek,
  IF((SELECT COUNT(*) FROM information_schema.TABLES
      WHERE TABLE_SCHEMA = DATABASE()
        AND TABLE_NAME IN ('categories', 'products', 'customers',
                           'products_v2', 'sales', 'sale_items')) = 6,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan P07_pulihkan_p6.sql' AS tindakan
UNION ALL
SELECT 'Pemeriksaan foreign key aktif (fk_aktif = 1)',
  IF(@@foreign_key_checks = 1, 'OK', 'CEK'),
  'Jika CEK: panggil dosen'
UNION ALL
SELECT 'Penjualan 601 dan 602 (praktikum 6) dengan total 18000 dan 5000',
  IF((SELECT COUNT(*) FROM sales s
      JOIN sale_items i ON i.sale_id = s.sale_id
      WHERE s.sale_id IN (601, 602)) = 3
     AND (SELECT SUM(quantity * unit_price) FROM sale_items
          WHERE sale_id = 601) = 18000.00
     AND (SELECT SUM(quantity * unit_price) FROM sale_items
          WHERE sale_id = 602) = 5000.00,
     'OK', 'BELUM'),
  'Jika BELUM: jalankan P07_pulihkan_p6.sql, lalu cek lagi'
UNION ALL
SELECT 'Jumlah data induk: 3 kategori, 4 produk, 3 pelanggan, 2 products_v2',
  IF((SELECT COUNT(*) FROM categories) = 3
     AND (SELECT COUNT(*) FROM products) = 4
     AND (SELECT COUNT(*) FROM customers) = 3
     AND (SELECT COUNT(*) FROM products_v2) = 2,
     'OK', 'CEK'),
  'Jika CEK: jalankan P07_pulihkan_p6.sql; jika tetap CEK, panggil dosen'
UNION ALL
SELECT 'Penjualan latihan praktikum 7 (603-605)',
  IF(EXISTS(SELECT 1 FROM sales WHERE sale_id IN (603, 604, 605)),
     'INFO', 'OK'),
  'OK = belum ada (normal). INFO = sudah ada: lewati INSERT di langkah B dan jalankan P07_cek_mandiri.sql'
UNION ALL
SELECT 'Baris uji dari praktikum 6 tidak ada',
  IF(NOT EXISTS(SELECT 1 FROM sale_items
                WHERE sale_id = 699 OR product_id = 999
                   OR (sale_id = 601 AND product_id = 3)
                   OR (sale_id = 602 AND product_id = 2)),
     'OK', 'MASALAH'),
  'Jika MASALAH: jangan dihapus sendiri, panggil dosen';

-- ---------------------------------------------------------------------
-- 3. Data yang akan dibaca dengan query (lembar kerja)
-- ---------------------------------------------------------------------
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;

SELECT sale_id, product_id, quantity, unit_price
FROM sale_items ORDER BY sale_id, product_id;
