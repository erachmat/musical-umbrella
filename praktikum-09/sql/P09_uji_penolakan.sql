-- =====================================================================
-- DM099 Praktikum 9 - P09_uji_penolakan.sql
-- Tiga JOIN yang ditulis keliru.
--   Uji 1 DITOLAK oleh database (error 1052).
--   Uji 2 dan uji 3 TIDAK ditolak, tetapi hasilnya salah. Database tidak
--   dapat mengetahui maksudmu; kamu yang harus memeriksa jumlah baris.
--
-- Jalankan setiap uji dalam satu kali klik Go yang terpisah. Catat pesan
-- error atau jumlah baris hasilnya, lalu jalankan perbaikannya.
-- Jalankan setelah langkah B (Dewi dan P05 sudah ada).
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- Uji 1 (langkah E1): kolom tanpa nama tabel.
-- unit_price ada di sale_items DAN di products.
-- Harapan: error 1052, Column 'unit_price' in ... is ambiguous.
-- (quantity tidak error karena hanya ada di sale_items.)
-- ---------------------------------------------------------------------
SELECT s.invoice_no, p.product_name, quantity, unit_price
FROM sale_items AS si
INNER JOIN sales    AS s ON s.sale_id    = si.sale_id
INNER JOIN products AS p ON p.product_id = si.product_id;

-- Perbaikan uji 1 (eksekusi terpisah): pakai harga saat transaksi.
-- SELECT s.invoice_no, p.product_name, si.quantity, si.unit_price
-- FROM sale_items AS si
-- INNER JOIN sales    AS s ON s.sale_id    = si.sale_id
-- INNER JOIN products AS p ON p.product_id = si.product_id
-- ORDER BY s.sale_id, p.product_id;

-- ---------------------------------------------------------------------
-- Uji 2 (langkah E2): JOIN tanpa ON.
-- Tidak ada error. Setiap nota dipasangkan dengan SEMUA pelanggan.
-- Harapan: 20 baris (5 nota x 4 pelanggan), padahal seharusnya 5.
-- ---------------------------------------------------------------------
SELECT s.sale_id, s.invoice_no, c.full_name
FROM sales AS s
INNER JOIN customers AS c
ORDER BY s.sale_id, c.customer_id;

-- Perbaikan uji 2 (eksekusi terpisah): 5 baris.
-- SELECT s.sale_id, s.invoice_no, c.full_name
-- FROM sales AS s
-- INNER JOIN customers AS c ON c.customer_id = s.customer_id
-- ORDER BY s.sale_id;

-- ---------------------------------------------------------------------
-- Uji 3 (langkah E3): syarat tabel kanan ditulis di WHERE.
-- Permintaan: semua pelanggan beserta nota DRAFT-nya. Pelanggan tanpa
-- nota DRAFT tetap harus muncul.
-- Tidak ada error. Harapan: hanya 4 baris; Nisa dan Dewi hilang.
-- ---------------------------------------------------------------------
SELECT c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
WHERE s.status = 'DRAFT'
ORDER BY c.customer_id, s.sale_id;

-- Perbaikan uji 3 (eksekusi terpisah): syarat status dipindah ke ON.
-- Harapan: 6 baris; Nisa dan Dewi muncul dengan sale_id NULL.
-- SELECT c.full_name, s.sale_id, s.status
-- FROM customers AS c
-- LEFT JOIN sales AS s
--   ON s.customer_id = c.customer_id AND s.status = 'DRAFT'
-- ORDER BY c.customer_id, s.sale_id;
