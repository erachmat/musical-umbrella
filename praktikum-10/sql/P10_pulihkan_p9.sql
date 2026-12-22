-- =====================================================================
-- DM099 Praktikum 10 - P10_pulihkan_p9.sql
-- Memulihkan kondisi akhir praktikum 9
-- (data praktikum 2-8 ditambah pelanggan 4 Dewi dan produk 5 P05)
--
-- KAPAN DIPAKAI
--   Hanya jika P10_cek_awal.sql menunjukkan tabel, data, atau langkah
--   praktikum 2-9 belum lengkap. Jika semua baris di cek awal sudah OK
--   atau INFO, JANGAN jalankan berkas ini.
--
-- AMAN DIJALANKAN ULANG
--   Berkas ini tidak memakai DROP, TRUNCATE, atau DELETE.
--   - Tabel hanya dibuat jika belum ada (CREATE TABLE IF NOT EXISTS).
--   - Baris hanya ditambah jika ID-nya belum ada (WHERE NOT EXISTS).
--   - Indeks unik sku, foreign key, dan CHECK hanya ditambah jika belum
--     ada dan datanya tidak melanggar aturan.
--   - UPDATE hanya dipakai di bagian 9 untuk mengulang langkah B dan C1
--     praktikum 8. Setiap UPDATE memiliki pengaman, sehingga tidak
--     berpengaruh jika langkah itu sudah pernah dijalankan.
--   - Stok hanya dikurangi jika nota 603 masih DRAFT dan stok P01 dan
--     P03 masih 20 dan 30. Jika stok sudah berubah dengan cara lain,
--     berkas ini tidak mengubahnya. Panggil dosen.
--   - View praktikum 10 TIDAK dibuat oleh berkas ini.
--   Jika tabel sudah ada tetapi strukturnya berbeda, berkas ini tidak
--   memperbaikinya. Panggil dosen.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. Jalankan lagi P10_cek_awal.sql.
--
-- Struktur dan data sama dengan modul praktikum 2 sampai 9.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- 1. Struktur tabel (dibuat seperti praktikum 2 dan 3)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS categories (
  category_id   INT UNSIGNED  NOT NULL,
  category_name VARCHAR(60)   NOT NULL,
  PRIMARY KEY (category_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE IF NOT EXISTS products (
  product_id   INT UNSIGNED  NOT NULL,
  sku          VARCHAR(20)   NOT NULL,
  product_name VARCHAR(100)  NOT NULL,
  category_id  INT UNSIGNED  NOT NULL,
  unit_price   DECIMAL(12,2) NOT NULL,
  stock_qty    INT UNSIGNED  NOT NULL,
  PRIMARY KEY (product_id),
  CONSTRAINT uq_products_sku UNIQUE (sku)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE IF NOT EXISTS customers (
  customer_id INT UNSIGNED  NOT NULL,
  full_name   VARCHAR(100)  NOT NULL,
  email       VARCHAR(160)  NULL,
  created_at  DATE          NOT NULL,
  PRIMARY KEY (customer_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- ---------------------------------------------------------------------
-- 2. Data awal (hanya baris yang ID-nya belum ada)
-- ---------------------------------------------------------------------
INSERT INTO categories (category_id, category_name)
SELECT 1, 'Minuman' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_id = 1);

INSERT INTO categories (category_id, category_name)
SELECT 2, 'Roti' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_id = 2);

INSERT INTO products (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 1, 'P01', 'Teh Botol',    1, 5000.00, 20 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 1 OR sku = 'P01');

INSERT INTO products (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 2, 'P02', 'Roti Cokelat', 2, 8000.00, 15 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 2 OR sku = 'P02');

INSERT INTO products (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 3, 'P03', 'Air Mineral',  1, 4000.00, 30 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 3 OR sku = 'P03');

-- Data pelanggan sama dengan langkah D praktikum 3
INSERT INTO customers (customer_id, full_name, email, created_at)
SELECT 1, 'Rani Sintetis', 'rani@example.com', CURRENT_DATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE customer_id = 1);

INSERT INTO customers (customer_id, full_name, email, created_at)
SELECT 2, 'Bima Sintetis', NULL, CURRENT_DATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE customer_id = 2);

INSERT INTO customers (customer_id, full_name, email, created_at)
SELECT 3, 'Nisa Sintetis', 'nisa@example.com', CURRENT_DATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE customer_id = 3);

-- ---------------------------------------------------------------------
-- 3. Indeks unik sku (langkah C praktikum 3)
--    Ditambahkan hanya jika sku belum memiliki indeks unik dan tidak ada
--    SKU ganda. Jika ada SKU ganda, tabel tidak diubah: panggil dosen.
-- ---------------------------------------------------------------------
SET @sku_sudah_unik = EXISTS(
  SELECT 1 FROM information_schema.STATISTICS s
  WHERE s.TABLE_SCHEMA = DATABASE() AND s.TABLE_NAME = 'products'
    AND s.NON_UNIQUE = 0 AND s.COLUMN_NAME = 'sku'
    AND NOT EXISTS (SELECT 1 FROM information_schema.STATISTICS s2
                    WHERE s2.TABLE_SCHEMA = s.TABLE_SCHEMA
                      AND s2.TABLE_NAME   = s.TABLE_NAME
                      AND s2.INDEX_NAME   = s.INDEX_NAME
                      AND s2.COLUMN_NAME <> 'sku'));
SET @ada_sku_ganda = EXISTS(
  SELECT sku FROM products GROUP BY sku HAVING COUNT(*) > 1);
SET @perintah = CASE
  WHEN @sku_sudah_unik THEN
    'SELECT ''sku sudah unik, tidak diubah'' AS indeks_sku'
  WHEN @ada_sku_ganda THEN
    'SELECT ''ADA SKU GANDA: tabel tidak diubah, panggil dosen'' AS indeks_sku'
  ELSE
    'ALTER TABLE products ADD CONSTRAINT uq_products_sku UNIQUE (sku)'
END;
PREPARE langkah FROM @perintah;
EXECUTE langkah;
DEALLOCATE PREPARE langkah;

-- ---------------------------------------------------------------------
-- 4. Data praktikum 4 (langkah D): kategori 3 dan produk P04
-- ---------------------------------------------------------------------
INSERT INTO categories (category_id, category_name)
SELECT 3, 'Alat Tulis' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM categories WHERE category_id = 3);

INSERT INTO products (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 4, 'P04', 'Pensil Uji', 3, 3000.00, 10 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 4 OR sku = 'P04');

-- ---------------------------------------------------------------------
-- 5. Aturan praktikum 4 (langkah C)
--    Foreign key dan CHECK ditambahkan hanya jika belum ada dan data
--    tidak melanggar. Jika data melanggar, tabel tidak diubah.
-- ---------------------------------------------------------------------
SET @fk_sudah_ada = EXISTS(
  SELECT 1 FROM information_schema.REFERENTIAL_CONSTRAINTS
  WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'products'
    AND REFERENCED_TABLE_NAME = 'categories');
SET @ada_tanpa_kategori = EXISTS(
  SELECT 1 FROM products
  WHERE category_id NOT IN (SELECT category_id FROM categories));
SET @perintah = CASE
  WHEN @fk_sudah_ada THEN
    'SELECT ''foreign key kategori sudah ada, tidak diubah'' AS foreign_key'
  WHEN @ada_tanpa_kategori THEN
    'SELECT ''ADA PRODUK TANPA KATEGORI: tabel tidak diubah, panggil dosen'' AS foreign_key'
  ELSE
    'ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON UPDATE CASCADE ON DELETE RESTRICT'
END;
PREPARE langkah FROM @perintah;
EXECUTE langkah;
DEALLOCATE PREPARE langkah;

SET @check_sudah_ada = EXISTS(
  SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'products'
    AND CONSTRAINT_TYPE = 'CHECK');
SET @ada_harga_negatif = EXISTS(SELECT 1 FROM products WHERE unit_price < 0);
SET @perintah = CASE
  WHEN @check_sudah_ada THEN
    'SELECT ''CHECK harga sudah ada, tidak diubah'' AS check_harga'
  WHEN @ada_harga_negatif THEN
    'SELECT ''ADA HARGA NEGATIF: tabel tidak diubah, panggil dosen'' AS check_harga'
  ELSE
    'ALTER TABLE products ADD CONSTRAINT ck_products_price CHECK (unit_price >= 0)'
END;
PREPARE langkah FROM @perintah;
EXECUTE langkah;
DEALLOCATE PREPARE langkah;

-- ---------------------------------------------------------------------
-- 6. Tabel products_v2 dan dua produk latihan (praktikum 5, langkah B-C)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS products_v2 (
  product_id   INT UNSIGNED  NOT NULL,
  sku          VARCHAR(20)   NOT NULL,
  product_name VARCHAR(100)  NOT NULL,
  category_id  INT UNSIGNED  NOT NULL,
  unit_price   DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (product_id),
  CONSTRAINT uq_products_v2_sku UNIQUE (sku),
  CONSTRAINT ck_products_v2_price CHECK (unit_price >= 0),
  CONSTRAINT fk_products_v2_category FOREIGN KEY (category_id)
    REFERENCES categories (category_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

INSERT INTO products_v2 (product_id, sku, product_name, category_id, unit_price)
SELECT 101, 'L01', 'Teh Latihan', 1, 5000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products_v2 WHERE product_id = 101 OR sku = 'L01');

INSERT INTO products_v2 (product_id, sku, product_name, category_id, unit_price)
SELECT 102, 'L02', 'Pensil Latihan', 3, 3000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products_v2 WHERE product_id = 102 OR sku = 'L02');

-- ---------------------------------------------------------------------
-- 7. Penjualan draft 601 dan 602 (praktikum 6, langkah C)
--    Tanggal memakai CURRENT_TIMESTAMP seperti modul praktikum 6.
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS sales (
  sale_id     INT UNSIGNED NOT NULL,
  invoice_no  VARCHAR(24)  NOT NULL,
  customer_id INT UNSIGNED NOT NULL,
  sale_at     DATETIME     NOT NULL,
  status      VARCHAR(12)  NOT NULL,
  PRIMARY KEY (sale_id),
  CONSTRAINT uq_sales_invoice UNIQUE (invoice_no),
  CONSTRAINT fk_sales_customer FOREIGN KEY (customer_id)
    REFERENCES customers (customer_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE IF NOT EXISTS sale_items (
  sale_id    INT UNSIGNED  NOT NULL,
  product_id INT UNSIGNED  NOT NULL,
  quantity   INT           NOT NULL,
  unit_price DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (sale_id, product_id),
  CONSTRAINT ck_sale_items_qty   CHECK (quantity > 0),
  CONSTRAINT ck_sale_items_price CHECK (unit_price >= 0),
  CONSTRAINT fk_sale_items_sale FOREIGN KEY (sale_id)
    REFERENCES sales (sale_id),
  CONSTRAINT fk_sale_items_product FOREIGN KEY (product_id)
    REFERENCES products (product_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
SELECT 601, 'INV-L06-001', 1, CURRENT_TIMESTAMP, 'DRAFT' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sales WHERE sale_id = 601 OR invoice_no = 'INV-L06-001');

INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
SELECT 602, 'INV-L06-002', 2, CURRENT_TIMESTAMP, 'DRAFT' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sales WHERE sale_id = 602 OR invoice_no = 'INV-L06-002');

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 601, 1, 2, 5000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 601 AND product_id = 1);

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 601, 2, 1, 8000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 601 AND product_id = 2);

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 602, 1, 1, 5000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 602 AND product_id = 1);

-- ---------------------------------------------------------------------
-- 8. Penjualan latihan 603-605 (praktikum 7, langkah B)
--    Tanggal ditulis tetap seperti modul praktikum 7.
-- ---------------------------------------------------------------------
INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
SELECT 603, 'INV-L07-003', 3, '2026-11-02 09:15:00', 'DRAFT' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sales WHERE sale_id = 603 OR invoice_no = 'INV-L07-003');
INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
SELECT 604, 'INV-L07-004', 1, '2026-11-02 10:40:00', 'DRAFT' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sales WHERE sale_id = 604 OR invoice_no = 'INV-L07-004');
INSERT INTO sales (sale_id, invoice_no, customer_id, sale_at, status)
SELECT 605, 'INV-L07-005', 2, '2026-11-03 13:05:00', 'DRAFT' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sales WHERE sale_id = 605 OR invoice_no = 'INV-L07-005');

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 603, 3, 6, 4000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 603 AND product_id = 3);
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 603, 1, 2, 5000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 603 AND product_id = 1);
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 604, 2, 3, 8000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 604 AND product_id = 2);
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 605, 4, 10, 3000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 605 AND product_id = 4);
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price)
SELECT 605, 1, 1, 5000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM sale_items WHERE sale_id = 605 AND product_id = 1);

-- ---------------------------------------------------------------------
-- 9. Perubahan praktikum 8 (langkah B dan C1)
--    Email Bima hanya diisi jika masih kosong.
--    Finalisasi nota 603 hanya dijalankan jika 603 masih DRAFT dan stok
--    P01 dan P03 masih 20 dan 30, dalam satu transaksi.
-- ---------------------------------------------------------------------
UPDATE customers SET email = 'bima@example.com'
WHERE customer_id = 2 AND email IS NULL;

SET @boleh_c1 = (SELECT COUNT(*) FROM sales
                 WHERE sale_id = 603 AND status = 'DRAFT') = 1
            AND (SELECT stock_qty FROM products WHERE product_id = 1) = 20
            AND (SELECT stock_qty FROM products WHERE product_id = 3) = 30;

START TRANSACTION;
UPDATE products SET stock_qty = stock_qty - 6
WHERE product_id = 3 AND @boleh_c1 = 1;
UPDATE products SET stock_qty = stock_qty - 2
WHERE product_id = 1 AND @boleh_c1 = 1;
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 603 AND status = 'DRAFT' AND @boleh_c1 = 1;
COMMIT;

-- ---------------------------------------------------------------------
-- 10. Data praktikum 9 (langkah B): pelanggan dan produk tanpa pasangan
-- ---------------------------------------------------------------------
INSERT INTO customers (customer_id, full_name, email, created_at)
SELECT 4, 'Dewi Sintetis', 'dewi@example.com', CURRENT_DATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE customer_id = 4);

INSERT INTO products
  (product_id, sku, product_name, category_id, unit_price, stock_qty)
SELECT 5, 'P05', 'Buku Tulis', 3, 6000.00, 25 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM products WHERE product_id = 5 OR sku = 'P05');

-- ---------------------------------------------------------------------
-- 11. Hasil pemulihan
--    Harapan: 3 kategori, 5 produk, 4 pelanggan, 2 products_v2,
--    5 penjualan, 8 detail, nota 603 FINAL, dan stok 18, 15, 24, 10, 25.
-- ---------------------------------------------------------------------
SELECT
  (SELECT COUNT(*) FROM categories)  AS jumlah_kategori,
  (SELECT COUNT(*) FROM products)    AS jumlah_produk,
  (SELECT COUNT(*) FROM customers)   AS jumlah_pelanggan,
  (SELECT COUNT(*) FROM products_v2) AS jumlah_products_v2,
  (SELECT COUNT(*) FROM sales)       AS jumlah_sales,
  (SELECT COUNT(*) FROM sale_items)  AS jumlah_sale_items;

SELECT sale_id, status FROM sales ORDER BY sale_id;
SELECT product_id, sku, stock_qty FROM products ORDER BY product_id;
