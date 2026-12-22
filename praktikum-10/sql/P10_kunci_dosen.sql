-- =====================================================================
-- DM099 Praktikum 10 - P10_kunci_dosen.sql
-- KUNCI untuk dosen. Jangan dibagikan ke mahasiswa.
--
-- Menjalankan seluruh langkah NORMAL modul (B, C, D), perbaikan ketiga
-- uji, dan latihan mandiri nomor 4 berurutan, dengan hasil yang
-- diharapkan sebagai komentar. Ketiga uji ada di P10_uji_penolakan.sql.
--
-- Prasyarat: P10_cek_awal.sql semua OK. Aman dijalankan ulang: view
-- dibuat dengan CREATE OR REPLACE VIEW (mahasiswa memakai CREATE VIEW
-- di D1 dan D2), dan UPDATE di D3 selalu diakhiri ROLLBACK.
-- =====================================================================

USE pbd_latihan_p01;

-- ---------------------------------------------------------------------
-- B1: subquery skalar, harga di atas rata-rata
-- Harapan: rata_rata 5200.000000; 2 baris: P02 Roti Cokelat 8000,
--          P05 Buku Tulis 6000.
-- ---------------------------------------------------------------------
SELECT AVG(unit_price) AS rata_rata FROM products;

SELECT sku, product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;

-- ---------------------------------------------------------------------
-- B2: subquery skalar dengan MAX
-- Harapan: 1 baris: 605 Pensil Uji 10.
-- ---------------------------------------------------------------------
SELECT si.sale_id, p.product_name, si.quantity
FROM sale_items AS si
INNER JOIN products AS p ON p.product_id = si.product_id
WHERE si.quantity = (SELECT MAX(quantity) FROM sale_items);

-- ---------------------------------------------------------------------
-- C1: IN, dibandingkan dengan JOIN
-- Harapan: IN = 1 baris (1 Rani Sintetis).
--          JOIN = 2 baris (Rani dua kali: nota 601 dan 604).
-- ---------------------------------------------------------------------
SELECT c.customer_id, c.full_name
FROM customers AS c
WHERE c.customer_id IN (SELECT s.customer_id
                        FROM sales AS s
                        INNER JOIN sale_items AS si ON si.sale_id = s.sale_id
                        WHERE si.product_id = 2);

SELECT c.customer_id, c.full_name, s.sale_id
FROM customers AS c
INNER JOIN sales      AS s  ON s.customer_id = c.customer_id
INNER JOIN sale_items AS si ON si.sale_id    = s.sale_id
WHERE si.product_id = 2;

-- ---------------------------------------------------------------------
-- C2: NOT EXISTS dan NOT IN
-- Harapan: produk belum terjual = P05 Buku Tulis;
--          pelanggan tanpa nota = 4 Dewi Sintetis.
-- ---------------------------------------------------------------------
SELECT p.sku, p.product_name
FROM products AS p
WHERE NOT EXISTS (SELECT 1
                  FROM sale_items AS si
                  WHERE si.product_id = p.product_id);

SELECT customer_id, full_name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM sales);

-- ---------------------------------------------------------------------
-- C3: subquery di FROM (tabel turunan)
-- Harapan: rata_rata_nota 23200.00 (116000 / 5 nota).
-- ---------------------------------------------------------------------
SELECT ROUND(AVG(t.total), 2) AS rata_rata_nota
FROM (SELECT sale_id, SUM(quantity * unit_price) AS total
      FROM sale_items
      GROUP BY sale_id) AS t;

-- ---------------------------------------------------------------------
-- D1: view rincian nota (9 kolom)
-- Harapan: 8 baris, jumlah subtotal 116000; SHOW FULL TABLES
--          menampilkan v_rincian_nota bertipe VIEW.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_rincian_nota AS
SELECT s.sale_id, s.invoice_no, s.status, c.full_name,
       p.sku, p.product_name, si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id;

SELECT * FROM v_rincian_nota ORDER BY sale_id, sku;
SHOW FULL TABLES;

-- ---------------------------------------------------------------------
-- D2: view total per nota dan nota di atas rata-rata
-- Harapan v_total_nota (sale_id, full_name, status, jumlah_item, total):
--   601 Rani DRAFT 2 18000 | 602 Bima DRAFT 1 5000 | 603 Nisa FINAL 2 34000
--   604 Rani DRAFT 1 24000 | 605 Bima DRAFT 2 35000
-- Di atas rata-rata (23200): 605 35000, 603 34000, 604 24000.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_total_nota AS
SELECT sale_id, invoice_no, full_name, status,
       COUNT(*)      AS jumlah_item,
       SUM(subtotal) AS total
FROM v_rincian_nota
GROUP BY sale_id, invoice_no, full_name, status;

SELECT * FROM v_total_nota ORDER BY sale_id;

SELECT sale_id, invoice_no, full_name, total
FROM v_total_nota
WHERE total > (SELECT AVG(total) FROM v_total_nota)
ORDER BY total DESC;

-- ---------------------------------------------------------------------
-- D3: view selalu mengikuti data terbaru (transaksi + ROLLBACK)
-- Harapan: di dalam transaksi total 602 = 15000.00;
--          setelah ROLLBACK kembali 5000.00.
-- ---------------------------------------------------------------------
START TRANSACTION;
UPDATE sale_items SET quantity = 3
WHERE sale_id = 602 AND product_id = 1;
SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;
ROLLBACK;
SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;

-- ---------------------------------------------------------------------
-- Perbaikan uji 1 (E1): = diganti IN
-- Harapan: 4 baris: 601, 602, 603, 605.
-- ---------------------------------------------------------------------
SELECT sale_id, invoice_no
FROM sales
WHERE sale_id IN (SELECT sale_id FROM sale_items WHERE product_id = 1)
ORDER BY sale_id;

-- ---------------------------------------------------------------------
-- Perbaikan uji 2 (E2): view diganti dengan CREATE OR REPLACE VIEW,
-- ditambah kolom sale_at. Harapan: v_rincian_nota 10 kolom, 8 baris.
-- v_total_nota tetap berjalan (5 baris).
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_rincian_nota AS
SELECT s.sale_id, s.invoice_no, s.sale_at, s.status, c.full_name,
       p.sku, p.product_name, si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id;

SELECT * FROM v_rincian_nota ORDER BY sale_id, sku;
SELECT COUNT(*) AS jumlah_nota FROM v_total_nota;

-- ---------------------------------------------------------------------
-- Uji 3 (E3) hanya pemeriksaan: total 602 tetap 5000.00.
-- ---------------------------------------------------------------------
SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;

-- ---------------------------------------------------------------------
-- Latihan mandiri nomor 4: view total per kategori
-- Harapan v_total_kategori: Minuman 54000, Roti 32000, Alat Tulis 30000.
-- Di atas rata-rata (38666.67): Minuman 54000.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW v_total_kategori AS
SELECT k.category_id, k.category_name,
       SUM(si.quantity * si.unit_price) AS total
FROM sale_items AS si
INNER JOIN products   AS p ON p.product_id  = si.product_id
INNER JOIN categories AS k ON k.category_id = p.category_id
GROUP BY k.category_id, k.category_name;

SELECT category_name, total
FROM v_total_kategori
WHERE total > (SELECT AVG(total) FROM v_total_kategori);
