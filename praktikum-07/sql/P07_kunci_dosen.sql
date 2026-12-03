-- =====================================================================
-- DM099 Praktikum 7 - P07_kunci_dosen.sql
-- KUNCI untuk dosen. Jangan dibagikan ke mahasiswa.
--
-- Berkas ini menjalankan seluruh query modul berurutan, sehingga dosen
-- dapat memeriksa hasil setiap langkah. Hasil yang diharapkan ditulis
-- sebagai komentar di atas tiap query.
--
-- Prasyarat: P07_pulihkan_p6.sql sudah dijalankan dan P07_cek_awal.sql
-- semua OK. Berkas ini menambahkan data 603-605 (langkah B) hanya jika
-- belum ada.
-- =====================================================================

USE pbd_latihan_p01;

-- ---------------------------------------------------------------------
-- Langkah B: data latihan 603-605 (tidak ditimpa jika sudah ada)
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
-- Langkah C: SELECT dasar, WHERE, ORDER BY, LIMIT
-- ---------------------------------------------------------------------
-- Harapan: 3 baris (INV-L07-003, -004, -005)
SELECT invoice_no, customer_id, status
FROM sales
WHERE invoice_no LIKE 'INV-L07-%'
ORDER BY invoice_no;

-- Harapan: 4 baris: (603,3,6,4000,24000), (604,2,3,8000,24000),
--          (601,1,2,5000,10000), (603,1,2,5000,10000)
SELECT sale_id, product_id, quantity, unit_price,
       quantity * unit_price AS subtotal
FROM sale_items
WHERE quantity >= 2
  AND unit_price BETWEEN 4000.00 AND 8000.00
ORDER BY subtotal DESC, sale_id, product_id;

-- Harapan: 1 baris, Bima Sintetis
SELECT full_name FROM customers WHERE email IS NULL;

-- Harapan: 0 baris (tanda = NULL tidak pernah benar)
SELECT full_name FROM customers WHERE email = NULL;

-- Harapan: 3 baris: 605/4 = 30000, 603/3 = 24000, 604/2 = 24000
SELECT sale_id, product_id, quantity * unit_price AS subtotal
FROM sale_items
ORDER BY subtotal DESC, sale_id, product_id
LIMIT 3;

-- ---------------------------------------------------------------------
-- Langkah D: agregat, GROUP BY, HAVING
-- ---------------------------------------------------------------------
-- Harapan: 8 | 26 | 116000.00 | 5375.00
SELECT COUNT(*) AS jumlah_item,
       SUM(quantity) AS total_qty,
       SUM(quantity * unit_price) AS total_nilai,
       ROUND(AVG(unit_price), 2) AS rata_harga
FROM sale_items;

-- Harapan: 605 (2, 35000.00), 603 (2, 34000.00), 604 (1, 24000.00)
SELECT sale_id,
       COUNT(*) AS jumlah_produk,
       SUM(quantity * unit_price) AS total_bayar
FROM sale_items
GROUP BY sale_id
HAVING total_bayar > 20000
ORDER BY total_bayar DESC;

-- Harapan: 4 (10, 1), 1 (6, 4), 3 (6, 1), 2 (4, 2)
SELECT product_id,
       SUM(quantity) AS total_qty,
       COUNT(*) AS jumlah_nota
FROM sale_items
GROUP BY product_id
ORDER BY total_qty DESC, product_id;

-- Harapan: 3 | 2
SELECT COUNT(*) AS semua, COUNT(email) AS ber_email FROM customers;

-- ---------------------------------------------------------------------
-- Langkah E: uji ONLY_FULL_GROUP_BY (lihat P07_uji_penolakan.sql)
-- Harapan di MariaDB default: uji 1 berhasil, uji 2 error 1055.
-- ---------------------------------------------------------------------
SELECT sale_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id
ORDER BY sale_id;
-- Harapan: 601 3 | 602 1 | 603 8 | 604 3 | 605 11
