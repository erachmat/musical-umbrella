-- =====================================================================
-- DM099 Praktikum 7 - P07_cek_mandiri.sql
-- Pemeriksaan akhir mandiri setelah langkah B, C, D, dan E
--
-- KAPAN DIPAKAI
--   - Di langkah E, sebelum menyimpan berkas SQL.
--   - Boleh dijalankan setelah langkah B; baris yang bergantung pada
--     langkah berikutnya akan BELUM sampai langkah itu selesai.
--   Berkas ini hanya membaca data. Aman dijalankan ulang.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Semua baris harus OK. Ikuti kolom "tindakan" untuk baris lain.
--   4. Panggil dosen hanya jika tindakan memintanya.
--   5. Tangkapan layar hasil ini melengkapi Bukti 4 (tujuh baris).
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

SELECT '1. Tiga penjualan latihan 603-605 (DRAFT, pelanggan 3, 1, 2)' AS cek,
  IF((SELECT COUNT(*) FROM sales
      WHERE (sale_id = 603 AND invoice_no = 'INV-L07-003' AND customer_id = 3 AND status = 'DRAFT')
         OR (sale_id = 604 AND invoice_no = 'INV-L07-004' AND customer_id = 1 AND status = 'DRAFT')
         OR (sale_id = 605 AND invoice_no = 'INV-L07-005' AND customer_id = 2 AND status = 'DRAFT')) = 3,
     'OK', 'BELUM') AS status,
  'Jika BELUM: jalankan INSERT sales di langkah B; jika datanya berbeda, panggil dosen' AS tindakan
UNION ALL
SELECT '2. Delapan detail sale_items (5 detail baru pada 603-605 ditambah 3 detail lama)',
  IF((SELECT COUNT(*) FROM sale_items) = 8, 'OK', 'BELUM'),
  'Jika BELUM: jalankan INSERT sale_items di langkah B; jika lebih dari 8, panggil dosen'
UNION ALL
SELECT '3. Total nilai seluruh detail = 116000.00',
  IF((SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00, 'OK', 'CEK'),
  'Jika CEK: periksa data pada langkah B dengan SELECT di langkah C'
UNION ALL
SELECT '4. Total nota 601 = 18000.00 dan 602 = 5000.00 (data praktikum 6 tidak berubah)',
  IF((SELECT SUM(quantity * unit_price) FROM sale_items WHERE sale_id = 601) = 18000.00
     AND (SELECT SUM(quantity * unit_price) FROM sale_items WHERE sale_id = 602) = 5000.00,
     'OK', 'CEK'),
  'Jika CEK: panggil dosen; jangan mengubah data lama'
UNION ALL
SELECT '5. Data induk tetap: 3 kategori, 4 produk, 3 pelanggan, 2 products_v2',
  IF((SELECT COUNT(*) FROM categories) = 3
     AND (SELECT COUNT(*) FROM products) = 4
     AND (SELECT COUNT(*) FROM customers) = 3
     AND (SELECT COUNT(*) FROM products_v2) = 2,
     'OK', 'CEK'),
  'Jika CEK: panggil dosen'
UNION ALL
SELECT '6. Baris uji (sale 699, produk 999, pasangan 601-3 dan 602-2) tidak tersimpan',
  IF(NOT EXISTS(SELECT 1 FROM sale_items
                WHERE sale_id = 699 OR product_id = 999
                   OR (sale_id = 601 AND product_id = 3)
                   OR (sale_id = 602 AND product_id = 2)),
     'OK', 'MASALAH'),
  'Jika MASALAH: jangan dihapus sendiri, panggil dosen'
UNION ALL
SELECT '7. Hasil GROUP BY sale_id: 605 = 35000, 603 = 34000, 604 = 24000 (HAVING > 20000)',
  IF((SELECT GROUP_CONCAT(CONCAT(sale_id, ':', total) ORDER BY sale_id SEPARATOR ' ')
      FROM (SELECT sale_id, SUM(quantity * unit_price) AS total
            FROM sale_items GROUP BY sale_id HAVING total > 20000) AS t)
     = '603:34000.00 604:24000.00 605:35000.00',
     'OK', 'BELUM'),
  'Jika BELUM: periksa HAVING dan GROUP BY pada langkah D'
;

-- Data akhir sebagai bukti pendukung
SELECT sale_id, product_id, quantity, unit_price,
       quantity * unit_price AS subtotal
FROM sale_items ORDER BY sale_id, product_id;
