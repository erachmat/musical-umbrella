-- =====================================================================
-- DM099 Praktikum 9 - P09_kunci_dosen.sql
-- KUNCI untuk dosen. Jangan dibagikan ke mahasiswa.
--
-- Menjalankan seluruh langkah NORMAL modul (B, C1-C3, D1-D3), perbaikan
-- ketiga uji, dan latihan mandiri nomor 4 berurutan, dengan hasil yang
-- diharapkan sebagai komentar. Ketiga uji ada di P09_uji_penolakan.sql.
--
-- Prasyarat: P09_cek_awal.sql semua OK. Aman dijalankan ulang: INSERT
-- langkah B memakai WHERE NOT EXISTS, langkah lain hanya SELECT.
-- (Mahasiswa memakai INSERT ... VALUES biasa seperti di modul.)
-- =====================================================================

USE pbd_latihan_p01;

-- ---------------------------------------------------------------------
-- Langkah B: pelanggan dan produk yang belum punya pasangan
-- Harapan: pelanggan 4 Dewi dan produk 5 P05 Buku Tulis tersimpan.
-- ---------------------------------------------------------------------
INSERT INTO customers (customer_id, full_name, email, created_at)
SELECT 4, 'Dewi Sintetis', 'dewi@example.com', CURRENT_DATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE customer_id = 4);

INSERT INTO products
  (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 5, 'P05', 'Buku Tulis', 3, 6000.00, 25 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 5 OR sku = 'P05');

SELECT customer_id, full_name, email FROM customers ORDER BY customer_id;
SELECT product_id, sku, product_name, category_id, unit_price, stock_qty
FROM products ORDER BY product_id;

-- ---------------------------------------------------------------------
-- C1: INNER JOIN dua tabel (nota dan nama pelanggan)
-- Harapan 5 baris:
--   601 INV-L06-001 Rani Sintetis DRAFT
--   602 INV-L06-002 Bima Sintetis DRAFT
--   603 INV-L07-003 Nisa Sintetis FINAL
--   604 INV-L07-004 Rani Sintetis DRAFT
--   605 INV-L07-005 Bima Sintetis DRAFT
-- Dewi tidak muncul karena belum punya nota.
-- ---------------------------------------------------------------------
SELECT s.sale_id, s.invoice_no, c.full_name, s.status
FROM sales AS s
INNER JOIN customers AS c ON c.customer_id = s.customer_id
ORDER BY s.sale_id;

-- ---------------------------------------------------------------------
-- C2: INNER JOIN empat tabel (rincian nota)
-- Harapan 8 baris, jumlah subtotal 116000:
--   INV-L06-001 Rani Teh Botol     2  5000  10000
--   INV-L06-001 Rani Roti Cokelat  1  8000   8000
--   INV-L06-002 Bima Teh Botol     1  5000   5000
--   INV-L07-003 Nisa Teh Botol     2  5000  10000
--   INV-L07-003 Nisa Air Mineral   6  4000  24000
--   INV-L07-004 Rani Roti Cokelat  3  8000  24000
--   INV-L07-005 Bima Teh Botol     1  5000   5000
--   INV-L07-005 Bima Pensil Uji   10  3000  30000
-- Buku Tulis (P05) tidak muncul karena belum pernah terjual.
-- ---------------------------------------------------------------------
SELECT s.invoice_no, c.full_name, p.product_name,
       si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id
ORDER BY s.sale_id, p.product_id;

-- ---------------------------------------------------------------------
-- C3: JOIN dan GROUP BY (penjualan per kategori)
-- Harapan 3 baris:
--   Minuman     12  54000.00
--   Roti         4  32000.00
--   Alat Tulis  10  30000.00
-- Total 116000. Kategori dihitung dari semua nota, DRAFT maupun FINAL.
-- ---------------------------------------------------------------------
SELECT k.category_name,
       SUM(si.quantity)                 AS jumlah_terjual,
       SUM(si.quantity * si.unit_price) AS total_penjualan
FROM sale_items AS si
INNER JOIN products   AS p ON p.product_id  = si.product_id
INNER JOIN categories AS k ON k.category_id = p.category_id
GROUP BY k.category_id, k.category_name
ORDER BY total_penjualan DESC;

-- ---------------------------------------------------------------------
-- D1: LEFT JOIN (semua pelanggan dan notanya)
-- Harapan 6 baris:
--   1 Rani 601 DRAFT | 1 Rani 604 DRAFT | 2 Bima 602 DRAFT
--   2 Bima 605 DRAFT | 3 Nisa 603 FINAL | 4 Dewi NULL NULL
-- Jika LEFT diganti INNER: 5 baris, Dewi hilang.
-- ---------------------------------------------------------------------
SELECT c.customer_id, c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
ORDER BY c.customer_id, s.sale_id;

SELECT c.customer_id, c.full_name, s.sale_id, s.status
FROM customers AS c
INNER JOIN sales AS s ON s.customer_id = c.customer_id
ORDER BY c.customer_id, s.sale_id;

-- ---------------------------------------------------------------------
-- D2: mencari baris tanpa pasangan
-- Harapan: pelanggan 4 Dewi Sintetis; produk 5 P05 Buku Tulis.
-- ---------------------------------------------------------------------
SELECT c.customer_id, c.full_name
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
WHERE s.sale_id IS NULL;

SELECT p.product_id, p.sku, p.product_name
FROM products AS p
LEFT JOIN sale_items AS si ON si.product_id = p.product_id
WHERE si.product_id IS NULL;

-- ---------------------------------------------------------------------
-- D3: jumlah nota per pelanggan, termasuk nol
-- Harapan 4 baris (hitung_baris, jumlah_nota):
--   Rani 2 2 | Bima 2 2 | Nisa 1 1 | Dewi 1 0
-- COUNT(*) menghitung baris Dewi yang berisi NULL; COUNT(s.sale_id) tidak.
-- ---------------------------------------------------------------------
SELECT c.full_name,
       COUNT(*)         AS hitung_baris,
       COUNT(s.sale_id) AS jumlah_nota
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;

-- ---------------------------------------------------------------------
-- Perbaikan uji 1 (E1): kolom unit_price ditulis dengan alias si.
-- Harapan: 8 baris; unit_price = harga saat transaksi (sale_items).
-- ---------------------------------------------------------------------
SELECT s.invoice_no, p.product_name, si.quantity, si.unit_price
FROM sale_items AS si
INNER JOIN sales    AS s ON s.sale_id    = si.sale_id
INNER JOIN products AS p ON p.product_id = si.product_id
ORDER BY s.sale_id, p.product_id;

-- ---------------------------------------------------------------------
-- Uji 2 (E2) untuk perbandingan: tanpa ON = 20 baris (5 nota x 4
-- pelanggan). Dengan ON = 5 baris.
-- ---------------------------------------------------------------------
SELECT COUNT(*) AS tanpa_on FROM sales AS s INNER JOIN customers AS c;
SELECT COUNT(*) AS dengan_on
FROM sales AS s INNER JOIN customers AS c ON c.customer_id = s.customer_id;

-- ---------------------------------------------------------------------
-- Perbaikan uji 3 (E3): syarat tabel kanan dipindah ke ON.
-- Harapan 6 baris:
--   Rani 601 DRAFT | Rani 604 DRAFT | Bima 602 DRAFT | Bima 605 DRAFT
--   Nisa NULL NULL | Dewi NULL NULL
-- (Versi dengan WHERE s.status = 'DRAFT' hanya 4 baris: Nisa dan Dewi
--  hilang.)
-- ---------------------------------------------------------------------
SELECT c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s
  ON s.customer_id = c.customer_id AND s.status = 'DRAFT'
ORDER BY c.customer_id, s.sale_id;

-- ---------------------------------------------------------------------
-- Latihan mandiri nomor 4: jumlah terjual per produk, termasuk nol
-- Harapan 5 baris:
--   P01 Teh Botol 6 | P02 Roti Cokelat 4 | P03 Air Mineral 6
--   P04 Pensil Uji 10 | P05 Buku Tulis 0
-- Tanpa COALESCE, P05 bernilai NULL. COUNT(si.product_id) untuk P05 = 0.
-- ---------------------------------------------------------------------
SELECT p.sku, p.product_name,
       COALESCE(SUM(si.quantity), 0) AS jumlah_terjual
FROM products AS p
LEFT JOIN sale_items AS si ON si.product_id = p.product_id
GROUP BY p.product_id, p.sku, p.product_name
ORDER BY p.product_id;
