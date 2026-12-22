**MODUL PRAKTIKUM**

**PERANCANGAN**

**BASIS DATA**

**DM099**

**PERTEMUAN PRAKTIKUM 10**

**SUBQUERY DAN VIEW**

Bahan ajar mahasiswa

Semester 3 • 4 SKS (2 teori + 2 praktikum)

Alokasi pertemuan: 100 menit

**D3 MANAJEMEN INFORMATIKA**

**UNIVERSITAS AMIKOM YOGYAKARTA**

---

**MODUL PRAKTIKUM 10**

**Subquery dan View**

**Mata kuliah:** Perancangan Basis Data (DM099).

**Program studi:** D3 Manajemen Informatika, Universitas AMIKOM Yogyakarta.

Pertemuan 10 | Alokasi waktu 100 menit

**Lingkungan:** Windows, XAMPP yang tersedia di laboratorium, dan phpMyAdmin.

# 1. Tujuan praktikum

Pada akhir praktikum, mahasiswa mampu:

1. Menulis subquery skalar di WHERE untuk membandingkan data dengan nilai yang dihitung, misalnya rata-rata.
2. Menggunakan subquery dengan IN, EXISTS, dan NOT EXISTS untuk menyaring data berdasarkan tabel lain.
3. Menulis subquery di FROM (tabel turunan) untuk menghitung nilai dari hasil GROUP BY.
4. Membuat view dari query JOIN dan GROUP BY, lalu memakainya seperti tabel dalam query lain.
5. Menjelaskan bahwa view menyimpan query, bukan data, dan mengenali tiga kesalahan subquery dan view yang ditolak database.

Pada praktikum 9, laporan rincian nota disusun dengan JOIN empat tabel. Query itu panjang dan harus ditulis ulang setiap kali dibutuhkan. Pada praktikum ini kamu menyimpan query tersebut sebagai view, lalu memakainya bersama subquery untuk menjawab pertanyaan seperti "nota mana yang nilainya di atas rata-rata?".

# 2. Peralatan dan persiapan

Gunakan komputer Windows dengan XAMPP dan phpMyAdmin yang disediakan laboratorium. Jangan mengubah akun atau konfigurasi server.

Gunakan database latihanmu sendiri, yaitu database yang sama dengan praktikum 9. Contoh sebelumnya memakai `pbd_latihan_p01`. Sesuaikan nama database pada setiap skrip dengan alokasimu.

Pastikan kondisi akhir praktikum 9 tersedia: lima nota dengan delapan detail bernilai total 116000, pelanggan 4 Dewi tanpa nota, dan produk P05 Buku Tulis yang belum pernah terjual.

Dosen membagikan tiga berkas SQL pendukung. Ganti nama database pada baris `USE` di bagian atas setiap berkas sebelum menjalankannya.

Tabel 1. Berkas SQL pendukung.

| **Berkas** | **Kapan dijalankan** |
|---|---|
| `P10_cek_awal.sql` | Saat masuk lab, sambil menunggu absensi. Berisi pemeriksaan langkah A. |
| `P10_pulihkan_p9.sql` | Hanya jika cek awal menunjukkan tabel atau data praktikum 2 sampai 9 belum lengkap. |
| `P10_cek_mandiri.sql` | Setelah langkah E, untuk memeriksa hasil sendiri sebelum menyimpan. |

Jalankan berkas dengan membuka tab SQL di phpMyAdmin, menempelkan seluruh isi berkas, lalu klik **Go**. Jangan menyalin perintah dari PDF jika berkas SQL tersedia. Salinan dari PDF dapat membawa karakter tak terlihat yang menyebabkan error sintaks 1064.

# 3. Aturan yang diterapkan

Tabel 2. Aturan penulisan subquery dan view pada praktikum 10.

| **Bagian** | **Aturan latihan** |
|---|---|
| Subquery | Subquery selalu ditulis di dalam tanda kurung. Subquery yang dibandingkan dengan `=`, `>`, atau `<` harus menghasilkan tepat satu nilai. |
| IN dan EXISTS | Gunakan IN untuk membandingkan dengan daftar nilai. Gunakan EXISTS atau NOT EXISTS untuk memeriksa ada atau tidaknya baris pasangan. |
| Subquery di FROM | Setiap subquery di FROM wajib diberi alias, misalnya `AS t`. |
| Nama view | Nama view diawali `v_`, misalnya `v_rincian_nota`, agar mudah dibedakan dari tabel. |
| Isi view | View tidak memakai ORDER BY. Urutan ditentukan saat SELECT dari view. |
| Mengubah view | Gunakan CREATE OR REPLACE VIEW. Jangan memakai DROP VIEW. |
| Perubahan data | Data hanya diubah melalui tabel asli. Satu-satunya UPDATE pada praktikum ini ada di langkah D3, di dalam transaksi yang diakhiri ROLLBACK. |

## Cara kerja subquery dan view

Subquery adalah query yang ditulis di dalam query lain. Database menjalankan query di dalam kurung lebih dulu, lalu memakai hasilnya untuk query luar. Jika subquery menghasilkan satu nilai, misalnya rata-rata, nilai itu dapat dibandingkan dengan `>` atau `=`. Jika subquery menghasilkan daftar nilai, gunakan IN.

View adalah query yang disimpan dengan nama. View tidak menyimpan salinan data. Setiap kali kamu menjalankan `SELECT ... FROM v_rincian_nota`, database menjalankan ulang query JOIN di dalam view tersebut, sehingga hasilnya selalu mengikuti data terbaru di tabel asli.

Gambar 1 memperlihatkan keduanya pada data Toko Saku. Di sebelah kiri, subquery menghitung rata-rata total nota lebih dulu, lalu query luar memilih nota di atas rata-rata. Di sebelah kanan, empat tabel asli digabung oleh view `v_rincian_nota`, lalu diringkas oleh view `v_total_nota`.

![Subquery di dalam WHERE dan dua view yang dibangun dari empat tabel](gambar/gambar-1-subquery-view.png)

*Gambar 1. Subquery dijalankan dari dalam ke luar. View hanya menyimpan query, sedangkan data tetap berada di tabel asli.*

# 4. Pembagian waktu

Tabel 3. Kegiatan praktikum selama 100 menit (contoh untuk kelas pukul 07.00).

| **Waktu** | **Jam** | **Kegiatan** | **Hasil yang dituju** |
|---|---|---|---|
| 0–15 menit | 07.00–07.15 | Absensi. Jalankan `P10_cek_awal.sql` (langkah A). | Data awal tercatat. Bukti 1 selesai. |
| 15–20 menit | 07.15–07.20 | Dosen menjelaskan subquery dan view dengan Gambar 1. | Urutan kerja subquery dan arti view dipahami. |
| 20–30 menit | 07.20–07.30 | Langkah B: demo dosen 3 menit, lalu praktik 7 menit. | Subquery skalar berjalan. |
| 30–45 menit | 07.30–07.45 | Langkah C: demo dosen 3 menit, lalu praktik 12 menit. | IN, NOT EXISTS, dan subquery di FROM berjalan. Bukti 2 tersimpan. |
| 45–60 menit | 07.45–08.00 | Langkah D: demo dosen 4 menit, lalu praktik 11 menit. | Dua view tersimpan. Bukti 3 tersimpan. |
| 60–75 menit | 08.00–08.15 | Langkah E: tiga uji penolakan beserta perbaikannya. | Bukti 4 tersimpan. |
| 75–80 menit | 08.15–08.20 | Jalankan `P10_cek_mandiri.sql`, simpan dua berkas SQL. | Semua baris cek mandiri OK. |
| 80–90 menit | 08.20–08.30 | Waktu cadangan. Yang sudah selesai mengerjakan latihan mandiri nomor 4. | Mahasiswa yang tertinggal menyelesaikan langkah E. |
| 90–100 menit | 08.30–08.40 | Pengumuman laporan dan tugas, simpan berkas, matikan komputer, rapikan meja. | Berkas SQL tersimpan di lokasi yang ditentukan dosen. |

Latihan mandiri nomor 1, 2, 3, 5, lembar kerja, dan refleksi dikerjakan dalam laporan di rumah.

# 5. Ketentuan kerja

1. Jalankan SQL pada database yang dialokasikan. Periksa `DATABASE()` sebelum membuat view.
2. Tulis setiap subquery di dalam tanda kurung, dan beri alias pada setiap subquery di FROM.
3. Jangan memakai DROP, TRUNCATE, atau DELETE. UPDATE hanya dipakai di langkah D3, di dalam transaksi yang diakhiri ROLLBACK.
4. Jangan mengklik tautan **Edit**, **Copy**, atau **Delete** pada tabel hasil view di phpMyAdmin. Perubahan dari tautan itu masuk ke tabel asli.
5. Simpan perintah normal dalam `P10_normal.sql` dan perintah uji dalam `P10_uji_penolakan.sql`.
6. Jika total nota atau stok berubah tanpa sengaja, jangan memperbaikinya sendiri dengan UPDATE tambahan. Catat keadaannya dan panggil dosen.
7. Jalankan `P10_cek_mandiri.sql` sebelum memanggil dosen. Panggil dosen jika kolom tindakan memintanya.

# 6. Langkah praktikum

Blok SQL pada modul ini tidak diawali `USE`. Pilih database latihan pada panel kiri phpMyAdmin sebelum membuka tab SQL. Jika muncul error `No database selected` (kode 1046), tambahkan baris berikut di awal blok, dengan nama database kamu.

```sql
USE pbd_latihan_p01;
```

Tulis baris `USE` di awal berkas `.sql` yang kamu simpan agar berkas dapat dijalankan kembali pada pertemuan berikutnya.

## A. Periksa data praktikum 9

1. Buka phpMyAdmin, pilih database latihanmu, lalu buka tab SQL.

2. Jalankan `P10_cek_awal.sql`. Blok berikut adalah isi utama berkas tersebut.

```sql
SELECT DATABASE(), VERSION();
SHOW FULL TABLES;
SELECT product_id, sku, product_name, unit_price
FROM products ORDER BY product_id;
SELECT sale_id, product_id, quantity, unit_price
FROM sale_items ORDER BY sale_id, product_id;
```

3. Lihat tabel hasil **STATUS**. Semua baris harus OK. Baris bernilai **INFO** berarti view tersebut sudah pernah kamu buat. Lewati CREATE VIEW yang sudah selesai. Untuk nilai lain, ikuti kolom **tindakan**.

4. Perhatikan kolom `Table_type` pada hasil `SHOW FULL TABLES`. Keenam tabel bertipe `BASE TABLE`, yaitu tabel biasa yang menyimpan data. View yang kamu buat di langkah D akan bertipe `VIEW`.

5. **Bukti 1.** Simpan tangkapan layar bagian 1, STATUS, serta daftar produk dan detail penjualan.

## B. Subquery skalar di WHERE

**B1. Produk dengan harga di atas rata-rata.** Hitung dulu rata-rata harga semua produk, lalu gunakan perhitungan itu sebagai subquery.

```sql
SELECT AVG(unit_price) AS rata_rata FROM products;

SELECT sku, product_name, unit_price
FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products)
ORDER BY unit_price DESC;
```

Query pertama menghasilkan 5200. Pada query kedua, database menjalankan `SELECT AVG(unit_price) FROM products` lebih dulu, lalu memakai hasilnya sebagai `WHERE unit_price > 5200`. Hasilnya dua produk: Roti Cokelat dan Buku Tulis.

Subquery ini disebut subquery skalar karena menghasilkan tepat satu nilai. Angka 5200 tidak ditulis langsung di WHERE, karena rata-rata akan berubah jika ada produk baru atau harga berubah. Subquery selalu menghitung ulang.

**B2. Detail dengan jumlah terbanyak.** Subquery skalar juga dapat memakai MAX.

```sql
SELECT si.sale_id, p.product_name, si.quantity
FROM sale_items AS si
INNER JOIN products AS p ON p.product_id = si.product_id
WHERE si.quantity = (SELECT MAX(quantity) FROM sale_items);
```

Hasilnya satu baris: nota 605 berisi Pensil Uji sebanyak 10.

## C. Subquery dengan IN, EXISTS, dan di FROM

**C1. IN: pelanggan yang pernah membeli Roti Cokelat.** Subquery berikut menghasilkan daftar `customer_id` dari nota yang berisi produk 2.

```sql
SELECT c.customer_id, c.full_name
FROM customers AS c
WHERE c.customer_id IN (SELECT s.customer_id
                        FROM sales AS s
                        INNER JOIN sale_items AS si ON si.sale_id = s.sale_id
                        WHERE si.product_id = 2);
```

Hasilnya satu baris: Rani. Bandingkan dengan JOIN berikut.

```sql
SELECT c.customer_id, c.full_name, s.sale_id
FROM customers AS c
INNER JOIN sales      AS s  ON s.customer_id = c.customer_id
INNER JOIN sale_items AS si ON si.sale_id    = s.sale_id
WHERE si.product_id = 2;
```

JOIN menghasilkan dua baris karena Rani membeli Roti Cokelat pada nota 601 dan 604. IN hanya memeriksa apakah `customer_id` Rani ada di daftar, sehingga Rani muncul satu kali. Gunakan IN jika yang dibutuhkan adalah daftar pelanggan, bukan daftar pembelian.

**C2. NOT EXISTS dan NOT IN: data tanpa pasangan.** Pada praktikum 9, Dewi dan P05 ditemukan dengan LEFT JOIN dan IS NULL. Subquery dapat memberikan hasil yang sama.

```sql
SELECT p.sku, p.product_name
FROM products AS p
WHERE NOT EXISTS (SELECT 1
                  FROM sale_items AS si
                  WHERE si.product_id = p.product_id);

SELECT customer_id, full_name
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM sales);
```

Query pertama menemukan P05 Buku Tulis. Subquery di dalam NOT EXISTS memakai `p.product_id` dari query luar, sehingga database memeriksanya sekali untuk setiap produk. Subquery seperti ini disebut subquery berkorelasi. Query kedua menemukan Dewi.

NOT IN aman di sini karena kolom `customer_id` pada `sales` tidak boleh NULL. Jika daftar di dalam subquery memuat NULL, NOT IN tidak mengembalikan baris apa pun. Untuk kasus seperti itu, gunakan NOT EXISTS.

**C3. Subquery di FROM: rata-rata total nota.** Rata-rata total nota tidak dapat dihitung langsung dengan `AVG(SUM(...))`. Hitung dulu total setiap nota, lalu hitung rata-rata dari hasil tersebut.

```sql
SELECT ROUND(AVG(t.total), 2) AS rata_rata_nota
FROM (SELECT sale_id, SUM(quantity * unit_price) AS total
      FROM sale_items
      GROUP BY sale_id) AS t;
```

Subquery di dalam FROM menghasilkan tabel sementara berisi lima baris, satu untuk setiap nota. Tabel sementara ini disebut tabel turunan dan wajib diberi alias, di sini `t`. Hasil akhirnya 23200, yaitu 116000 dibagi lima nota.

**Bukti 2.** Simpan hasil B1, B2, kedua hasil C1, kedua hasil C2, dan hasil C3. Tuliskan jumlah baris hasil C1 dengan IN dan dengan JOIN.

## D. View

**D1. Simpan rincian nota sebagai view.** Query berikut sama dengan rincian nota pada praktikum 9, ditambah kolom `sale_id`, `status`, dan `sku`, tanpa ORDER BY.

```sql
CREATE VIEW v_rincian_nota AS
SELECT s.sale_id, s.invoice_no, s.status, c.full_name,
       p.sku, p.product_name, si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id;
```

phpMyAdmin menampilkan *MySQL returned an empty result set (i.e. zero rows)*. Pesan ini normal karena CREATE VIEW tidak menghasilkan baris. Sekarang pakai view tersebut seperti tabel.

```sql
SELECT * FROM v_rincian_nota ORDER BY sale_id, sku;
SHOW FULL TABLES;
```

Hasil pertama berisi delapan baris, sama dengan hasil C2 praktikum 9, tetapi query-nya jauh lebih pendek. Pada hasil kedua, `v_rincian_nota` bertipe `VIEW`. Setelah halaman dimuat ulang, view juga muncul di panel kiri phpMyAdmin pada kelompok **Views**, terpisah dari kelompok **Tables**.

phpMyAdmin menampilkan tautan Edit, Copy, dan Delete pada setiap baris hasil view, disertai pesan *Grid edit, Edit, Copy and Delete features may result in undesired behavior*. **Jangan mengklik tautan tersebut.** Perubahan melalui tautan itu langsung masuk ke tabel asli.

**D2. View dari view: total per nota.** View dapat dibangun dari view lain.

```sql
CREATE VIEW v_total_nota AS
SELECT sale_id, invoice_no, full_name, status,
       COUNT(*)      AS jumlah_item,
       SUM(subtotal) AS total
FROM v_rincian_nota
GROUP BY sale_id, invoice_no, full_name, status;
```

Tampilkan isinya, lalu gabungkan dengan subquery untuk mencari nota di atas rata-rata, seperti pada Gambar 1.

```sql
SELECT * FROM v_total_nota ORDER BY sale_id;

SELECT sale_id, invoice_no, full_name, total
FROM v_total_nota
WHERE total > (SELECT AVG(total) FROM v_total_nota)
ORDER BY total DESC;
```

Hasil pertama berisi lima nota. Hasil kedua berisi tiga nota: 605, 603, dan 604. Rata-rata yang dipakai sama dengan hasil C3, yaitu 23200, tetapi query-nya lebih mudah dibaca karena perhitungan total sudah disimpan di view.

**D3. View selalu mengikuti data terbaru.** Transaksi berikut mengubah jumlah Teh Botol pada nota 602 untuk sementara, menampilkan total dari view, lalu membatalkan perubahan. Jalankan dalam **satu kali klik Go**, seperti pada praktikum 8.

```sql
START TRANSACTION;
UPDATE sale_items SET quantity = 3
WHERE sale_id = 602 AND product_id = 1;
SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;
ROLLBACK;
SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;
```

Hasil pertama menunjukkan total 602 menjadi 15000. Hasil kedua, setelah ROLLBACK, kembali 5000. View tidak perlu diperbarui karena view tidak menyimpan data. View hanya menjalankan ulang query-nya.

**Bukti 3.** Simpan hasil SELECT dari `v_rincian_nota`, hasil `SHOW FULL TABLES`, kedua hasil D2, dan kedua hasil D3.

## E. Uji penolakan

Tiga perintah berikut sengaja ditulis salah dan harus ditolak. Jalankan setiap uji dalam satu kali klik Go yang terpisah. Catat nomor error dan pesannya, lalu jalankan perbaikannya.

**E1. Uji 1: subquery dengan = menghasilkan banyak baris.** Permintaan: tampilkan nota yang berisi Teh Botol.

```sql
SELECT sale_id, invoice_no
FROM sales
WHERE sale_id = (SELECT sale_id FROM sale_items WHERE product_id = 1);
```

Perintah ini harus ditolak dengan error 1242 *Subquery returns more than 1 row*. Teh Botol ada di empat nota, sehingga subquery menghasilkan empat nilai, padahal `=` hanya dapat membandingkan dengan satu nilai. Ganti `=` dengan `IN`, lalu jalankan lagi. Hasilnya empat nota: 601, 602, 603, dan 605.

**E2. Uji 2: membuat view yang namanya sudah ada.** Kasir meminta tanggal nota ditambahkan ke rincian. Jalankan CREATE VIEW berikut, yang menambahkan kolom `s.sale_at`.

```sql
CREATE VIEW v_rincian_nota AS
SELECT s.sale_id, s.invoice_no, s.sale_at, s.status, c.full_name,
       p.sku, p.product_name, si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id;
```

Perintah ini harus ditolak dengan error 1050 *Table 'v_rincian_nota' already exists*. Nama view dan nama tabel berada dalam satu daftar, sehingga nama yang sama tidak dapat dibuat dua kali. Ganti `CREATE VIEW` menjadi `CREATE OR REPLACE VIEW`, lalu jalankan lagi. Jalankan `SELECT * FROM v_rincian_nota ORDER BY sale_id, sku;` untuk memastikan view sekarang memiliki 10 kolom. View `v_total_nota` tetap berjalan karena hanya memakai kolom yang tidak berubah.

**E3. Uji 3: mengubah data melalui view yang berisi SUM.**

```sql
UPDATE v_total_nota SET total = 0 WHERE sale_id = 602;
```

Perintah ini harus ditolak dengan error 1288 *The target table v_total_nota of the UPDATE is not updatable*. Nilai `total` adalah hasil SUM dari beberapa baris detail, sehingga tidak ada satu baris asli yang dapat diubah. Jalankan `SELECT sale_id, total FROM v_total_nota WHERE sale_id = 602;` pada klik Go berikutnya. Total 602 harus tetap 5000.

Jalankan `P10_cek_mandiri.sql`. phpMyAdmin lebih dulu menampilkan beberapa pesan *MySQL returned an empty result set* untuk bagian persiapan. Gulir ke bawah sampai tabel berkolom cek, status, dan tindakan. Semua enam baris harus bernilai OK. Butir 5 dan 6 juga menampilkan hasil yang benar untuk B1, C2, C3, dan D2. Bandingkan dengan hasilmu.

**Bukti 4.** Simpan pesan ketiga uji beserta hasil perbaikannya, dan tangkapan layar cek mandiri.

# 7. Latihan mandiri

Latihan nomor 4 dikerjakan di lab jika langkah E sudah selesai dan semua baris `P10_cek_mandiri.sql` bernilai OK. Jika waktu di lab tidak cukup, nomor 4 boleh dikerjakan di rumah selama database latihan masih dapat diakses, atau ditulis sebagai rancangan query tanpa hasil eksekusi.

Nomor 1, 2, 3, dan 5 dijawab dalam laporan yang dikerjakan di rumah. Gunakan hasil database kamu sendiri.

1. Pada B1, mengapa angka 5200 tidak ditulis langsung di WHERE? Jika harga Teh Botol naik menjadi 7000, berapa rata-rata harga yang baru, dan produk apa saja yang akan tampil? Jawab dengan perhitungan, tanpa mengubah data.
2. Pada C1, mengapa IN menampilkan Rani satu kali, sedangkan JOIN menampilkan Rani dua kali? Kapan kamu memilih IN, dan kapan memilih JOIN?
3. Bandingkan NOT EXISTS pada C2 dengan LEFT JOIN dan IS NULL pada praktikum 9 langkah D2. Mengapa NOT IN dapat berbahaya jika subquery-nya memuat NULL?
4. Buatlah view `v_total_kategori` yang berisi total penjualan setiap kategori, seperti langkah C3 praktikum 9. Gunakan CREATE OR REPLACE VIEW. Lalu tampilkan kategori yang totalnya di atas rata-rata total kategori dengan subquery. Sertakan query dan hasilnya.
5. Berdasarkan D3 dan uji 3, jelaskan mengapa view tidak menyimpan data, dan mengapa `v_total_nota` tidak dapat diubah dengan UPDATE.

# 8. Lembar kerja

Isi berdasarkan hasil yang kamu amati. Tabel berikut bukan kunci jawaban.

Tabel 4. Lembar pencatatan hasil praktikum.

| **Pemeriksaan** | **Hasil dan bukti kamu** |
|---|---|
| Kode praktik dan kode komputer | Tulis kode praktik dari dosen dan nomor komputer lab yang digunakan. |
| Alamat phpMyAdmin | Catat alamat yang dibuka di browser. |
| Akses lokal atau server bersama | Jelaskan apakah server berada di komputer sendiri atau dipakai melalui LAN. |
| Database dan versi | Catat `DATABASE()` dan `VERSION()`. |
| Data awal | Catat jumlah baris bertipe `BASE TABLE` dan `VIEW` pada `SHOW FULL TABLES` sebelum langkah D. |
| B1 dan B2 | Catat rata-rata harga, produk di atas rata-rata, dan detail dengan jumlah terbanyak. |
| C1 | Catat jumlah baris hasil IN dan hasil JOIN. |
| C2 dan C3 | Catat produk dan pelanggan tanpa pasangan, serta rata-rata total nota. |
| D1 | Catat jumlah baris `v_rincian_nota` dan nilai `Table_type`-nya. |
| D2 | Catat total setiap nota dan nota di atas rata-rata. |
| D3 | Catat total nota 602 di dalam transaksi dan setelah ROLLBACK. |
| Uji 1, 2, dan 3 | Catat nomor error, pesan, dan perbaikan setiap uji. |
| Cek mandiri | Catat jumlah baris OK dari enam butir. |
| Batas rancangan | Jelaskan mengapa total nota disimpan sebagai view, bukan sebagai kolom `total` di tabel `sales`. |

Tambahkan kendala, pemeriksaan yang dilakukan, dan tindakanmu. Jika tidak ada kendala, tuliskan satu pemeriksaan yang mencegah kesalahan.

Lembar kerja dan refleksi dikerjakan di rumah sebagai bagian dari laporan.

## Refleksi

1. Dalam laporan toko, kapan subquery lebih mudah dibaca daripada JOIN, dan kapan sebaliknya?
2. Apa keuntungan menyimpan laporan sebagai view dibandingkan menyimpan hasilnya ke tabel baru?
3. Apa risikonya jika sebuah view diubah dengan CREATE OR REPLACE VIEW tanpa memeriksa view lain yang memakainya?

# 9. Masalah yang sering muncul

Tabel 5. Pemeriksaan saat menemui kendala.

| **Gejala** | **Pemeriksaan dan tindakan** |
|---|---|
| Database tidak sesuai | Periksa `DATABASE()` dan nama database di halaman phpMyAdmin. Pilih alokasi yang benar sebelum menjalankan perintah. |
| No database selected (kode 1046) | Pilih database latihan pada panel kiri, atau tambahkan `USE` dengan nama database kamu di awal blok. |
| Error sintaks 1064 pada SQL yang tampak benar | SQL kemungkinan disalin dari PDF dan membawa karakter tak terlihat. Gunakan berkas `.sql` dari dosen atau ketik ulang perintahnya. |
| Table ... doesn't exist | Jalankan `P10_pulihkan_p9.sql`, lalu jalankan `P10_cek_awal.sql` lagi. Jika yang hilang adalah view, ulangi langkah D. |
| Subquery returns more than 1 row (kode 1242) | Subquery yang dibandingkan dengan `=` menghasilkan banyak nilai. Ganti dengan IN, atau pastikan subquery menghasilkan satu nilai. |
| Subquery di FROM ditolak dengan error 1248 atau error sintaks 1064 di akhir query | Tabel turunan belum diberi alias. Tambahkan alias setelah kurung tutup, misalnya `AS t`. MySQL menampilkan error 1248, sedangkan MariaDB menampilkan error 1064. |
| Table 'v_...' already exists (kode 1050) | View sudah pernah dibuat. Gunakan CREATE OR REPLACE VIEW untuk mengubahnya. Jangan memakai DROP VIEW. |
| Unknown column ... saat membuat `v_total_nota` | `v_total_nota` memakai nama kolom dari `v_rincian_nota`, misalnya `subtotal` dan `full_name`. Periksa view hasil D1. |
| The target table ... is not updatable (kode 1288) | View berisi GROUP BY atau SUM. Data hanya diubah melalui tabel asli. |
| View tidak muncul di panel kiri | Muat ulang halaman phpMyAdmin, lalu buka kelompok **Views** pada database latihanmu. |
| Total nota 602 menjadi 15000 | ROLLBACK pada D3 tidak ikut dijalankan, atau UPDATE dijalankan tanpa START TRANSACTION. Jangan diperbaiki sendiri, panggil dosen. |
| Teks pada kolom cek atau tindakan terpotong dan diakhiri ... | phpMyAdmin memotong teks panjang. Klik Extra options di atas tabel hasil, pilih Full texts, lalu klik Go. |

# 10. Berkas yang dikumpulkan

Gunakan template laporan praktikum yang sudah disediakan. Awali setiap berkas SQL dengan `USE` dan tuliskan nama database sesuai alokasimu.

1. Laporan P10 berisi Bukti 1 sampai 4, lembar kerja, lima jawaban mandiri, tiga refleksi, dan catatan kendala.
2. `P10_normal.sql` berisi langkah B, C, D1, D2, dan D3, dengan komentar nomor langkah.
3. `P10_uji_penolakan.sql` berisi uji 1, uji 2, dan uji 3 beserta perbaikannya, dengan komentar agar setiap uji dijalankan dalam klik Go yang terpisah.

Dua berkas SQL disimpan di lokasi yang ditentukan dosen sebelum komputer lab dimatikan. Laporan dikumpulkan paling lambat pada batas waktu yang diumumkan dosen di akhir sesi.

Laporan dapat dikerjakan dalam kelompok beranggotakan 3 sampai 4 mahasiswa sesuai arahan dosen. Setiap anggota menjalankan SQL pada database miliknya sendiri, sehingga setiap anggota memiliki bukti sendiri. Setiap anggota harus dapat menjelaskan urutan kerja satu subquery dan alasan view tidak menyimpan data.

# 11. Pemeriksaan sebelum mengumpulkan

- ☐ Hasil B1 dua produk dan hasil C3 bernilai 23200.
- ☐ Hasil C1 satu baris dengan IN dan dua baris dengan JOIN.
- ☐ `v_rincian_nota` dan `v_total_nota` bertipe VIEW pada `SHOW FULL TABLES`.
- ☐ `v_rincian_nota` memiliki 10 kolom setelah perbaikan uji 2.
- ☐ Total nota 602 tetap 5000 setelah D3 dan uji 3.
- ☐ Ketiga uji ditolak dengan error 1242, 1050, dan 1288, dan pesannya sudah dicatat.
- ☐ Semua enam baris `P10_cek_mandiri.sql` bernilai OK, dan tangkapan layarnya ada di Bukti 4.
- ☐ SQL normal terpisah dari uji penolakan, diawali `USE`, dan memakai database yang benar.

# 12. Glosarium

Tabel 6. Istilah yang digunakan pada praktikum 10.

| **Istilah** | **Arti dalam praktikum ini** |
|---|---|
| Subquery | Query yang ditulis di dalam tanda kurung, di dalam query lain. |
| Subquery skalar | Subquery yang menghasilkan tepat satu nilai, misalnya AVG atau MAX. |
| IN | Operator untuk memeriksa apakah sebuah nilai ada di dalam daftar hasil subquery. |
| EXISTS dan NOT EXISTS | Operator untuk memeriksa ada atau tidaknya baris hasil subquery. |
| Subquery berkorelasi | Subquery yang memakai kolom dari query luar, sehingga diperiksa untuk setiap baris query luar. |
| Tabel turunan | Hasil subquery di dalam FROM yang dipakai seperti tabel dan wajib diberi alias. |
| VIEW | Query yang disimpan dengan nama dan dapat dipakai seperti tabel, tanpa menyimpan salinan data. |
| CREATE OR REPLACE VIEW | Perintah untuk membuat view baru atau mengganti isi view yang sudah ada. |
| BASE TABLE | Tabel biasa yang menyimpan data, berbeda dari VIEW. |

# 13. Referensi

1. [MySQL 8.4 Reference Manual: Subqueries.](https://dev.mysql.com/doc/refman/8.4/en/subqueries.html)
2. [MySQL 8.4 Reference Manual: Derived Tables.](https://dev.mysql.com/doc/refman/8.4/en/derived-tables.html)
3. [MySQL 8.4 Reference Manual: CREATE VIEW Statement.](https://dev.mysql.com/doc/refman/8.4/en/create-view.html)
4. [MySQL 8.4 Reference Manual: Updatable and Insertable Views.](https://dev.mysql.com/doc/refman/8.4/en/view-updatability.html)
5. [MariaDB Documentation: CREATE VIEW.](https://mariadb.com/kb/en/create-view/)

Gambar 1 disusun khusus untuk kasus Toko Saku. Pesan phpMyAdmin pada modul ini diuji pada phpMyAdmin 5.2.2 dengan MariaDB 10.11.14.
