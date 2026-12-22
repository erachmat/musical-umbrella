-- =====================================================================
-- DM099 Praktikum 10 - P10_uji_penolakan.sql
-- Tiga perintah yang sengaja salah. Ketiganya HARUS ditolak.
--
-- Jalankan setiap uji dalam satu kali klik Go yang terpisah. Catat nomor
-- error dan pesannya, lalu jalankan perbaikannya pada klik Go berikutnya.
-- Jalankan setelah langkah D (v_rincian_nota dan v_total_nota sudah ada).
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- Uji 1 (langkah E1): subquery dengan = menghasilkan lebih dari satu baris.
-- Permintaan: nota yang berisi Teh Botol (product_id 1).
-- Harapan: error 1242, Subquery returns more than 1 row.
-- ---------------------------------------------------------------------
SELECT sale_id, invoice_no
FROM sales
WHERE sale_id = (SELECT sale_id FROM sale_items WHERE product_id = 1);

-- Perbaikan uji 1 (eksekusi terpisah): ganti = dengan IN. Harapan 4 baris.
-- SELECT sale_id, invoice_no
-- FROM sales
-- WHERE sale_id IN (SELECT sale_id FROM sale_items WHERE product_id = 1)
-- ORDER BY sale_id;

-- ---------------------------------------------------------------------
-- Uji 2 (langkah E2): membuat view yang namanya sudah ada.
-- Kasir meminta kolom sale_at ditambahkan ke v_rincian_nota.
-- Harapan: error 1050, Table 'v_rincian_nota' already exists.
-- ---------------------------------------------------------------------
CREATE VIEW v_rincian_nota AS
SELECT s.sale_id, s.invoice_no, s.sale_at, s.status, c.full_name,
       p.sku, p.product_name, si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id;

-- Perbaikan uji 2 (eksekusi terpisah): CREATE OR REPLACE VIEW.
-- Harapan: v_rincian_nota menjadi 10 kolom, tetap 8 baris.
-- CREATE OR REPLACE VIEW v_rincian_nota AS
-- SELECT s.sale_id, s.invoice_no, s.sale_at, s.status, c.full_name,
--        p.sku, p.product_name, si.quantity, si.unit_price,
--        si.quantity * si.unit_price AS subtotal
-- FROM sale_items AS si
-- INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
-- INNER JOIN customers AS c ON c.customer_id = s.customer_id
-- INNER JOIN products  AS p ON p.product_id  = si.product_id;
-- SELECT * FROM v_rincian_nota ORDER BY sale_id, sku;

-- ---------------------------------------------------------------------
-- Uji 3 (langkah E3): mengubah data melalui view yang berisi SUM.
-- Harapan: error 1288, The target table v_total_nota of the UPDATE is
-- not updatable.
-- ---------------------------------------------------------------------
UPDATE v_total_nota SET total = 0 WHERE sale_id = 602;

-- Pemeriksaan (eksekusi terpisah): total 602 tetap 5000.00.
-- SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;
