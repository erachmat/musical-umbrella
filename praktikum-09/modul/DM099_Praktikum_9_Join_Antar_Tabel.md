**MODUL PRAKTIKUM**

**PERANCANGAN**

**BASIS DATA**

**DM099**

**PERTEMUAN PRAKTIKUM 9**

**JOIN ANTAR TABEL**

Bahan ajar mahasiswa

Semester 3 • 4 SKS (2 teori + 2 praktikum)

Alokasi pertemuan: 100 menit

**D3 MANAJEMEN INFORMATIKA**

**UNIVERSITAS AMIKOM YOGYAKARTA**

---

**MODUL PRAKTIKUM 9**

**Join Antar Tabel**

**Mata kuliah:** Perancangan Basis Data (DM099).

**Program studi:** D3 Manajemen Informatika, Universitas AMIKOM Yogyakarta.

Pertemuan 9 | Alokasi waktu 100 menit

**Lingkungan:** Windows, XAMPP yang tersedia di laboratorium, dan phpMyAdmin.

# 1. Tujuan praktikum

Pada akhir praktikum, mahasiswa mampu:

1. Menggabungkan dua tabel atau lebih dengan INNER JOIN mengikuti pasangan foreign key dan primary key.
2. Menggunakan alias tabel dan menulis setiap kolom dengan nama aliasnya.
3. Menyusun laporan rincian nota dari empat tabel dan rekap penjualan per kategori dengan JOIN dan GROUP BY.
4. Menggunakan LEFT JOIN untuk menampilkan baris yang tidak memiliki pasangan, lalu menemukannya dengan IS NULL.
5. Mengenali kesalahan JOIN yang ditolak database dan kesalahan yang tidak ditolak tetapi menghasilkan data yang salah.

Pada praktikum 6, data penjualan sengaja dipecah ke beberapa tabel. Tabel `sales` hanya menyimpan `customer_id`, dan tabel `sale_items` hanya menyimpan `product_id`. Rancangan ini mencegah data ganda, tetapi laporan untuk manusia tetap membutuhkan nama pelanggan dan nama produk. Pada praktikum ini kamu menggabungkan tabel-tabel tersebut kembali dengan JOIN.

# 2. Peralatan dan persiapan

Gunakan komputer Windows dengan XAMPP dan phpMyAdmin yang disediakan laboratorium. Jangan mengubah akun atau konfigurasi server.

Gunakan database latihanmu sendiri, yaitu database yang sama dengan praktikum 8. Contoh sebelumnya memakai `pbd_latihan_p01`. Sesuaikan nama database pada setiap skrip dengan alokasimu.

Pastikan kondisi akhir praktikum 8 tersedia: nota 603 berstatus FINAL, nota 601, 602, 604, dan 605 berstatus DRAFT, email Bima terisi, dan stok P01 sampai P04 sebesar 18, 15, 24, dan 10.

Dosen membagikan tiga berkas SQL pendukung. Ganti nama database pada baris `USE` di bagian atas setiap berkas sebelum menjalankannya.

Tabel 1. Berkas SQL pendukung.

| **Berkas** | **Kapan dijalankan** |
|---|---|
| `P09_cek_awal.sql` | Saat masuk lab, sambil menunggu absensi. Berisi pemeriksaan langkah A. |
| `P09_pulihkan_p8.sql` | Hanya jika cek awal menunjukkan tabel atau data praktikum 2 sampai 8 belum lengkap. |
| `P09_cek_mandiri.sql` | Setelah langkah E, untuk memeriksa hasil sendiri sebelum menyimpan. |

Jalankan berkas dengan membuka tab SQL di phpMyAdmin, menempelkan seluruh isi berkas, lalu klik **Go**. Jangan menyalin perintah dari PDF jika berkas SQL tersedia. Salinan dari PDF dapat membawa karakter tak terlihat yang menyebabkan error sintaks 1064.

# 3. Aturan yang diterapkan

Tabel 2. Aturan penulisan JOIN pada praktikum 9.

| **Bagian** | **Aturan latihan** |
|---|---|
| Alias tabel | Setiap tabel diberi alias pendek dengan AS: `c` untuk customers, `s` untuk sales, `si` untuk sale_items, `p` untuk products, dan `k` untuk categories. |
| Nama kolom | Setiap kolom ditulis bersama aliasnya, misalnya `s.invoice_no`, walaupun kolom itu hanya ada di satu tabel. |
| Syarat ON | Setiap JOIN memiliki ON yang memasangkan foreign key dengan primary key yang dirujuknya. |
| Harga | Harga pada laporan penjualan diambil dari `si.unit_price` (harga saat transaksi), bukan `p.unit_price` (harga katalog saat ini). |
| Pemeriksaan | Sebelum memakai hasil JOIN, bandingkan jumlah barisnya dengan jumlah yang kamu harapkan. |
| Perubahan data | Praktikum ini hanya menambah dua baris pada langkah B. Langkah lain hanya membaca data dengan SELECT. |

## Cara kerja JOIN

JOIN memasangkan setiap baris satu tabel dengan baris tabel lain yang memenuhi syarat ON. Syarat yang dipakai mengikuti garis relasi pada ERD praktikum 6:

- `s.customer_id = c.customer_id` memasangkan nota dengan pelanggannya.
- `si.sale_id = s.sale_id` memasangkan detail dengan notanya.
- `si.product_id = p.product_id` memasangkan detail dengan produknya.
- `p.category_id = k.category_id` memasangkan produk dengan kategorinya.

INNER JOIN hanya menampilkan baris yang mendapat pasangan. LEFT JOIN menampilkan semua baris dari tabel kiri, yaitu tabel yang ditulis setelah FROM. Baris tabel kiri yang tidak mendapat pasangan tetap muncul, dan kolom dari tabel kanan diisi NULL.

Hasil JOIN di phpMyAdmin selalu didahului pesan dengan ikon segitiga kuning: *Current selection does not contain a unique column. Grid edit, checkbox, Edit, Copy and Delete features are not available.* Pesan ini normal. Artinya hasil gabungan tidak dapat diedit langsung dari tabel hasil. Jumlah baris hasil tertulis pada pesan hijau, misalnya *Showing rows 0 - 4 (5 total, ...)*.

Gambar 1 memperlihatkan perbedaan INNER JOIN dan LEFT JOIN pada data Toko Saku. Warna menunjukkan pasangan. Rani dan Bima muncul dua kali karena masing-masing memiliki dua nota.

![INNER JOIN dan LEFT JOIN pada tabel customers dan sales](gambar/gambar-1-join.png)

*Gambar 1. Hasil INNER JOIN dan LEFT JOIN antara customers dan sales setelah langkah B. Dewi hanya muncul pada LEFT JOIN, dengan sale_id bernilai NULL.*

# 4. Pembagian waktu

Tabel 3. Kegiatan praktikum selama 100 menit (contoh untuk kelas pukul 07.00).

| **Waktu** | **Jam** | **Kegiatan** | **Hasil yang dituju** |
|---|---|---|---|
| 0–15 menit | 07.00–07.15 | Absensi. Jalankan `P09_cek_awal.sql` (langkah A). | Data awal tercatat. Bukti 1 selesai. |
| 15–20 menit | 07.15–07.20 | Dosen menjelaskan JOIN dengan Gambar 1. | Arti ON, INNER JOIN, dan LEFT JOIN dipahami. |
| 20–25 menit | 07.20–07.25 | Langkah B: tambah satu pelanggan dan satu produk. | Dewi dan P05 tersimpan. |
| 25–45 menit | 07.25–07.45 | Langkah C: demo dosen 5 menit, lalu praktik 15 menit. | Rincian nota dan rekap kategori tampil. Bukti 2 tersimpan. |
| 45–60 menit | 07.45–08.00 | Langkah D: demo dosen 3 menit, lalu praktik 12 menit. | Dewi dan P05 ditemukan dengan LEFT JOIN. Bukti 3 tersimpan. |
| 60–75 menit | 08.00–08.15 | Langkah E: tiga uji JOIN yang keliru. | Bukti 4 tersimpan. |
| 75–80 menit | 08.15–08.20 | Jalankan `P09_cek_mandiri.sql`, simpan dua berkas SQL. | Semua baris cek mandiri OK. |
| 80–90 menit | 08.20–08.30 | Waktu cadangan. Yang sudah selesai mengerjakan latihan mandiri nomor 4. | Mahasiswa yang tertinggal menyelesaikan langkah E. |
| 90–100 menit | 08.30–08.40 | Pengumuman laporan dan tugas, simpan berkas, matikan komputer, rapikan meja. | Berkas SQL tersimpan di lokasi yang ditentukan dosen. |

Latihan mandiri nomor 1, 2, 3, 5, lembar kerja, dan refleksi dikerjakan dalam laporan di rumah.

# 5. Ketentuan kerja

1. Jalankan SQL pada database yang dialokasikan. Periksa `DATABASE()` sebelum langkah B.
2. Tulis setiap JOIN dengan ON. Jangan menjalankan JOIN tanpa ON, kecuali pada uji 2.
3. Tulis setiap kolom bersama alias tabelnya.
4. Simpan perintah normal dalam `P09_normal.sql` dan perintah uji dalam `P09_uji_penolakan.sql`.
5. Jangan memakai DROP, TRUNCATE, UPDATE, atau DELETE pada praktikum ini.
6. Jangan membuat nota untuk Dewi atau P05. Keduanya sengaja dibiarkan tanpa pasangan untuk langkah D.
7. Jalankan `P09_cek_mandiri.sql` sebelum memanggil dosen. Panggil dosen jika kolom tindakan memintanya.

# 6. Langkah praktikum

Blok SQL pada modul ini tidak diawali `USE`. Pilih database latihan pada panel kiri phpMyAdmin sebelum membuka tab SQL. Jika muncul error `No database selected` (kode 1046), tambahkan baris berikut di awal blok, dengan nama database kamu.

```sql
USE pbd_latihan_p01;
```

Tulis baris `USE` di awal berkas `.sql` yang kamu simpan agar berkas dapat dijalankan kembali pada pertemuan berikutnya.

## A. Periksa data praktikum 8

1. Buka phpMyAdmin, pilih database latihanmu, lalu buka tab SQL.

2. Jalankan `P09_cek_awal.sql`. Blok berikut adalah isi utama berkas tersebut.

```sql
SELECT DATABASE(), VERSION();
SHOW TABLES;
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;
SELECT customer_id, full_name
FROM customers ORDER BY customer_id;
```

3. Lihat tabel hasil **STATUS**. Semua baris harus OK. Baris bernilai **INFO** berarti langkah B sudah pernah kamu jalankan. Lewati INSERT yang sudah selesai. Untuk nilai lain, ikuti kolom **tindakan**.

4. Perhatikan hasil tabel `sales`. Kolom `customer_id` hanya berisi angka 1, 2, dan 3. Untuk mengetahui nama pembelinya, kamu harus mencocokkan angka tersebut dengan tabel `customers`. Pekerjaan mencocokkan inilah yang dilakukan JOIN.

5. **Bukti 1.** Simpan tangkapan layar bagian 1, STATUS, serta daftar nota dan daftar pelanggan.

## B. Tambah pelanggan dan produk baru

Dewi baru mendaftar sebagai pelanggan, tetapi belum pernah berbelanja. Toko juga baru menerima Buku Tulis yang belum pernah terjual. Jalankan kedua INSERT berikut dalam satu kali klik Go.

```sql
INSERT INTO customers (customer_id, full_name, email, created_at)
VALUES (4, 'Dewi Sintetis', 'dewi@example.com', CURRENT_DATE());

INSERT INTO products
  (product_id, sku, product_name, category_id, unit_price, stock_qty)
VALUES (5, 'P05', 'Buku Tulis', 3, 6000.00, 25);
```

phpMyAdmin harus menampilkan **1 row inserted** untuk setiap INSERT. Jika muncul error 1062 (*Duplicate entry*), langkah ini sudah pernah dijalankan. Lanjutkan ke langkah C.

## C. INNER JOIN

**C1. Nota dengan nama pelanggan.** Gabungkan `sales` dengan `customers`.

```sql
SELECT s.sale_id, s.invoice_no, c.full_name, s.status
FROM sales AS s
INNER JOIN customers AS c ON c.customer_id = s.customer_id
ORDER BY s.sale_id;
```

`sales AS s` memberi nama pendek `s` untuk tabel `sales`, sehingga `s.invoice_no` berarti kolom `invoice_no` dari tabel `sales`. ON menentukan pasangan: setiap nota ditempelkan ke pelanggan yang `customer_id`-nya sama.

Hasilnya lima baris, satu untuk setiap nota. Nama pelanggan menggantikan angka `customer_id` yang kamu lihat pada Bukti 1. Dewi tidak muncul karena belum memiliki nota.

**C2. Rincian nota dari empat tabel.** Laporan rincian membutuhkan nomor nota, nama pelanggan, nama produk, jumlah, dan harga. Data tersebut tersebar di empat tabel.

```sql
SELECT s.invoice_no, c.full_name, p.product_name,
       si.quantity, si.unit_price,
       si.quantity * si.unit_price AS subtotal
FROM sale_items AS si
INNER JOIN sales     AS s ON s.sale_id     = si.sale_id
INNER JOIN customers AS c ON c.customer_id = s.customer_id
INNER JOIN products  AS p ON p.product_id  = si.product_id
ORDER BY s.sale_id, p.product_id;
```

Query dimulai dari `sale_items` karena tabel ini menyimpan satu baris untuk setiap produk pada nota. Setiap INNER JOIN menambahkan kolom dari satu tabel lain. Hasilnya harus **8 baris**, sama dengan jumlah baris `sale_items`, dan jumlah kolom `subtotal` harus 116000. Buku Tulis tidak muncul karena belum pernah terjual.

**C3. Rekap penjualan per kategori.** JOIN dapat digabung dengan GROUP BY dari praktikum 7.

```sql
SELECT k.category_name,
       SUM(si.quantity)                 AS jumlah_terjual,
       SUM(si.quantity * si.unit_price) AS total_penjualan
FROM sale_items AS si
INNER JOIN products   AS p ON p.product_id  = si.product_id
INNER JOIN categories AS k ON k.category_id = p.category_id
GROUP BY k.category_id, k.category_name
ORDER BY total_penjualan DESC;
```

Tabel `sale_items` tidak menyimpan kategori. Kategori didapat melalui `products`, sehingga query ini melewati tiga tabel. Hasilnya tiga baris: Minuman, Roti, dan Alat Tulis. Jumlah ketiga nilai `total_penjualan` harus 116000. Rekap ini menghitung semua nota, baik DRAFT maupun FINAL.

**Bukti 2.** Simpan hasil C1, C2, dan C3. Tuliskan jumlah baris setiap hasil.

## D. LEFT JOIN

**D1. Semua pelanggan dan notanya.** Jalankan query berikut.

```sql
SELECT c.customer_id, c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
ORDER BY c.customer_id, s.sale_id;
```

Hasilnya enam baris. Rani dan Bima masing-masing muncul dua kali karena memiliki dua nota. Dewi muncul satu kali dengan `sale_id` dan `status` bernilai NULL. phpMyAdmin menampilkan NULL dengan huruf miring berwarna abu-abu.

Ganti `LEFT JOIN` menjadi `INNER JOIN`, lalu jalankan lagi. Hasilnya menjadi lima baris dan Dewi hilang. Bandingkan kedua hasil dengan Gambar 1.

**D2. Mencari baris tanpa pasangan.** Gunakan LEFT JOIN, lalu ambil baris yang kolom tabel kanannya bernilai NULL.

```sql
SELECT c.customer_id, c.full_name
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
WHERE s.sale_id IS NULL;

SELECT p.product_id, p.sku, p.product_name
FROM products AS p
LEFT JOIN sale_items AS si ON si.product_id = p.product_id
WHERE si.product_id IS NULL;
```

Query pertama menemukan Dewi, pelanggan yang belum pernah berbelanja. Query kedua menemukan P05 Buku Tulis, produk yang belum pernah terjual. Kolom yang diperiksa adalah kolom tabel kanan yang tidak pernah kosong pada baris asli, misalnya primary key. Jika kolom itu bernilai NULL, berarti baris tabel kiri tidak mendapat pasangan. Gunakan `IS NULL`, bukan `= NULL`, seperti pada praktikum 7.

**D3. Jumlah nota per pelanggan, termasuk nol.**

```sql
SELECT c.full_name,
       COUNT(*)         AS hitung_baris,
       COUNT(s.sale_id) AS jumlah_nota
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;
```

Perhatikan baris Dewi. `hitung_baris` bernilai 1, sedangkan `jumlah_nota` bernilai 0. `COUNT(*)` menghitung baris hasil JOIN, termasuk baris Dewi yang berisi NULL. `COUNT(s.sale_id)` melewati NULL, sehingga hanya menghitung nota yang benar-benar ada. Untuk laporan jumlah nota, gunakan `COUNT(s.sale_id)`.

**Bukti 3.** Simpan hasil D1 (LEFT JOIN dan INNER JOIN), kedua hasil D2, dan hasil D3.

## E. Uji JOIN yang keliru

Tiga uji berikut ditulis dengan sengaja keliru. Hanya uji 1 yang ditolak database. Uji 2 dan uji 3 tetap menghasilkan tabel, tetapi isinya salah. Jalankan setiap uji dalam satu kali klik Go yang terpisah.

**E1. Uji 1: kolom tanpa alias.**

```sql
SELECT s.invoice_no, p.product_name, quantity, unit_price
FROM sale_items AS si
INNER JOIN sales    AS s ON s.sale_id    = si.sale_id
INNER JOIN products AS p ON p.product_id = si.product_id;
```

Perintah ini harus ditolak dengan error 1052 yang menyebut kolom `unit_price` *is ambiguous*. Kolom `unit_price` ada di `sale_items` dan di `products`, sehingga database tidak tahu kolom mana yang dimaksud. Kolom `quantity` tidak menimbulkan error karena hanya ada di `sale_items`. Bagian tengah pesan dapat berbeda antarversi, misalnya *in field list* atau *in SELECT*.

Perbaiki dengan menulis `si.quantity` dan `si.unit_price`, lalu jalankan lagi. Hasilnya delapan baris. Harga yang dipakai adalah harga saat transaksi yang tersimpan di `sale_items`.

**E2. Uji 2: JOIN tanpa ON.**

```sql
SELECT s.sale_id, s.invoice_no, c.full_name
FROM sales AS s
INNER JOIN customers AS c
ORDER BY s.sale_id, c.customer_id;
```

Perintah ini **tidak ditolak**. phpMyAdmin menampilkan *Showing rows 0 - 19 (20 total, ...)*. Tanpa ON, setiap nota dipasangkan dengan semua pelanggan, sehingga hasilnya 5 nota × 4 pelanggan = 20 baris. Nota 601 terlihat dibeli oleh empat orang, padahal pembelinya hanya Rani.

Tambahkan `ON c.customer_id = s.customer_id`, lalu jalankan lagi. Hasilnya kembali lima baris, sama dengan C1.

**E3. Uji 3: syarat tabel kanan ditulis di WHERE.** Permintaan laporan: tampilkan semua pelanggan beserta nota DRAFT-nya. Pelanggan yang tidak memiliki nota DRAFT tetap harus muncul.

```sql
SELECT c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s ON s.customer_id = c.customer_id
WHERE s.status = 'DRAFT'
ORDER BY c.customer_id, s.sale_id;
```

Perintah ini juga **tidak ditolak**, tetapi hasilnya hanya empat baris. Nisa dan Dewi hilang. WHERE dijalankan setelah JOIN selesai, sesuai urutan logis pada praktikum 7. Baris Nisa berstatus FINAL dan baris Dewi berstatus NULL, sehingga keduanya dibuang oleh WHERE.

Pindahkan syarat status ke ON, lalu jalankan lagi.

```sql
SELECT c.full_name, s.sale_id, s.status
FROM customers AS c
LEFT JOIN sales AS s
  ON s.customer_id = c.customer_id AND s.status = 'DRAFT'
ORDER BY c.customer_id, s.sale_id;
```

Hasilnya enam baris. Syarat di ON hanya menentukan nota mana yang boleh dipasangkan. Nisa tidak memiliki nota DRAFT, sehingga Nisa dan Dewi tetap muncul dengan `sale_id` bernilai NULL.

Jalankan `P09_cek_mandiri.sql`. Semua enam baris harus bernilai OK. Butir 5 dan 6 juga menampilkan jumlah baris yang benar untuk C2 dan D1. Bandingkan dengan jumlah baris hasilmu. Jika ada baris BELUM atau CEK, ikuti kolom tindakan.

**Bukti 4.** Simpan pesan uji 1 dan hasil perbaikannya, jumlah baris uji 2 sebelum dan sesudah diperbaiki, kedua hasil uji 3, dan tangkapan layar cek mandiri.

# 7. Latihan mandiri

Latihan nomor 4 dikerjakan di lab jika langkah E sudah selesai dan semua baris `P09_cek_mandiri.sql` bernilai OK. Jika waktu di lab tidak cukup, nomor 4 boleh dikerjakan di rumah selama database latihan masih dapat diakses, atau ditulis sebagai rancangan query tanpa hasil eksekusi.

Nomor 1, 2, 3, dan 5 dijawab dalam laporan yang dikerjakan di rumah. Gunakan hasil database kamu sendiri.

1. Pada C2 dan perbaikan uji 1, harga diambil dari `si.unit_price`, bukan `p.unit_price`. Saat ini nilai keduanya sama. Kapan nilainya bisa berbeda, dan mengapa laporan penjualan harus memakai `si.unit_price`?
2. Berdasarkan hasil D1, jelaskan perbedaan INNER JOIN dan LEFT JOIN. Sebutkan jumlah baris masing-masing dan alasannya.
3. Pada D3, mengapa `COUNT(*)` untuk Dewi bernilai 1, sedangkan `COUNT(s.sale_id)` bernilai 0? Hubungkan jawabanmu dengan langkah D4 praktikum 7.
4. Tulislah query yang menampilkan **semua** produk beserta jumlah unit yang sudah terjual. Produk yang belum pernah terjual harus tampil dengan angka 0, bukan NULL. Petunjuk: gunakan LEFT JOIN dari `products` ke `sale_items`, GROUP BY, dan `COALESCE(SUM(si.quantity), 0)`. Sertakan hasilnya.
5. Uji 2 dan uji 3 tidak ditolak database, tetapi hasilnya salah. Jelaskan dari mana angka 20 pada uji 2, dan mengapa Nisa dan Dewi hilang pada uji 3. Sebutkan satu cara memeriksa bahwa hasil JOIN masuk akal.

# 8. Lembar kerja

Isi berdasarkan hasil yang kamu amati. Tabel berikut bukan kunci jawaban.

Tabel 4. Lembar pencatatan hasil praktikum.

| **Pemeriksaan** | **Hasil dan bukti kamu** |
|---|---|
| Kode praktik dan kode komputer | Tulis kode praktik dari dosen dan nomor komputer lab yang digunakan. |
| Alamat phpMyAdmin | Catat alamat yang dibuka di browser. |
| Akses lokal atau server bersama | Jelaskan apakah server berada di komputer sendiri atau dipakai melalui LAN. |
| Database dan versi | Catat `DATABASE()` dan `VERSION()`. |
| Data awal | Catat jumlah nota, jumlah pelanggan, dan nilai `customer_id` pada setiap nota sebelum langkah B. |
| Langkah B | Catat pesan phpMyAdmin untuk kedua INSERT. |
| C1 dan C2 | Catat jumlah baris setiap hasil dan jumlah kolom `subtotal` pada C2. |
| C3 | Catat `total_penjualan` setiap kategori dan jumlah ketiganya. |
| D1 | Catat jumlah baris LEFT JOIN dan INNER JOIN, serta nilai kolom `sale_id` pada baris Dewi. |
| D2 dan D3 | Catat pelanggan dan produk tanpa pasangan, serta `hitung_baris` dan `jumlah_nota` milik Dewi. |
| Uji 1 | Catat nomor error, nama kolom pada pesan, dan perbaikannya. |
| Uji 2 dan uji 3 | Catat jumlah baris sebelum dan sesudah perbaikan, serta nama pelanggan yang hilang pada uji 3. |
| Cek mandiri | Catat jumlah baris OK dari enam butir. |
| Batas rancangan | Jelaskan mengapa database mengizinkan Dewi tanpa nota dan P05 tanpa detail. Hubungkan dengan kardinalitas pada ERD praktikum 6. |

Tambahkan kendala, pemeriksaan yang dilakukan, dan tindakanmu. Jika tidak ada kendala, tuliskan satu pemeriksaan yang mencegah kesalahan.

Lembar kerja dan refleksi dikerjakan di rumah sebagai bagian dari laporan.

## Refleksi

1. Mengapa data penjualan dipecah ke beberapa tabel, padahal laporannya harus digabung lagi dengan JOIN?
2. Dalam laporan toko, kapan kamu memakai INNER JOIN dan kapan memakai LEFT JOIN?
3. Kesalahan JOIN mana yang tidak ditolak database, dan bagaimana kamu mendeteksinya?

# 9. Masalah yang sering muncul

Tabel 5. Pemeriksaan saat menemui kendala.

| **Gejala** | **Pemeriksaan dan tindakan** |
|---|---|
| Database tidak sesuai | Periksa `DATABASE()` dan nama database di halaman phpMyAdmin. Pilih alokasi yang benar sebelum menjalankan perintah. |
| No database selected (kode 1046) | Pilih database latihan pada panel kiri, atau tambahkan `USE` dengan nama database kamu di awal blok. |
| Error sintaks 1064 pada SQL yang tampak benar | SQL kemungkinan disalin dari PDF dan membawa karakter tak terlihat. Gunakan berkas `.sql` dari dosen atau ketik ulang perintahnya. |
| Table ... doesn't exist | Jalankan `P09_pulihkan_p8.sql`, lalu jalankan `P09_cek_awal.sql` lagi. |
| Duplicate entry (kode 1062) pada langkah B | Dewi atau P05 sudah tersimpan sebelumnya. Lanjutkan ke langkah C. |
| Pesan segitiga kuning *Current selection does not contain a unique column* | Pesan normal untuk hasil JOIN. Hasil tetap benar. |
| Teks pada kolom cek atau tindakan terpotong dan diakhiri ... | phpMyAdmin memotong teks panjang. Klik Extra options di atas tabel hasil, pilih Full texts, lalu klik Go. |
| Column ... is ambiguous (kode 1052) | Kolom itu ada di dua tabel. Tulis kolom bersama aliasnya, misalnya `si.unit_price`. |
| Unknown column 'sales.invoice_no' (kode 1054) | Tabel sudah diberi alias, sehingga nama aslinya tidak dapat dipakai lagi di query itu. Tulis `s.invoice_no`. |
| Hasil JOIN jauh lebih banyak dari perkiraan | ON tidak ditulis atau memasangkan kolom yang salah. Periksa setiap ON dengan daftar pasangan pada bagian 3. |
| Dewi tidak muncul pada LEFT JOIN | Ada syarat tabel kanan di WHERE, atau LEFT JOIN tertulis INNER JOIN. Pindahkan syarat ke ON, seperti pada uji 3. |

# 10. Berkas yang dikumpulkan

Gunakan template laporan praktikum yang sudah disediakan. Awali setiap berkas SQL dengan `USE` dan tuliskan nama database sesuai alokasimu.

1. Laporan P09 berisi Bukti 1 sampai 4, lembar kerja, lima jawaban mandiri, tiga refleksi, dan catatan kendala.
2. `P09_normal.sql` berisi langkah B, C1, C2, C3, D1, D2, dan D3, dengan komentar nomor langkah.
3. `P09_uji_penolakan.sql` berisi uji 1, uji 2, dan uji 3 beserta perbaikannya, dengan komentar agar setiap uji dijalankan dalam klik Go yang terpisah.

Dua berkas SQL disimpan di lokasi yang ditentukan dosen sebelum komputer lab dimatikan. Laporan dikumpulkan paling lambat pada batas waktu yang diumumkan dosen di akhir sesi.

Laporan dapat dikerjakan dalam kelompok beranggotakan 3 sampai 4 mahasiswa sesuai arahan dosen. Setiap anggota menjalankan SQL pada database miliknya sendiri, sehingga setiap anggota memiliki bukti sendiri. Setiap anggota harus dapat menjelaskan satu query JOIN empat tabel dan perbedaan INNER JOIN dengan LEFT JOIN.

# 11. Pemeriksaan sebelum mengumpulkan

- ☐ Dewi dan P05 tersimpan, dan keduanya tidak memiliki nota.
- ☐ Hasil C2 delapan baris dengan jumlah subtotal 116000.
- ☐ Hasil C3 tiga kategori dengan jumlah total 116000.
- ☐ Hasil D1 enam baris dengan LEFT JOIN dan lima baris dengan INNER JOIN.
- ☐ Uji 1 ditolak dengan error 1052, dan uji 2 serta uji 3 sudah diperbaiki.
- ☐ Semua enam baris `P09_cek_mandiri.sql` bernilai OK, dan tangkapan layarnya ada di Bukti 4.
- ☐ SQL normal terpisah dari uji penolakan, diawali `USE`, dan memakai database yang benar.

# 12. Glosarium

Tabel 6. Istilah yang digunakan pada praktikum 9.

| **Istilah** | **Arti dalam praktikum ini** |
|---|---|
| JOIN | Perintah untuk menggabungkan baris dari dua tabel atau lebih dalam satu hasil. |
| ON | Syarat yang menentukan baris mana yang dipasangkan, biasanya foreign key sama dengan primary key. |
| Alias tabel | Nama pendek untuk tabel di dalam satu query, misalnya `s` untuk sales. |
| INNER JOIN | JOIN yang hanya menampilkan baris yang mendapat pasangan di kedua tabel. |
| LEFT JOIN | JOIN yang menampilkan semua baris tabel kiri. Kolom tabel kanan diisi NULL jika tidak ada pasangan. |
| Tabel kiri | Tabel yang ditulis setelah FROM, sebelum kata LEFT JOIN. |
| Kolom ambigu | Kolom yang namanya ada di lebih dari satu tabel pada query, sehingga harus ditulis bersama aliasnya. |
| Hasil kali kartesius | Hasil JOIN tanpa syarat, yaitu setiap baris satu tabel dipasangkan dengan semua baris tabel lain. |
| COALESCE | Fungsi yang mengganti NULL dengan nilai lain, misalnya 0. |

# 13. Referensi

1. [MySQL 8.4 Reference Manual: JOIN Clause.](https://dev.mysql.com/doc/refman/8.4/en/join.html)
2. [MySQL 8.4 Reference Manual: SELECT Statement.](https://dev.mysql.com/doc/refman/8.4/en/select.html)
3. [MySQL 8.4 Reference Manual: Comparison Functions and Operators (COALESCE, IS NULL).](https://dev.mysql.com/doc/refman/8.4/en/comparison-operators.html)
4. [MySQL 8.4 Reference Manual: Aggregate Function Descriptions.](https://dev.mysql.com/doc/refman/8.4/en/aggregate-functions.html)
5. [MariaDB Documentation: JOIN Syntax.](https://mariadb.com/kb/en/join-syntax/)

Gambar 1 disusun khusus untuk kasus Toko Saku. Pesan phpMyAdmin pada modul ini diuji pada phpMyAdmin 5.2.2 dengan MariaDB 10.11.14.
