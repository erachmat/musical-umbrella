-- =====================================================================
-- DM099 Praktikum 10 - P10_cek_mandiri.sql
-- Pemeriksaan akhir mandiri setelah langkah B sampai E
--
-- KAPAN DIPAKAI
--   Setelah langkah E, sebelum menyimpan berkas SQL.
--   Boleh dijalankan lebih awal; butir yang bergantung pada langkah
--   berikutnya akan BELUM sampai langkah itu selesai.
--   Berkas ini hanya membaca data. Aman dijalankan ulang, juga sebelum
--   view dibuat.
--
-- CARA PAKAI
--   1. Ganti nama database pada baris USE di bawah.
--   2. Tempel seluruh isi berkas ke tab SQL phpMyAdmin, lalu klik Go.
--   3. phpMyAdmin lebih dulu menampilkan beberapa pesan "MySQL returned
--      an empty result set" untuk bagian persiapan. Gulir ke bawah sampai
--      tabel berkolom cek, status, dan tindakan.
--      Semua baris harus OK. Ikuti kolom "tindakan" untuk baris lain.
--   4. Panggil dosen hanya jika tindakan memintanya.
--   5. Butir 5 dan 6 menampilkan hasil yang benar untuk B1, C2, C3, dan
--      D2. Bandingkan dengan hasil milikmu.
--   6. Tangkapan layar hasil ini melengkapi Bukti 4 (enam baris).
--   Teks panjang dipotong phpMyAdmin (diakhiri ...). Untuk membaca
--   seluruhnya, klik Extra options, pilih Full texts, lalu klik Go.
-- =====================================================================

USE pbd_latihan_p01;  -- GANTI dengan nama database latihanmu

-- ---------------------------------------------------------------------
-- Persiapan: isi view hanya dibaca jika view-nya sudah ada, agar berkas
-- ini tidak error sebelum langkah D.
-- ---------------------------------------------------------------------
SET @ada_rincian = EXISTS(SELECT 1 FROM information_schema.TABLES
                          WHERE TABLE_SCHEMA = DATABASE()
                            AND TABLE_NAME = 'v_rincian_nota' AND TABLE_TYPE = 'VIEW');
SET @ada_total   = EXISTS(SELECT 1 FROM information_schema.TABLES
                          WHERE TABLE_SCHEMA = DATABASE()
                            AND TABLE_NAME = 'v_total_nota' AND TABLE_TYPE = 'VIEW');
SET @n_rincian = NULL, @sum_rincian = NULL;
SET @n_total = NULL, @sum_total = NULL, @total_602 = NULL;

SET @perintah = IF(@ada_rincian,
  'SELECT COUNT(*), SUM(subtotal) INTO @n_rincian, @sum_rincian FROM v_rincian_nota',
  'SELECT NULL INTO @n_rincian');
PREPARE langkah FROM @perintah;
EXECUTE langkah;
DEALLOCATE PREPARE langkah;

SET @perintah = IF(@ada_total,
  'SELECT COUNT(*), SUM(total), SUM(IF(sale_id = 602, total, 0)) INTO @n_total, @sum_total, @total_602 FROM v_total_nota',
  'SELECT NULL INTO @n_total');
PREPARE langkah FROM @perintah;
EXECUTE langkah;
DEALLOCATE PREPARE langkah;

SET @kolom_rincian = (SELECT COUNT(*) FROM information_schema.COLUMNS
                      WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'v_rincian_nota');
SET @ada_sale_at = EXISTS(SELECT 1 FROM information_schema.COLUMNS
                          WHERE TABLE_SCHEMA = DATABASE()
                            AND TABLE_NAME = 'v_rincian_nota' AND COLUMN_NAME = 'sale_at');

-- ---------------------------------------------------------------------
-- Hasil pemeriksaan
-- ---------------------------------------------------------------------
SELECT '1. v_rincian_nota: VIEW, 8 baris, total 116000' AS cek,
  CASE
    WHEN @ada_rincian AND @n_rincian = 8 AND @sum_rincian = 116000.00 THEN 'OK'
    WHEN @ada_rincian THEN 'CEK'
    ELSE 'BELUM'
  END AS status,
  'BELUM: jalankan D1. CEK: periksa ON pada view, lalu perbaiki dengan CREATE OR REPLACE VIEW' AS tindakan
UNION ALL
SELECT CONCAT('2. v_rincian_nota: ', @kolom_rincian, ' kolom (harus 10)'),
  IF(@ada_sale_at AND @kolom_rincian = 10, 'OK', 'BELUM'),
  'Jika BELUM: jalankan perbaikan uji 2 (CREATE OR REPLACE VIEW dengan kolom sale_at)'
UNION ALL
SELECT '3. v_total_nota: VIEW, 5 nota, 602 = 5000',
  CASE
    WHEN @ada_total AND @n_total = 5 AND @sum_total = 116000.00 AND @total_602 = 5000.00 THEN 'OK'
    WHEN @ada_total THEN 'CEK'
    ELSE 'BELUM'
  END,
  'BELUM: jalankan D2. CEK: periksa GROUP BY pada view; jika 602 bukan 5000, panggil dosen'
UNION ALL
SELECT '4. Data tabel tetap (D3 sudah ROLLBACK)',
  IF((SELECT COUNT(*) FROM sales) = 5
     AND (SELECT COUNT(*) FROM sale_items) = 8
     AND (SELECT SUM(quantity * unit_price) FROM sale_items) = 116000.00
     AND (SELECT quantity FROM sale_items WHERE sale_id = 602 AND product_id = 1) = 1
     AND (SELECT COUNT(*) FROM products) = 5
     AND (SELECT COUNT(*) FROM customers) = 4
     AND (SELECT status FROM sales WHERE sale_id = 603) = 'FINAL',
     'OK', 'CEK'),
  'Harus: 5 nota, 8 detail, total 116000, nota 602 berisi 1 Teh Botol. Jika CEK: jangan diperbaiki sendiri, panggil dosen'
UNION ALL
SELECT CONCAT('5. B1: ',
  (SELECT GROUP_CONCAT(sku ORDER BY unit_price DESC SEPARATOR ', ')
   FROM products WHERE unit_price > (SELECT AVG(unit_price) FROM products)),
  '; C2: ',
  (SELECT GROUP_CONCAT(p.sku SEPARATOR ', ') FROM products AS p
   WHERE NOT EXISTS (SELECT 1 FROM sale_items AS si WHERE si.product_id = p.product_id)),
  ' dan ',
  (SELECT GROUP_CONCAT(full_name SEPARATOR ', ') FROM customers
   WHERE customer_id NOT IN (SELECT customer_id FROM sales))),
  IF((SELECT COUNT(*) FROM products
      WHERE unit_price > (SELECT AVG(unit_price) FROM products)) = 2,
     'OK', 'CEK'),
  'Bandingkan dengan hasil B1 dan C2 milikmu. Jika status CEK, panggil dosen'
UNION ALL
SELECT CONCAT('6. C3: rata-rata ',
  (SELECT ROUND(AVG(t.total), 2)
   FROM (SELECT sale_id, SUM(quantity * unit_price) AS total
         FROM sale_items GROUP BY sale_id) AS t),
  '; D2: ',
  (SELECT GROUP_CONCAT(t.sale_id ORDER BY t.sale_id SEPARATOR ', ')
   FROM (SELECT sale_id, SUM(quantity * unit_price) AS total
         FROM sale_items GROUP BY sale_id) AS t
   WHERE t.total > (SELECT AVG(t2.total)
                    FROM (SELECT SUM(quantity * unit_price) AS total
                          FROM sale_items GROUP BY sale_id) AS t2))),
  IF((SELECT AVG(t.total)
      FROM (SELECT SUM(quantity * unit_price) AS total
            FROM sale_items GROUP BY sale_id) AS t) = 23200,
     'OK', 'CEK'),
  'Bandingkan dengan hasil C3 dan D2 milikmu. Jika status CEK, panggil dosen'
;

-- Daftar tabel dan view sebagai bukti pendukung
SHOW FULL TABLES;
