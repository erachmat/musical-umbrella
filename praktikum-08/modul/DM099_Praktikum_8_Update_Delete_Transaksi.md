**MODUL PRAKTIKUM**

**PERANCANGAN**

**BASIS DATA**

**DM099**

**PERTEMUAN PRAKTIKUM 8**

**UPDATE, DELETE, DAN TRANSAKSI**

Bahan ajar mahasiswa

Semester 3 • 4 SKS (2 teori + 2 praktikum)

Alokasi pertemuan: 100 menit

**D3 MANAJEMEN INFORMATIKA**

**UNIVERSITAS AMIKOM YOGYAKARTA**

---

**MODUL PRAKTIKUM 8**

**Update, Delete, dan Transaksi**

**Mata kuliah:** Perancangan Basis Data (DM099).

**Program studi:** D3 Manajemen Informatika, Universitas AMIKOM Yogyakarta.

Pertemuan 8 | Alokasi waktu 100 menit

**Lingkungan:** Windows, XAMPP yang tersedia di laboratorium, dan phpMyAdmin.

# 1. Tujuan praktikum

Pada akhir praktikum, mahasiswa mampu:

1. Mengubah data dengan UPDATE memakai pola aman: periksa dengan SELECT, ubah, lalu periksa lagi.
2. Menyelesaikan penjualan DRAFT menjadi FINAL sekaligus mengurangi stok dalam satu transaksi.
3. Membatalkan perubahan dengan ROLLBACK dan menjelaskan kapan perubahan menjadi permanen.
4. Menghapus data dengan DELETE sesuai urutan tabel anak dan tabel induk.
5. Menjelaskan aturan `ON UPDATE CASCADE` dan `RESTRICT` dari hasil uji yang ditolak.

Pada praktikum 6 dan 7, semua penjualan masih berstatus DRAFT dan stok belum pernah berubah. Pada praktikum ini kamu menyelesaikan satu penjualan, mencoba membatalkan penjualan lain, dan menguji aturan foreign key yang dipasang sejak praktikum 4.

# 2. Peralatan dan persiapan

Gunakan komputer Windows dengan XAMPP dan phpMyAdmin yang disediakan laboratorium. Jangan mengubah akun atau konfigurasi server.

Gunakan database latihanmu sendiri, yaitu database yang sama dengan praktikum 7. Contoh sebelumnya memakai `pbd_latihan_p01`. Sesuaikan nama database pada setiap skrip dengan alokasimu.

Pastikan data praktikum 7 tersedia: penjualan 601 sampai 605 berstatus DRAFT, delapan detail dengan total nilai 116000, dan stok P01 sampai P04 sebesar 20, 15, 30, dan 10.

Dosen membagikan tiga berkas SQL pendukung. Ganti nama database pada baris `USE` di bagian atas setiap berkas sebelum menjalankannya.

Tabel 1. Berkas SQL pendukung.

| **Berkas** | **Kapan dijalankan** |
|---|---|
| `P08_cek_awal.sql` | Saat masuk lab, sambil menunggu absensi. Berisi pemeriksaan langkah A. |
| `P08_pulihkan_p7.sql` | Hanya jika cek awal menunjukkan tabel atau data praktikum 2 sampai 7 belum lengkap. |
| `P08_cek_mandiri.sql` | Setelah langkah E, untuk memeriksa hasil sendiri sebelum menyimpan. |

Jalankan berkas dengan membuka tab SQL di phpMyAdmin, menempelkan seluruh isi berkas, lalu klik **Go**. Jangan menyalin perintah dari PDF jika berkas SQL tersedia. Salinan dari PDF dapat membawa karakter tak terlihat yang menyebabkan error sintaks 1064.

# 3. Aturan yang diterapkan

Tabel 2. Aturan perubahan data pada praktikum 8.

| **Bagian** | **Aturan latihan** |
|---|---|
| UPDATE dan DELETE | Selalu memakai WHERE dengan primary key. Jalankan SELECT dengan WHERE yang sama sebelum mengubah data. |
| Finalisasi | Nota yang menjadi FINAL mengurangi stok sesuai jumlah pada detailnya. Status dan stok berubah dalam satu transaksi. |
| Pengaman | Stok hanya dikurangi jika nota masih DRAFT, sehingga finalisasi yang tidak sengaja dijalankan dua kali tidak mengurangi stok lagi. |
| Penghapusan | Detail (tabel anak) dihapus sebelum nota (tabel induk). |
| Foreign key | `products` memakai `ON UPDATE CASCADE` dan `ON DELETE RESTRICT` dari praktikum 4. Tabel lain memakai RESTRICT. |

## Transaksi di phpMyAdmin

Transaksi adalah sekelompok perintah yang tersimpan bersama atau batal bersama. Transaksi diawali `START TRANSACTION` dan diakhiri `COMMIT` (simpan) atau `ROLLBACK` (batalkan). Sebelum `COMMIT`, perubahan belum permanen.

phpMyAdmin membuka koneksi baru setiap kali kamu mengklik **Go**, dan menutupnya setelah eksekusi selesai. Transaksi yang belum di-COMMIT saat koneksi ditutup akan dibatalkan. Karena itu, **seluruh transaksi harus ditempel dan dijalankan dalam satu kali klik Go**, dari `START TRANSACTION` sampai `COMMIT` atau `ROLLBACK`. Jika kamu menjalankan `START TRANSACTION` dan `UPDATE` pada satu klik Go, lalu `COMMIT` pada klik berikutnya, perubahan tersebut sudah hilang.

![Tiga jalur transaksi: COMMIT, ROLLBACK, dan error di tengah transaksi](gambar/gambar-1-transaksi.png)

*Gambar 1. Tiga jalur transaksi pada praktikum ini. Perubahan hanya permanen jika COMMIT benar-benar dijalankan.*

# 4. Pembagian waktu

Tabel 3. Kegiatan praktikum selama 100 menit (contoh untuk kelas pukul 07.00).

| **Waktu** | **Jam** | **Kegiatan** | **Hasil yang dituju** |
|---|---|---|---|
| 0–15 menit | 07.00–07.15 | Absensi. Jalankan `P08_cek_awal.sql` (langkah A). | Status nota dan stok awal tercatat. Bukti 1 selesai. |
| 15–20 menit | 07.15–07.20 | Dosen menjelaskan transaksi dan aturan satu kali klik Go (Gambar 1). | Arti COMMIT dan ROLLBACK dipahami. |
| 20–30 menit | 07.20–07.30 | Langkah B: demo dosen 2 menit, lalu praktik 8 menit. | Email Bima terisi. |
| 30–50 menit | 07.30–07.50 | Langkah C: demo dosen 5 menit, lalu praktik 15 menit. | Nota 603 FINAL, latihan ROLLBACK selesai. Bukti 2 tersimpan. |
| 50–65 menit | 07.50–08.05 | Langkah D: demo dosen 3 menit, lalu praktik 12 menit. | Nota 606 terhapus dengan urutan yang benar. Bukti 3 tersimpan. |
| 65–80 menit | 08.05–08.20 | Langkah E: uji transaksi dan aturan foreign key. | Bukti 4 tersimpan. |
| 80–85 menit | 08.20–08.25 | Jalankan `P08_cek_mandiri.sql`, simpan dua berkas SQL. | Semua baris cek mandiri OK. |
| 85–90 menit | 08.25–08.30 | Waktu cadangan. Yang sudah selesai mengerjakan latihan mandiri nomor 4. | Mahasiswa yang tertinggal menyelesaikan langkah E. |
| 90–100 menit | 08.30–08.40 | Pengumuman laporan dan tugas, simpan berkas, matikan komputer, rapikan meja. | Berkas SQL tersimpan di lokasi yang ditentukan dosen. |

Latihan mandiri nomor 1, 2, 3, 5, lembar kerja, dan refleksi dikerjakan dalam laporan di rumah.

# 5. Ketentuan kerja

1. Jalankan SQL pada database yang dialokasikan. Periksa `DATABASE()` sebelum perintah yang mengubah data.
2. Setiap UPDATE dan DELETE wajib memakai WHERE dengan primary key. Jangan pernah menjalankan UPDATE atau DELETE tanpa WHERE.
3. Jalankan seluruh transaksi dalam satu kali klik Go.
4. Simpan perintah normal dalam `P08_normal.sql` dan perintah uji dalam `P08_uji_penolakan.sql`.
5. Jangan memakai DROP atau TRUNCATE. DELETE hanya dipakai untuk nota latihan 606 pada langkah D.
6. Jika stok atau status tidak sesuai, jangan memperbaikinya sendiri dengan UPDATE tambahan. Catat keadaannya dan panggil dosen.
7. Jalankan `P08_cek_mandiri.sql` sebelum memanggil dosen. Panggil dosen jika kolom tindakan memintanya.

# 6. Langkah praktikum

Blok SQL pada modul ini tidak diawali `USE`. Pilih database latihan pada panel kiri phpMyAdmin sebelum membuka tab SQL. Jika muncul error `No database selected` (kode 1046), tambahkan baris berikut di awal blok, dengan nama database kamu.

```sql
USE pbd_latihan_p01;
```

Tulis baris `USE` di awal berkas `.sql` yang kamu simpan agar berkas dapat dijalankan kembali pada pertemuan berikutnya.

## A. Periksa data praktikum 7

1. Buka phpMyAdmin, pilih database latihanmu, lalu buka tab SQL.

2. Jalankan `P08_cek_awal.sql`. Blok berikut adalah isi utama berkas tersebut.

```sql
SELECT DATABASE(), VERSION(), @@autocommit,
       @@foreign_key_checks AS fk_aktif;
SHOW TABLES;
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;
SELECT product_id, sku, category_id, stock_qty
FROM products ORDER BY product_id;
```

3. Lihat tabel hasil **STATUS**. Semua baris harus OK. Baris bernilai **INFO** berarti langkah tersebut sudah pernah kamu jalankan, misalnya email Bima sudah terisi atau nota 603 sudah FINAL. Lewati langkah yang sudah selesai. Untuk nilai lain, ikuti kolom **tindakan**.

4. Catat nilai `@@autocommit`. Nilai 1 berarti setiap perintah langsung disimpan, kecuali perintah yang berada di dalam transaksi.

5. **Bukti 1.** Simpan tangkapan layar bagian 1, STATUS, serta daftar nota dan stok awal.

## B. UPDATE dengan pola aman

Pelanggan Bima akhirnya memberikan alamat email. Ubah datanya dengan tiga perintah berikut dalam satu kali klik Go.

```sql
SELECT customer_id, full_name, email
FROM customers WHERE customer_id = 2;

UPDATE customers
SET email = 'bima@example.com'
WHERE customer_id = 2 AND email IS NULL;

SELECT customer_id, full_name, email
FROM customers ORDER BY customer_id;
```

SELECT pertama memperlihatkan baris yang akan diubah. UPDATE memakai WHERE yang sama, ditambah `email IS NULL` agar email yang sudah terisi tidak tertimpa. phpMyAdmin harus menampilkan **1 row affected**. SELECT terakhir memperlihatkan bahwa hanya baris Bima yang berubah.

Jika phpMyAdmin menampilkan **0 rows affected**, berarti WHERE tidak menemukan baris. Kemungkinan langkah ini sudah pernah dijalankan. Periksa dengan SELECT, jangan mengubah WHERE sampai perintahnya berhasil.

Perintah `UPDATE customers SET email = 'bima@example.com';` tanpa WHERE akan mengubah email **semua** pelanggan. Jangan pernah menjalankannya.

## C. Transaksi: COMMIT dan ROLLBACK

**C1. Finalisasi nota 603 dengan COMMIT.** Lihat dulu isi nota 603.

```sql
SELECT sale_id, product_id, quantity
FROM sale_items WHERE sale_id = 603;
```

Nota 603 berisi produk 3 sebanyak 6 dan produk 1 sebanyak 2. Jalankan transaksi berikut dalam **satu kali klik Go**.

```sql
START TRANSACTION;

UPDATE products SET stock_qty = stock_qty - 6
WHERE product_id = 3
  AND EXISTS (SELECT 1 FROM sales
              WHERE sale_id = 603 AND status = 'DRAFT');

UPDATE products SET stock_qty = stock_qty - 2
WHERE product_id = 1
  AND EXISTS (SELECT 1 FROM sales
              WHERE sale_id = 603 AND status = 'DRAFT');

UPDATE sales SET status = 'FINAL'
WHERE sale_id = 603 AND status = 'DRAFT';

COMMIT;
```

Syarat `EXISTS (...)` berarti "hanya jika nota 603 masih DRAFT". Stok dikurangi lebih dulu, baru status diubah. Jika transaksi ini tidak sengaja dijalankan dua kali, perintah kedua tidak menemukan nota DRAFT, sehingga stok tidak berkurang lagi.

Periksa hasilnya: nota 603 harus FINAL, stok P01 menjadi 18, dan stok P03 menjadi 24.

```sql
SELECT sale_id, status FROM sales WHERE sale_id = 603;
SELECT product_id, stock_qty FROM products
WHERE product_id IN (1, 3) ORDER BY product_id;
```

**C2. Latihan ROLLBACK pada nota 604.** Transaksi berikut mengubah nota 604, menampilkan hasilnya, lalu membatalkan semuanya. Jalankan dalam **satu kali klik Go**.

```sql
START TRANSACTION;

UPDATE products SET stock_qty = stock_qty - 3
WHERE product_id = 2
  AND EXISTS (SELECT 1 FROM sales
              WHERE sale_id = 604 AND status = 'DRAFT');

UPDATE sales SET status = 'FINAL'
WHERE sale_id = 604 AND status = 'DRAFT';

SELECT sale_id, status FROM sales WHERE sale_id = 604;
SELECT product_id, stock_qty FROM products WHERE product_id = 2;

ROLLBACK;

SELECT sale_id, status FROM sales WHERE sale_id = 604;
SELECT product_id, stock_qty FROM products WHERE product_id = 2;
```

phpMyAdmin menampilkan empat hasil. Dua hasil pertama (di dalam transaksi) menunjukkan nota 604 FINAL dan stok P02 12. Dua hasil terakhir (setelah ROLLBACK) menunjukkan nota 604 kembali DRAFT dan stok P02 kembali 15.

**Bukti 2.** Simpan hasil langkah B, hasil C1 sebelum dan sesudah COMMIT, serta keempat hasil C2. Tulis satu kalimat tentang perbedaan COMMIT dan ROLLBACK berdasarkan hasilmu.

## D. DELETE dan urutan tabel anak dan induk

**D1. Buat nota latihan 606.** Nota ini dibuat khusus untuk dihapus.

```sql
INSERT INTO sales
  (sale_id, invoice_no, customer_id, sale_at, status)
VALUES (606, 'INV-L08-006', 3, '2026-11-04 08:30:00', 'DRAFT');

INSERT INTO sale_items
  (sale_id, product_id, quantity, unit_price)
VALUES (606, 3, 1, 4000.00);
```

**D2. Uji 1: hapus nota sebelum detailnya.** Jalankan perintah berikut sendirian. phpMyAdmin menampilkan kotak konfirmasi "Do you really want to execute ...". Klik **OK** untuk melanjutkan uji.

```sql
DELETE FROM sales WHERE sale_id = 606;
```

Perintah ini harus ditolak dengan error 1451 yang menyebut `fk_sale_items_sale`. Nota 606 masih memiliki detail, dan foreign key memakai RESTRICT, sehingga induk tidak boleh dihapus selama anaknya ada.

**D3. Hapus dengan urutan yang benar.** Hapus detail lebih dulu, baru notanya, dalam satu transaksi.

```sql
START TRANSACTION;
DELETE FROM sale_items WHERE sale_id = 606;
DELETE FROM sales WHERE sale_id = 606;
COMMIT;

SELECT COUNT(*) AS nota_606 FROM sales WHERE sale_id = 606;
```

Hasil terakhir harus 0. DELETE di dalam blok transaksi tidak memunculkan kotak konfirmasi.

**Bukti 3.** Simpan pesan error uji 1 dan hasil D3.

## E. Uji transaksi dan aturan foreign key

**E1. Uji 2: salah ketik di tengah transaksi.** Kasir ingin menyelesaikan nota 604 tetapi salah mengetik jumlah 30, padahal seharusnya 3. Jalankan seluruh blok dalam **satu kali klik Go**.

```sql
START TRANSACTION;
UPDATE sales SET status = 'FINAL'
WHERE sale_id = 604 AND status = 'DRAFT';
UPDATE products SET stock_qty = stock_qty - 30
WHERE product_id = 2;
COMMIT;
```

UPDATE kedua harus ditolak dengan error 1690 karena stok tidak boleh negatif (`INT UNSIGNED`). Eksekusi berhenti pada error itu, sehingga COMMIT tidak pernah dijalankan. Saat eksekusi selesai, phpMyAdmin menutup koneksi dan perubahan status yang belum di-COMMIT ikut batal.

Buktikan pada **klik Go berikutnya**:

```sql
SELECT sale_id, status FROM sales WHERE sale_id = 604;
SELECT product_id, stock_qty FROM products WHERE product_id = 2;
```

Nota 604 harus tetap DRAFT dan stok P02 tetap 15.

**E2. Melihat ON UPDATE CASCADE.** Tabel `products` memakai `ON UPDATE CASCADE`. Ubah ID kategori 2 menjadi 20 di dalam transaksi, lihat akibatnya, lalu batalkan.

```sql
START TRANSACTION;
UPDATE categories SET category_id = 20 WHERE category_id = 2;
SELECT product_id, sku, category_id FROM products WHERE product_id = 2;
ROLLBACK;
SELECT product_id, sku, category_id FROM products WHERE product_id = 2;
```

Hasil pertama menunjukkan `category_id` produk P02 ikut berubah menjadi 20. Hasil kedua menunjukkan nilainya kembali 2 setelah ROLLBACK.

**E3. Uji 3: mengganti ID kategori 3.** Jalankan perintah berikut sendirian.

```sql
UPDATE categories SET category_id = 30 WHERE category_id = 3;
```

Perintah ini harus ditolak dengan error 1451 yang menyebut `fk_products_v2_category`. Tabel `products` mengizinkan perubahan karena memakai CASCADE, tetapi `products_v2` dari praktikum 5 memakai RESTRICT dan masih memakai kategori 3. Satu tabel anak yang menolak sudah cukup untuk menggagalkan seluruh perintah, sehingga produk P04 juga tidak berubah.

Jalankan `P08_cek_mandiri.sql`. Semua enam baris harus bernilai OK. Jika ada baris BELUM atau CEK, ikuti kolom tindakan. Panggil dosen hanya jika kolom tindakan memintanya.

**Bukti 4.** Simpan pesan uji 2 beserta hasil pemeriksaannya, kedua hasil E2, pesan uji 3, dan tangkapan layar cek mandiri.

# 7. Latihan mandiri

Latihan nomor 4 dikerjakan di lab jika langkah E sudah selesai dan semua baris `P08_cek_mandiri.sql` bernilai OK. Jika waktu di lab tidak cukup, nomor 4 boleh dikerjakan di rumah selama database latihan masih dapat diakses, atau ditulis sebagai rancangan query tanpa hasil eksekusi.

Nomor 1, 2, 3, dan 5 dijawab dalam laporan yang dikerjakan di rumah. Gunakan hasil database kamu sendiri.

1. Mengapa langkah B dimulai dengan SELECT sebelum UPDATE? Apa yang terjadi jika WHERE lupa ditulis?
2. Pada C1, apa fungsi syarat `EXISTS (... status = 'DRAFT')`? Apa yang terjadi pada stok jika C1 dijalankan dua kali tanpa syarat itu?
3. Mengapa D3 menghapus `sale_items` lebih dulu daripada `sales`? Hubungkan jawabanmu dengan pesan uji 1.
4. Tulislah transaksi untuk menyelesaikan nota 605 (produk 4 sebanyak 10 dan produk 1 sebanyak 1). Akhiri dengan **ROLLBACK**, bukan COMMIT. Tampilkan status dan stok di dalam transaksi dan setelah ROLLBACK. Sertakan hasilnya.
5. Pada uji 3, `products` memakai ON UPDATE CASCADE tetapi perintah tetap ditolak. Jelaskan alasannya, dan sebutkan perubahan rancangan yang diperlukan agar ID kategori 3 dapat diganti.

# 8. Lembar kerja

Isi berdasarkan hasil yang kamu amati. Tabel berikut bukan kunci jawaban.

Tabel 4. Lembar pencatatan hasil praktikum.

| **Pemeriksaan** | **Hasil dan bukti kamu** |
|---|---|
| Kode praktik dan kode komputer | Tulis kode praktik dari dosen dan nomor komputer lab yang digunakan. |
| Alamat phpMyAdmin | Catat alamat yang dibuka di browser. |
| Akses lokal atau server bersama | Jelaskan apakah server berada di komputer sendiri atau dipakai melalui LAN. |
| Database dan versi | Catat `DATABASE()`, `VERSION()`, dan nilai `@@autocommit`. |
| Data awal | Catat status nota 601 sampai 605 dan stok P01 sampai P04 sebelum langkah B. |
| UPDATE langkah B | Catat jumlah baris yang berubah dan email Bima setelah UPDATE. |
| Transaksi C1 | Catat stok P01 dan P03 sebelum dan sesudah COMMIT. |
| Transaksi C2 | Catat status 604 dan stok P02 di dalam transaksi dan setelah ROLLBACK. |
| DELETE langkah D | Catat pesan uji 1 dan hasil D3. |
| Uji 2 | Catat pesan error dan hasil pemeriksaan pada klik Go berikutnya. |
| CASCADE dan uji 3 | Catat `category_id` P02 pada E2, serta pesan dan nama constraint pada uji 3. |
| Cek mandiri | Catat jumlah baris OK dari enam butir. |
| Batas rancangan | Jelaskan aturan usaha yang dijaga oleh query (syarat EXISTS), bukan oleh constraint. |

Tambahkan kendala, pemeriksaan yang dilakukan, dan tindakanmu. Jika tidak ada kendala, tuliskan satu pemeriksaan yang mencegah kesalahan.

Lembar kerja dan refleksi dikerjakan di rumah sebagai bagian dari laporan.

## Refleksi

1. Mengapa transaksi harus dijalankan dalam satu kali klik Go di phpMyAdmin?
2. Kapan ROLLBACK lebih aman daripada memperbaiki data dengan UPDATE kedua?
3. Aturan usaha apa pada latihan ini yang belum dijaga oleh constraint database?

# 9. Masalah yang sering muncul

Tabel 5. Pemeriksaan saat menemui kendala.

| **Gejala** | **Pemeriksaan dan tindakan** |
|---|---|
| Database tidak sesuai | Periksa `DATABASE()` dan nama database di halaman phpMyAdmin. Pilih alokasi yang benar sebelum menjalankan perintah. |
| No database selected (kode 1046) | Pilih database latihan pada panel kiri, atau tambahkan `USE` dengan nama database kamu di awal blok. |
| Error sintaks 1064 pada SQL yang tampak benar | SQL kemungkinan disalin dari PDF dan membawa karakter tak terlihat. Gunakan berkas `.sql` dari dosen atau ketik ulang perintahnya. |
| Table ... doesn't exist | Jalankan `P08_pulihkan_p7.sql`, lalu jalankan `P08_cek_awal.sql` lagi. |
| UPDATE menampilkan 0 rows affected | WHERE tidak menemukan baris, atau langkah itu sudah pernah dijalankan. Periksa dengan SELECT memakai WHERE yang sama. |
| Kotak konfirmasi "Do you really want to execute" | Muncul untuk DELETE yang dijalankan sendirian. Klik OK hanya jika perintahnya memang diminta modul. |
| Error 1451 saat DELETE | Masih ada baris anak. Hapus detail lebih dulu, seperti pada D3. |
| Error 1690 (value is out of range) | Hasil pengurangan stok menjadi negatif. Periksa angka jumlah pada perintah. |
| Perubahan hilang padahal sudah COMMIT | Transaksi dipecah ke dua kali klik Go. Jalankan ulang dari START TRANSACTION sampai COMMIT dalam satu kali klik. |
| Stok berkurang dua kali atau nota 604 menjadi FINAL | Jangan memperbaiki sendiri. Catat stok dan status, lalu panggil dosen. |
| `category_id` P02 menjadi 20 | ROLLBACK pada E2 tidak ikut dijalankan. Panggil dosen. |

# 10. Berkas yang dikumpulkan

Gunakan template laporan praktikum yang sudah disediakan. Awali setiap berkas SQL dengan `USE` dan tuliskan nama database sesuai alokasimu.

1. Laporan P08 berisi Bukti 1 sampai 4, lembar kerja, lima jawaban mandiri, tiga refleksi, dan catatan kendala.
2. `P08_normal.sql` berisi langkah B, C1, C2, D1, D3, dan E2, dengan komentar nomor langkah.
3. `P08_uji_penolakan.sql` berisi uji 1, uji 2, dan uji 3, dengan komentar agar setiap uji dijalankan dalam klik Go yang terpisah.

Dua berkas SQL disimpan di lokasi yang ditentukan dosen sebelum komputer lab dimatikan. Laporan dikumpulkan paling lambat pada batas waktu yang diumumkan dosen di akhir sesi.

Laporan dapat dikerjakan dalam kelompok beranggotakan 3 sampai 4 mahasiswa sesuai arahan dosen. Setiap anggota menjalankan SQL pada database miliknya sendiri, sehingga setiap anggota memiliki bukti sendiri. Setiap anggota harus dapat menjelaskan satu transaksi dan alasan urutan DELETE.

# 11. Pemeriksaan sebelum mengumpulkan

- ☐ Email Bima terisi dan email pelanggan lain tidak berubah.
- ☐ Nota 603 FINAL dengan stok P01 18 dan P03 24.
- ☐ Nota 604 tetap DRAFT dan stok P02 tetap 15 setelah C2 dan uji 2.
- ☐ Nota 606 dan detailnya sudah terhapus.
- ☐ Ketiga uji ditolak dengan error yang sesuai, dan pesannya sudah dicatat.
- ☐ Semua enam baris `P08_cek_mandiri.sql` bernilai OK, dan tangkapan layarnya ada di Bukti 4.
- ☐ SQL normal terpisah dari uji penolakan, diawali `USE`, dan memakai database yang benar.

# 12. Glosarium

Tabel 6. Istilah yang digunakan pada praktikum 8.

| **Istilah** | **Arti dalam praktikum ini** |
|---|---|
| UPDATE | Perintah untuk mengubah nilai pada baris yang sudah ada. |
| DELETE | Perintah untuk menghapus baris. |
| Transaksi | Sekelompok perintah yang tersimpan bersama atau batal bersama. |
| COMMIT | Perintah yang membuat perubahan di dalam transaksi menjadi permanen. |
| ROLLBACK | Perintah yang membatalkan semua perubahan di dalam transaksi. |
| Autocommit | Mode bawaan yang langsung menyimpan setiap perintah di luar transaksi. |
| Rows affected | Jumlah baris yang berubah akibat UPDATE atau DELETE. |
| ON UPDATE CASCADE | Aturan foreign key yang meneruskan perubahan kunci induk ke baris anak. |
| RESTRICT | Aturan foreign key yang menolak perubahan atau penghapusan induk selama baris anak masih ada. |

# 13. Referensi

1. [MySQL 8.4 Reference Manual: UPDATE Statement.](https://dev.mysql.com/doc/refman/8.4/en/update.html)
2. [MySQL 8.4 Reference Manual: DELETE Statement.](https://dev.mysql.com/doc/refman/8.4/en/delete.html)
3. [MySQL 8.4 Reference Manual: START TRANSACTION, COMMIT, and ROLLBACK Statements.](https://dev.mysql.com/doc/refman/8.4/en/commit.html)
4. [MySQL 8.4 Reference Manual: FOREIGN KEY Constraints.](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html)
5. [MariaDB Documentation: START TRANSACTION.](https://mariadb.com/kb/en/start-transaction/)

Gambar 1 disusun khusus untuk kasus Toko Saku sebagai ilustrasi pembelajaran. Perilaku transaksi dan kotak konfirmasi pada modul ini diuji pada phpMyAdmin 5.2.2 dengan MariaDB 10.11.14. Bukti laporan berasal dari hasil database kamu sendiri.
