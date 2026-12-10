-- =====================================================================
-- DM099 Praktikum 8 - P08_uji_penolakan.sql
-- Tiga perintah yang sengaja melanggar aturan. Ketiganya HARUS ditolak.
--
-- Jalankan setiap uji dalam satu kali klik Go yang terpisah, lalu catat
-- nomor error dan nama constraint pada pesannya.
-- Setelah setiap uji, jalankan SELECT pemeriksaan di bawahnya pada
-- eksekusi terpisah untuk membuktikan bahwa data tidak berubah.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- Uji 1 (langkah D2): menghapus nota yang masih memiliki detail.
-- Jalankan SETELAH D1 (nota 606 sudah ada) dan SEBELUM D3.
-- Harapan: error 1451, constraint fk_sale_items_sale.
-- ---------------------------------------------------------------------
DELETE FROM sales WHERE sale_id = 606;

-- Pemeriksaan (eksekusi terpisah): nota 606 dan detailnya masih ada.
-- SELECT sale_id, status FROM sales WHERE sale_id = 606;
-- SELECT sale_id, product_id FROM sale_items WHERE sale_id = 606;

-- ---------------------------------------------------------------------
-- Uji 2 (langkah E1): salah ketik jumlah di dalam transaksi.
-- Seluruh blok dari START TRANSACTION sampai COMMIT dijalankan dalam
-- satu kali klik Go. Perintah kedua ditolak, eksekusi berhenti, dan
-- COMMIT tidak pernah dijalankan.
-- Harapan: error 1690 (nilai stok di luar rentang UNSIGNED).
-- ---------------------------------------------------------------------
START TRANSACTION;
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 604 AND status = 'DRAFT';
UPDATE products SET stock_qty = stock_qty - 30
WHERE product_id = 2;
COMMIT;

-- Pemeriksaan (eksekusi terpisah): 604 tetap DRAFT dan stok P02 tetap 15.
-- SELECT sale_id, status FROM sales WHERE sale_id = 604;
-- SELECT product_id, stock_qty FROM products WHERE product_id = 2;

-- ---------------------------------------------------------------------
-- Uji 3 (langkah E3): mengganti ID kategori 3.
-- products memakai ON UPDATE CASCADE, tetapi products_v2 memakai
-- RESTRICT. Satu tabel anak yang menolak sudah cukup untuk menggagalkan
-- seluruh perintah.
-- Harapan: error 1451, constraint fk_products_v2_category.
-- ---------------------------------------------------------------------
UPDATE categories SET category_id = 30 WHERE category_id = 3;

-- Pemeriksaan (eksekusi terpisah): kategori 3 dan P04 tidak berubah.
-- SELECT category_id, category_name FROM categories ORDER BY category_id;
-- SELECT product_id, category_id FROM products WHERE product_id = 4;
