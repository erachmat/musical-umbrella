-- =====================================================================
-- DM099 Praktikum 8 - P08_cek_mandiri.sql
-- Pemeriksaan akhir mandiri setelah langkah B sampai E
--
-- KAPAN DIPAKAI
--   Setelah langkah E, sebelum menyimpan berkas SQL.
--   Berkas ini hanya membaca data. Aman dijalankan ulang.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Semua baris harus OK. Ikuti kolom "tindakan" untuk baris lain.
--   4. Panggil dosen hanya jika tindakan memintanya.
--   5. Tangkapan layar hasil ini melengkapi Bukti 4 (enam baris).
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

SELECT '1. Email Bima terisi; email Rani dan Nisa tidak berubah' AS cek,
  IF((SELECT COUNT(*) FROM customers
      WHERE (customer_id = 1 AND email = 'rani@example.com')
         OR (customer_id = 2 AND email = 'bima@example.com')
         OR (customer_id = 3 AND email = 'nisa@example.com')) = 3,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan UPDATE di langkah B; jika email lain ikut berubah, panggil dosen' AS tindakan
UNION ALL
SELECT '2. Nota 603 FINAL; nota 601, 602, 604, 605 tetap DRAFT',
  IF((SELECT status FROM sales WHERE sale_id = 603) = 'FINAL'
     AND (SELECT COUNT(*) FROM sales
          WHERE sale_id IN (601, 602, 604, 605) AND status = 'DRAFT') = 4,
     'OK', 'BELUM'),
  'Jika 603 masih DRAFT: jalankan C1. Jika 604 FINAL: ROLLBACK C2 tidak berhasil, panggil dosen'
UNION ALL
SELECT '3. Stok P01-P04 = 18, 15, 24, 10 (hanya nota 603 yang mengurangi stok)',
  IF((SELECT COUNT(*) FROM products
      WHERE (product_id = 1 AND stock_qty = 18) OR (product_id = 2 AND stock_qty = 15)
         OR (product_id = 3 AND stock_qty = 24) OR (product_id = 4 AND stock_qty = 10)) = 4,
     'OK', 'CEK'),
  'Jika CEK: catat stok yang berbeda, jangan diperbaiki sendiri, panggil dosen'
UNION ALL
SELECT '4. Nota latihan 606 dan detailnya sudah terhapus',
  IF(NOT EXISTS(SELECT 1 FROM sales WHERE sale_id = 606)
     AND NOT EXISTS(SELECT 1 FROM sale_items WHERE sale_id = 606),
     'OK', 'BELUM'),
  'Jika BELUM: jalankan transaksi DELETE di langkah D3 (detail dulu, baru nota)'
UNION ALL
SELECT '5. Kategori tetap 1, 2, 3 dan products memakai kategori semula',
  IF((SELECT COUNT(*) FROM categories
      WHERE (category_id = 1 AND category_name = 'Minuman')
         OR (category_id = 2 AND category_name = 'Roti')
         OR (category_id = 3 AND category_name = 'Alat Tulis')) = 3
     AND (SELECT COUNT(*) FROM categories) = 3
     AND (SELECT COUNT(*) FROM products
          WHERE (product_id = 1 AND category_id = 1) OR (product_id = 2 AND category_id = 2)
             OR (product_id = 3 AND category_id = 1) OR (product_id = 4 AND category_id = 3)) = 4,
     'OK', 'CEK'),
  'Jika CEK: ROLLBACK pada E2 tidak dijalankan; panggil dosen'
UNION ALL
SELECT '6. Data lain tetap: 5 nota, 8 detail, total 116000, 3 pelanggan, 2 products_v2',
  IF((SELECT COUNT(*) FROM sales) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00
     AND (SELECT COUNT(*) FROM customers) = 3
     AND (SELECT COUNT(*) FROM products_v2) = 2,
     'OK', 'CEK'),
  'Jika CEK: panggil dosen';

-- Data akhir sebagai bukti pendukung
SELECT sale_id, invoice_no, status FROM sales ORDER BY sale_id;
SELECT product_id, sku, category_id, stock_qty FROM products ORDER BY product_id;
