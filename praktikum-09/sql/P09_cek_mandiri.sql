-- =====================================================================
-- DM099 Praktikum 9 - P09_cek_mandiri.sql
-- Pemeriksaan akhir mandiri setelah langkah B sampai E
--
-- KAPAN DIPAKAI
--   Setelah langkah E, sebelum menyimpan berkas SQL.
--   Boleh dijalankan setelah langkah B untuk memastikan data siap.
--   Berkas ini hanya membaca data. Aman dijalankan ulang.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Semua baris harus OK. Ikuti kolom "tindakan" untuk baris lain.
--   4. Panggil dosen hanya jika tindakan memintanya.
--   5. Butir 5 dan 6 menampilkan jumlah baris yang benar untuk C2 dan
--      D1. Bandingkan dengan jumlah baris hasil milikmu.
--   Teks panjang dipotong phpMyAdmin (diakhiri ...). Untuk membaca
--   seluruhnya, klik Extra options, pilih Full texts, lalu klik Go.
--   6. Tangkapan layar hasil ini melengkapi Bukti 4 (enam baris).
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

SELECT '1. Pelanggan 4 Dewi Sintetis (dewi@example.com) tersimpan' AS cek,
  IF(EXISTS(SELECT 1 FROM customers
            WHERE customer_id = 4 AND full_name = 'Dewi Sintetis'
              AND email = 'dewi@example.com'),
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan INSERT pelanggan di langkah B' AS tindakan
UNION ALL
SELECT '2. Produk 5 P05 Buku Tulis (kategori 3, harga 6000, stok 25) tersimpan',
  IF(EXISTS(SELECT 1 FROM products
            WHERE product_id = 5 AND sku = 'P05' AND product_name = 'Buku Tulis'
              AND category_id = 3 AND unit_price = 6000.00 AND stock_qty = 25),
     'OK', 'BELUM'),
  'Jika BELUM: jalankan INSERT produk di langkah B; jika datanya berbeda, panggil dosen'
UNION ALL
SELECT '3. Data praktikum 8 tetap: 603 FINAL, 4 nota DRAFT, stok 18, 15, 24, 10',
  IF((SELECT status FROM sales WHERE sale_id = 603) = 'FINAL'
     AND (SELECT COUNT(*) FROM sales
          WHERE sale_id IN (601, 602, 604, 605) AND status = 'DRAFT') = 4
     AND (SELECT COUNT(*) FROM products
          WHERE (product_id = 1 AND stock_qty = 18) OR (product_id = 2 AND stock_qty = 15)
             OR (product_id = 3 AND stock_qty = 24) OR (product_id = 4 AND stock_qty = 10)) = 4,
     'OK', 'CEK'),
  'Jika CEK: praktikum ini hanya membaca data; panggil dosen'
UNION ALL
SELECT '4. Jumlah data: 3 kategori, 5 produk, 4 pelanggan, 5 nota, 8 detail, total 116000',
  IF((SELECT COUNT(*) FROM categories) = 3
     AND (SELECT COUNT(*) FROM products) = 5
     AND (SELECT COUNT(*) FROM customers) = 4
     AND (SELECT COUNT(*) FROM sales) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00
     AND (SELECT COUNT(*) FROM products_v2) = 2,
     'OK', 'CEK'),
  'Jika CEK: Dewi dan P05 tidak boleh diberi nota. Jangan menghapus sendiri, panggil dosen'
UNION ALL
SELECT CONCAT('5. C2 harus ',
  (SELECT COUNT(*)
   FROM sale_items AS si
   INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
   INNER JOIN customers AS c ON c.customer_id = s.customer_id
   INNER JOIN products  AS p ON p.product_id  = si.product_id),
  ' baris (JOIN empat tabel)'),
  IF((SELECT COUNT(*)
      FROM sale_items AS si
      INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
      INNER JOIN customers AS c ON c.customer_id = s.customer_id
      INNER JOIN products  AS p ON p.product_id  = si.product_id)
     = (SELECT COUNT(*) FROM sale_items),
     'OK', 'CEK'),
  'Jika hasil C2 kamu berbeda: periksa keempat ON. Jika status CEK, panggil dosen'
UNION ALL
SELECT CONCAT('6. D1 harus ',
  (SELECT COUNT(*) FROM customers AS c
   LEFT JOIN sales AS s ON s.customer_id = c.customer_id),
  ' baris; tanpa nota: ',
  COALESCE((SELECT GROUP_CONCAT(c.full_name ORDER BY c.customer_id SEPARATOR ', ')
            FROM customers AS c
            LEFT JOIN sales AS s ON s.customer_id = c.customer_id
            WHERE s.sale_id IS NULL), '-')),
  IF((SELECT COUNT(*) FROM customers AS c
      LEFT JOIN sales AS s ON s.customer_id = c.customer_id) = 6
     AND (SELECT COUNT(*) FROM customers AS c
          LEFT JOIN sales AS s ON s.customer_id = c.customer_id
          WHERE s.sale_id IS NULL) = 1,
     'OK', 'BELUM'),
  'Jika BELUM: selesaikan langkah B. Hasil D1 kamu harus 6 baris, D2 harus menemukan Dewi'
;

-- Data akhir sebagai bukti pendukung
SELECT customer_id, full_name, email FROM customers ORDER BY customer_id;
SELECT product_id, sku, product_name, category_id, stock_qty
FROM products ORDER BY product_id;
