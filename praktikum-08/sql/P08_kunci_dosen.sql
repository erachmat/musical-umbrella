-- =====================================================================
-- DM099 Praktikum 8 - P08_kunci_dosen.sql
-- KUNCI untuk dosen. Jangan dibagikan ke mahasiswa.
--
-- Menjalankan seluruh langkah NORMAL modul (B, C1, C2, D1, D3, E2)
-- berurutan dengan hasil yang diharapkan sebagai komentar. Ketiga uji
-- penolakan ada di P08_uji_penolakan.sql.
--
-- Prasyarat: P08_cek_awal.sql semua OK. Aman dijalankan ulang: setiap
-- UPDATE memiliki syarat pengaman, dan nota 606 dihapus lagi di D3.
-- =====================================================================

USE pbd_latihan_p01;

-- ---------------------------------------------------------------------
-- Langkah B: UPDATE dengan pola SELECT - UPDATE - SELECT
-- Harapan: 1 baris berubah; email Bima = bima@example.com
-- ---------------------------------------------------------------------
SELECT customer_id, full_name, email FROM customers WHERE customer_id = 2;
UPDATE customers SET email = 'bima@example.com'
WHERE customer_id = 2 AND email IS NULL;
SELECT customer_id, full_name, email FROM customers ORDER BY customer_id;

-- ---------------------------------------------------------------------
-- Langkah C1: finalisasi nota 603 (COMMIT)
-- Harapan: 603 FINAL; stok P01 20 -> 18, P03 30 -> 24.
-- Jika dijalankan dua kali, stok tidak berkurang lagi (syarat EXISTS).
-- ---------------------------------------------------------------------
SELECT sale_id, product_id, quantity FROM sale_items WHERE sale_id = 603;
START TRANSACTION;
UPDATE products SET stock_qty = stock_qty - 6
WHERE product_id = 3
  AND EXISTS (SELECT 1 FROM sales WHERE sale_id = 603 AND status = 'DRAFT');
UPDATE products SET stock_qty = stock_qty - 2
WHERE product_id = 1
  AND EXISTS (SELECT 1 FROM sales WHERE sale_id = 603 AND status = 'DRAFT');
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 603 AND status = 'DRAFT';
COMMIT;
SELECT sale_id, status FROM sales WHERE sale_id = 603;
SELECT product_id, stock_qty FROM products WHERE product_id IN (1, 3) ORDER BY product_id;

-- ---------------------------------------------------------------------
-- Langkah C2: latihan ROLLBACK pada nota 604
-- Harapan: di dalam transaksi 604 FINAL dan stok P02 12;
--          setelah ROLLBACK 604 DRAFT dan stok P02 15.
-- ---------------------------------------------------------------------
START TRANSACTION;
UPDATE products SET stock_qty = stock_qty - 3
WHERE product_id = 2
  AND EXISTS (SELECT 1 FROM sales WHERE sale_id = 604 AND status = 'DRAFT');
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 604 AND status = 'DRAFT';
SELECT sale_id, status FROM sales WHERE sale_id = 604;
SELECT product_id, stock_qty FROM products WHERE product_id = 2;
ROLLBACK;
SELECT sale_id, status FROM sales WHERE sale_id = 604;
SELECT product_id, stock_qty FROM products WHERE product_id = 2;

-- ---------------------------------------------------------------------
-- Langkah D1: nota draft 606 untuk latihan DELETE
-- ---------------------------------------------------------------------
INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
VALUES (606, 'INV-L08-006', 3, '2026-11-04 08:30:00', 'DRAFT');
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
VALUES (606, 3, 1, 4000.00);

-- (Uji 1 / D2 dijalankan di sini dari P08_uji_penolakan.sql: error 1451)

-- ---------------------------------------------------------------------
-- Langkah D3: hapus detail dulu, baru nota, dalam satu transaksi
-- Harapan: 1 baris detail dan 1 baris nota terhapus; 606 tidak ada lagi.
-- ---------------------------------------------------------------------
START TRANSACTION;
DELETE FROM sale_items WHERE sale_id = 606;
DELETE FROM sales WHERE sale_id = 606;
COMMIT;
SELECT COUNT(*) AS nota_606 FROM sales WHERE sale_id = 606;

-- ---------------------------------------------------------------------
-- Langkah E2: melihat ON UPDATE CASCADE, lalu membatalkannya
-- Harapan: di dalam transaksi P02 category_id 20; setelah ROLLBACK 2.
-- ---------------------------------------------------------------------
START TRANSACTION;
UPDATE categories SET category_id = 20 WHERE category_id = 2;
SELECT product_id, sku, category_id FROM products WHERE product_id = 2;
ROLLBACK;
SELECT product_id, sku, category_id FROM products WHERE product_id = 2;
SELECT category_id, category_name FROM categories ORDER BY category_id;

-- ---------------------------------------------------------------------
-- Latihan mandiri nomor 4: finalisasi nota 605, diakhiri ROLLBACK
-- Harapan: di dalam transaksi 605 FINAL, stok P04 0, P01 17;
--          setelah ROLLBACK 605 DRAFT, stok P04 10, P01 18.
-- ---------------------------------------------------------------------
SELECT sale_id, product_id, quantity FROM sale_items WHERE sale_id = 605;
START TRANSACTION;
UPDATE products SET stock_qty = stock_qty - 10
WHERE product_id = 4
  AND EXISTS (SELECT 1 FROM sales WHERE sale_id = 605 AND status = 'DRAFT');
UPDATE products SET stock_qty = stock_qty - 1
WHERE product_id = 1
  AND EXISTS (SELECT 1 FROM sales WHERE sale_id = 605 AND status = 'DRAFT');
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 605 AND status = 'DRAFT';
SELECT sale_id, status FROM sales WHERE sale_id = 605;
SELECT product_id, stock_qty FROM products WHERE product_id IN (1, 4) ORDER BY product_id;
ROLLBACK;
SELECT sale_id, status FROM sales WHERE sale_id = 605;
SELECT product_id, stock_qty FROM products WHERE product_id IN (1, 4) ORDER BY product_id;
