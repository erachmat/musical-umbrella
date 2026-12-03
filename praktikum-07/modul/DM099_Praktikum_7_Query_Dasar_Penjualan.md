**MODUL PRAKTIKUM**

**PERANCANGAN**

**BASIS DATA**

**DM099**

**PERTEMUAN PRAKTIKUM 7**

**QUERY DASAR PADA DATA PENJUALAN**

Bahan ajar mahasiswa

Semester 3 • 4 SKS (2 teori + 2 praktikum)

Alokasi pertemuan: 100 menit

**D3 MANAJEMEN INFORMATIKA**

**UNIVERSITAS AMIKOM YOGYAKARTA**

---

**MODUL PRAKTIKUM 7**

**Query Dasar pada Data Penjualan**

**Mata kuliah:** Perancangan Basis Data (DM099).

**Program studi:** D3 Manajemen Informatika, Universitas AMIKOM Yogyakarta.

Pertemuan 7 | Alokasi waktu 100 menit

**Lingkungan:** Windows, XAMPP yang tersedia di laboratorium, dan phpMyAdmin.

# 1. Tujuan praktikum

Pada akhir praktikum, mahasiswa mampu:

1. Menulis SELECT dengan daftar kolom, alias, dan ekspresi perhitungan.
2. Menyaring baris dengan WHERE memakai operator perbandingan, `BETWEEN`, `LIKE`, dan `IS NULL`.
3. Mengurutkan dan membatasi hasil dengan `ORDER BY` dan `LIMIT`.
4. Menghitung nilai ringkas dengan `COUNT`, `SUM`, dan `AVG`, lalu mengelompokkannya dengan `GROUP BY` dan `HAVING`.
5. Menjelaskan mengapa MariaDB dan MySQL dapat berbeda dalam menolak query dengan kolom yang tidak dikelompokkan.

Kamu memakai tabel `sales` dan `sale_items` dari praktikum 6, lalu menambah tiga penjualan latihan (603 sampai 605). Semua query pada praktikum ini membaca satu tabel saja. JOIN dibahas pada pertemuan 9.

# 2. Peralatan dan persiapan

Gunakan komputer Windows dengan XAMPP dan phpMyAdmin yang disediakan laboratorium. Jangan mengubah akun atau konfigurasi server.

Gunakan database latihanmu sendiri, yaitu database yang sama dengan praktikum 5 dan 6. Contoh sebelumnya memakai `pbd_latihan_p01`. Sesuaikan nama database pada setiap skrip dengan alokasimu.

Pastikan data praktikum 6 tersedia: penjualan 601 dan 602, serta tiga detail. Data awal tetap 3 kategori, 4 produk, 3 pelanggan, 2 produk pada `products_v2`, dan 2 penjualan.

Dosen membagikan tiga berkas SQL pendukung. Ganti nama database pada baris `USE` di bagian atas setiap berkas sebelum menjalankannya.

Tabel 1. Berkas SQL pendukung.

| **Berkas** | **Kapan dijalankan** |
|---|---|
| `P07_cek_awal.sql` | Saat masuk lab, sambil menunggu absensi. Berisi pemeriksaan langkah A. |
| `P07_pulihkan_p6.sql` | Hanya jika cek awal menunjukkan tabel atau data praktikum 2 sampai 6 belum lengkap. |
| `P07_cek_mandiri.sql` | Setelah langkah E, untuk memeriksa hasil sendiri sebelum menyimpan. |

Jalankan berkas dengan membuka tab SQL di phpMyAdmin, menempelkan seluruh isi berkas, lalu klik **Go**. Jangan menyalin perintah dari PDF jika berkas SQL tersedia. Salinan dari PDF dapat membawa karakter tak terlihat yang menyebabkan error sintaks 1064.

# 3. Aturan rancangan yang diterapkan

Tabel 2. Aturan query pada praktikum 7.

| **Bagian** | **Aturan latihan** |
|---|---|
| Sumber data | Hanya tabel `sales` dan `sale_items`. Tidak ada JOIN. |
| Penyaringan | `WHERE` memilih baris sebelum baris dikelompokkan. |
| Agregasi | Fungsi agregat dipakai bersama `GROUP BY`. Kolom yang dipilih harus termasuk `GROUP BY` atau berupa fungsi agregat. |
| Data latihan | Penjualan 603 sampai 605 ditambahkan pada langkah B. Tidak ada data lama yang diubah. |
| Status | Semua penjualan berstatus DRAFT. Stok tidak diperbarui. |

Tanggal pada data latihan ditulis tetap, bukan `CURRENT_TIMESTAMP`, agar setiap komputer menghasilkan hasil yang sama.

Jika tabel atau data sudah ada, periksa isinya terlebih dahulu. Jangan menghapus data untuk mengulang latihan.

## Urutan pembacaan query

Query SQL ditulis dengan urutan SELECT, FROM, WHERE, GROUP BY, HAVING, dan ORDER BY, tetapi DBMS memprosesnya dalam urutan yang berbeda. Urutan berikut membantu menjelaskan hasil query:

1. `FROM` menentukan tabel sumber.
2. `WHERE` menyaring baris satu per satu.
3. `GROUP BY` mengelompokkan baris yang tersisa.
4. `HAVING` menyaring kelompok hasil agregat.
5. `SELECT` menghitung kolom dan alias yang ditampilkan.
6. `ORDER BY` mengurutkan hasil.
7. `LIMIT` membatasi jumlah baris yang ditampilkan.

Karena urutannya seperti ini, alias yang dibuat di `SELECT` belum dapat dipakai pada `WHERE`, tetapi sudah dapat dipakai pada `HAVING` dan `ORDER BY`.

# 4. Pembagian waktu

Tabel 3. Kegiatan praktikum selama 100 menit (contoh untuk kelas pukul 07.00).

| **Waktu** | **Jam** | **Kegiatan** | **Hasil yang dituju** |
|---|---|---|---|
| 0–15 menit | 07.00–07.15 | Absensi. Jalankan `P07_cek_awal.sql` (langkah A). | Data praktikum 6 tercatat. Bukti 1 selesai. |
| 15–20 menit | 07.15–07.20 | Dosen menjelaskan urutan pemrosesan query dan gambar GROUP BY. | Hubungan antara WHERE, GROUP BY, dan HAVING dipahami. |
| 20–35 menit | 07.20–07.35 | Langkah B: demo dosen 3 menit, lalu praktik 12 menit. | Penjualan 603 sampai 605 tersimpan. |
| 35–50 menit | 07.35–07.50 | Langkah C: SELECT, WHERE, ORDER BY, dan LIMIT. | Bukti 2 tersimpan. |
| 50–65 menit | 07.50–08.05 | Langkah D: agregat, GROUP BY, dan HAVING. | Bukti 3 tersimpan. |
| 65–75 menit | 08.05–08.15 | Langkah E: uji ONLY_FULL_GROUP_BY dan perbaikannya. | Bukti 4 tersimpan. |
| 75–85 menit | 08.15–08.25 | Jalankan `P07_cek_mandiri.sql`, simpan dua berkas SQL. | Semua baris cek mandiri OK. |
| 85–90 menit | 08.25–08.30 | Waktu cadangan. Yang sudah selesai mengerjakan latihan mandiri nomor 4. | Mahasiswa yang tertinggal menyelesaikan langkah E. |
| 90–100 menit | 08.30–08.40 | Pengumuman laporan dan tugas, simpan berkas, matikan komputer, rapikan meja. | Berkas SQL tersimpan di lokasi yang ditentukan dosen. |

Latihan mandiri nomor 1, 2, 3, 5, lembar kerja, dan refleksi dikerjakan dalam laporan di rumah.

# 5. Ketentuan kerja

1. Jalankan SQL pada database yang dialokasikan. Periksa `DATABASE()` sebelum perintah yang mengubah data.
2. Simpan perintah normal dalam `P07_normal.sql` dan perintah uji dalam `P07_uji_penolakan.sql`.
3. Jalankan perintah uji satu per satu agar pesan dapat dikaitkan dengan penyebabnya.
4. Gunakan data sintetis. Tangkapan layar harus memperlihatkan bukti yang relevan tanpa kata sandi atau data pribadi.
5. Jangan memakai DROP, TRUNCATE, atau DELETE untuk mengulang latihan.
6. Perintah `SET SESSION` pada langkah E hanya memengaruhi sesi phpMyAdmin kamu. Perintah ini tidak mengubah konfigurasi server. Jika akun tidak diizinkan menjalankannya, lewati uji 2 dan catat pesannya.
7. Jalankan `P07_cek_mandiri.sql` sebelum memanggil dosen. Panggil dosen jika kolom tindakan memintanya.

# 6. Langkah praktikum

Blok SQL pada modul ini tidak diawali `USE`. Pilih database latihan pada panel kiri phpMyAdmin sebelum membuka tab SQL. Jika muncul error `No database selected` (kode 1046), tambahkan baris berikut di awal blok, dengan nama database kamu.

```sql
USE pbd_latihan_p01;
```

Tulis baris `USE` di awal berkas `.sql` yang kamu simpan agar berkas dapat dijalankan kembali pada pertemuan berikutnya.

## A. Periksa data praktikum 6

1. Buka phpMyAdmin, pilih database latihanmu, lalu buka tab SQL.

2. Jalankan `P07_cek_awal.sql`. Blok berikut adalah isi utama berkas tersebut.

```sql
SELECT DATABASE(), VERSION(), @@sql_mode,
       @@foreign_key_checks AS fk_aktif;
SHOW TABLES;
SELECT sale_id, invoice_no, customer_id, status
FROM sales ORDER BY sale_id;
SELECT sale_id, product_id, quantity, unit_price
FROM sale_items ORDER BY sale_id, product_id;
```

3. Lihat tabel hasil **STATUS**. Semua baris harus OK. Baris penjualan latihan bernilai **INFO** jika 603 sampai 605 sudah pernah ditambahkan. Dalam keadaan itu, lewati langkah B dan lanjutkan ke langkah C. Untuk nilai lain, ikuti kolom **tindakan**.

4. Catat `versi_server` dan `mode_sql` pada lembar kerja. Nilai `mode_sql` pada MariaDB biasanya tidak menyertakan ONLY_FULL_GROUP_BY. Nilai ini penting untuk uji di langkah E.

5. **Bukti 1.** Simpan tangkapan layar bagian 1 dan STATUS. Pastikan nama database dan hasil `SHOW TABLES` terlihat.

## B. Tambahkan penjualan latihan 603 sampai 605

Penjualan 603 sampai 605 memberi data yang cukup untuk latihan agregat. Setiap penjualan memiliki pelanggan yang tercatat dan setiap produk muncul paling banyak sekali dalam satu penjualan.

```sql
INSERT INTO sales
  (sale_id, invoice_no, customer_id, sale_at, status)
VALUES
  (603, 'INV-L07-003', 3, '2026-11-02 09:15:00', 'DRAFT'),
  (604, 'INV-L07-004', 1, '2026-11-02 10:40:00', 'DRAFT'),
  (605, 'INV-L07-005', 2, '2026-11-03 13:05:00', 'DRAFT');

INSERT INTO sale_items
  (sale_id, product_id, quantity, unit_price)
VALUES
  (603, 3, 6, 4000.00),
  (603, 1, 2, 5000.00),
  (604, 2, 3, 8000.00),
  (605, 4, 10, 3000.00),
  (605, 1, 1, 5000.00);
```

Masukkan `sales` sebelum `sale_items`. Setiap INSERT merupakan perintah terpisah. Jika INSERT detail gagal, baris penjualan dapat tetap tersimpan. Periksa keadaannya dengan SELECT sebelum mengulang.

Setelah kedua INSERT, jumlah baris `sale_items` harus 8. Jumlah `sales` harus 5. Jika hasilnya berbeda, ikuti kolom tindakan pada `P07_cek_mandiri.sql`.

**Bukti 2 (bagian pertama).** Simpan pesan kedua INSERT dan hasil `SELECT COUNT(*)` untuk setiap tabel.

## C. SELECT dasar, WHERE, ORDER BY, dan LIMIT

Jalankan setiap query berikut satu per satu. Baca hasil setiap query sebelum menjalankan query berikutnya.

**C1. Memilih kolom dan menyaring dengan LIKE.** Hasilnya harus berisi tiga penjualan latihan.

```sql
SELECT invoice_no, customer_id, status
FROM sales
WHERE invoice_no LIKE 'INV-L07-%'
ORDER BY invoice_no;
```

Tanda `%` pada `LIKE` berarti sembarang teks. Pola `'INV-L07-%'` cocok dengan semua nomor yang diawali `INV-L07-`.

**C2. Ekspresi, BETWEEN, dan urutan dua kolom.** Hasilnya harus berisi empat baris. Subtotal dihitung dari `quantity * unit_price` pada setiap baris detail.

```sql
SELECT sale_id, product_id, quantity, unit_price,
       quantity * unit_price AS subtotal
FROM sale_items
WHERE quantity >= 2
  AND unit_price BETWEEN 4000.00 AND 8000.00
ORDER BY subtotal DESC, sale_id, product_id;
```

Perhatikan urutan `ORDER BY`. Subtotal yang sama dapat muncul dua kali. Karena itu, `sale_id` dan `product_id` ditulis setelahnya agar urutan selalu sama.

**C3. Memeriksa NULL.** Pelanggan Bima belum memiliki email, sehingga nilainya NULL. Jalankan dua query berikut dan bandingkan hasilnya.

```sql
SELECT full_name FROM customers WHERE email IS NULL;
SELECT full_name FROM customers WHERE email = NULL;
```

Query pertama harus menampilkan satu baris. Query kedua tidak menampilkan baris. Tanda `=` tidak pernah bernilai benar untuk NULL. Gunakan `IS NULL` atau `IS NOT NULL`.

**C4. Membatasi hasil dengan LIMIT.** Hasilnya harus berisi tiga baris, yaitu tiga detail dengan subtotal tertinggi.

```sql
SELECT sale_id, product_id,
       quantity * unit_price AS subtotal
FROM sale_items
ORDER BY subtotal DESC, sale_id, product_id
LIMIT 3;
```

`LIMIT` harus selalu dipasangkan dengan `ORDER BY`. Tanpa `ORDER BY`, tiga baris yang dipilih tidak dijamin sama di setiap eksekusi.

**Bukti 2 (bagian kedua).** Simpan hasil C1 sampai C4. Untuk C3, tulis kalimat satu baris yang menjelaskan mengapa `= NULL` tidak menampilkan baris.

## D. Agregat, GROUP BY, dan HAVING

Fungsi agregat menghitung satu nilai dari sekumpulan baris. Pada langkah ini, setiap query menghasilkan ringkasan dari baris detail.

![Delapan baris detail sale_items dikelompokkan menjadi lima nota](gambar/gambar-1-group-by.png)

*Gambar 1. `GROUP BY sale_id` mengelompokkan delapan baris detail menjadi lima nota. Setiap kelompok dihitung satu nilai total.*

**D1. Agregat tanpa GROUP BY.** Seluruh baris menjadi satu kelompok. Hasilnya harus berisi delapan item, total qty 26, total nilai 116000.00, dan rata-rata harga 5375.00.

```sql
SELECT COUNT(*) AS jumlah_item,
       SUM(quantity) AS total_qty,
       SUM(quantity * unit_price) AS total_nilai,
       ROUND(AVG(unit_price), 2) AS rata_harga
FROM sale_items;
```

`ROUND(..., 2)` membatasi tampilan rata-rata hingga dua angka di belakang koma. Tanpa `ROUND`, MariaDB dapat menampilkan banyak angka desimal.

**D2. GROUP BY dan HAVING.** Baris detail dikelompokkan menurut penjualan. `HAVING` menyaring kelompok setelah agregat dihitung. Hasilnya harus berisi tiga nota: 605, 603, dan 604.

```sql
SELECT sale_id,
       COUNT(*) AS jumlah_produk,
       SUM(quantity * unit_price) AS total_bayar
FROM sale_items
GROUP BY sale_id
HAVING total_bayar > 20000
ORDER BY total_bayar DESC;
```

Nota 601 dan 602 tidak tampil karena totalnya di bawah 20000. Alias `total_bayar` boleh dipakai pada `HAVING` karena `HAVING` dijalankan setelah `SELECT` menghitung alias tersebut.

**D3. GROUP BY pada produk.** Hasilnya harus berisi empat baris. Produk 4 memiliki total qty 10. Produk 1 dan 3 sama-sama memiliki total 6, sehingga urutan kedua produk itu ditentukan oleh `product_id`.

```sql
SELECT product_id,
       SUM(quantity) AS total_qty,
       COUNT(*) AS jumlah_nota
FROM sale_items
GROUP BY product_id
ORDER BY total_qty DESC, product_id;
```

**D4. Perbedaan COUNT(*) dan COUNT(kolom).** Jalankan query berikut pada tabel `customers`.

```sql
SELECT COUNT(*) AS semua,
       COUNT(email) AS ber_email
FROM customers;
```

`COUNT(*)` menghitung semua baris. `COUNT(email)` hanya menghitung baris yang emailnya tidak NULL.

**Bukti 3.** Simpan hasil D1 sampai D4. Tulis satu kalimat untuk menjelaskan mengapa hasil `COUNT(*)` dan `COUNT(email)` berbeda.

## E. Uji ONLY_FULL_GROUP_BY

Pada langkah ini kamu menguji query yang salah. Jalankan setiap blok secara terpisah dan catat pesan yang muncul. Salinan lengkap ada di `P07_uji_penolakan.sql`.

**Uji 1. Mode SQL bawaan.** Query berikut mencampur `sale_id` (dikelompokkan) dengan `product_id` (tidak dikelompokkan dan tidak diagregasi).

```sql
SELECT sale_id, product_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id;
```

Pada MariaDB, query ini dapat berjalan. Nilai `product_id` yang muncul pada setiap nota tidak dijamin dan tidak boleh dipakai. Catat nilai yang tampil, lalu tanyakan kepada dirimu sendiri: dari detail mana nilai itu diambil?

**Uji 2. Aktifkan ONLY_FULL_GROUP_BY untuk sesi ini.** Jalankan perintah berikut, lalu ulangi query uji 1.

```sql
SET SESSION sql_mode = CONCAT(@@sql_mode, ',ONLY_FULL_GROUP_BY');

SELECT sale_id, product_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id;
```

Pada MySQL 8 dengan mode bawaan, query ini langsung ditolak. Pesan yang benar adalah error 1055 yang menyebut `product_id`. Catat nomor error, nama kolom, dan kalimat pesannya.

**Perbaikan.** Hanya kolom yang ada di `GROUP BY` atau berupa fungsi agregat yang boleh dipilih.

```sql
SELECT sale_id, SUM(quantity) AS total_qty
FROM sale_items
GROUP BY sale_id
ORDER BY sale_id;
```

Hasilnya harus berisi lima baris: 601 (3), 602 (1), 603 (8), 604 (3), dan 605 (11).

Setelah uji selesai, tutup tab SQL lalu buka lagi. Dengan cara ini mode SQL sesi kembali ke pengaturan awal sebelum query berikutnya dijalankan.

Jalankan `P07_cek_mandiri.sql`. Semua tujuh baris harus bernilai OK. Jika ada baris BELUM, kerjakan langkah yang disebut pada kolom tindakan. Panggil dosen hanya jika kolom tindakan memintanya. Tangkapan layar hasil cek mandiri melengkapi Bukti 4.

**Bukti 4.** Simpan hasil uji 1 dan uji 2 beserta pesannya, hasil perbaikan, dan tangkapan layar cek mandiri.

# 7. Latihan mandiri

Latihan nomor 4 dikerjakan di lab jika langkah E sudah selesai dan semua baris `P07_cek_mandiri.sql` bernilai OK. Jika waktu di lab tidak cukup, nomor 4 boleh dikerjakan di rumah selama database latihan masih dapat diakses, atau ditulis sebagai rancangan query tanpa hasil eksekusi.

Nomor 1, 2, 3, dan 5 dijawab dalam laporan yang dikerjakan di rumah. Gunakan hasil database kamu sendiri.

1. Jelaskan perbedaan `WHERE` dan `HAVING`. Berikan satu contoh dari langkahmu untuk setiap klausa.
2. Pada tabel `customers`, `COUNT(*)` menghasilkan 3, sedangkan `COUNT(email)` menghasilkan 2. Mengapa hasilnya berbeda?
3. Tulislah SELECT yang menampilkan `sale_id` dan `total_bayar` untuk nota dengan total bayar lebih dari 30000. Sertakan hasilnya.
4. Tulislah SELECT yang menampilkan `product_id` dan `total_qty` untuk produk dengan total qty lebih dari 5, diurutkan dari yang terbesar. Sertakan hasilnya.
5. Pada langkah D3, mengapa `product_id` ditulis setelah `total_qty` di `ORDER BY`? Apa yang terjadi pada urutan produk 1 dan 3 jika kolom itu dihapus?

# 8. Lembar kerja

Isi berdasarkan hasil yang kamu amati. Tabel berikut bukan kunci jawaban.

Tabel 4. Lembar pencatatan hasil praktikum.

| **Pemeriksaan** | **Hasil dan bukti kamu** |
|---|---|
| Kode praktik dan kode komputer | Tulis kode praktik dari dosen dan nomor komputer lab yang digunakan. |
| Alamat phpMyAdmin | Catat alamat yang dibuka di browser. |
| Akses lokal atau server bersama | Jelaskan apakah server berada di komputer sendiri atau dipakai melalui LAN. |
| Database dan versi | Catat `DATABASE()`, `VERSION()`, dan `mode_sql` dari hasil cek awal. |
| Data awal | Catat jumlah baris `sales` dan `sale_items` sebelum langkah B. |
| Penjualan latihan | Catat jumlah baris setelah langkah B, serta status 603 sampai 605. |
| Hasil C1 sampai C4 | Catat jumlah baris setiap query dan satu baris hasil yang kamu anggap paling penting. |
| Hasil NULL | Jelaskan mengapa `= NULL` tidak menampilkan baris. |
| Hasil D1 | Catat jumlah item, total qty, total nilai, dan rata-rata harga. |
| Hasil D2 dan D3 | Catat nota atau produk yang tampil beserta totalnya. |
| Uji ONLY_FULL_GROUP_BY | Catat nomor error, nama kolom yang disebut, dan perbaikannya. |
| Cek mandiri | Catat jumlah baris OK dari tujuh butir. |
| Batas query | Jelaskan mengapa nilai `product_id` pada uji 1 tidak boleh dipakai sebagai hasil. |

Tambahkan kendala, pemeriksaan yang dilakukan, dan tindakanmu. Jika tidak ada kendala, tuliskan satu pemeriksaan yang mencegah kesalahan.

Lembar kerja dan refleksi dikerjakan di rumah sebagai bagian dari laporan.

## Refleksi

1. Kesalahan apa yang paling mudah terjadi saat menulis GROUP BY, dan bagaimana kamu mendeteksinya?
2. Mengapa hasil SELECT tanpa ORDER BY tidak boleh dianggap urut, walaupun hasilnya kebetulan urut pada eksekusi pertama?
3. Mengapa modul memakai tanggal tetap pada data latihan, dan apa yang berubah jika memakai CURRENT_TIMESTAMP?

# 9. Masalah yang sering muncul

Tabel 5. Pemeriksaan saat menemui kendala.

| **Gejala** | **Pemeriksaan dan tindakan** |
|---|---|
| Database tidak sesuai | Periksa `DATABASE()` dan nama database di halaman phpMyAdmin. Pilih alokasi yang benar sebelum menjalankan perintah. |
| No database selected (kode 1046) | Pilih database latihan pada panel kiri, atau tambahkan `USE` dengan nama database kamu di awal blok. |
| Error sintaks 1064 pada SQL yang tampak benar | SQL kemungkinan disalin dari PDF dan membawa karakter tak terlihat. Gunakan berkas `.sql` dari dosen atau ketik ulang perintahnya. |
| Table ... doesn't exist | Jalankan `P07_pulihkan_p6.sql`, lalu jalankan `P07_cek_awal.sql` lagi. |
| Unknown column ... in 'where clause' | Alias dari `SELECT` belum dapat dipakai di `WHERE`. Tulis ulang ekspresinya, atau pindahkan penyaringan ke `HAVING` jika memakai agregat. |
| Error 1055 (isn't in GROUP BY) | Ini hasil yang diharapkan pada uji 2. Jika muncul pada query yang seharusnya benar, pastikan setiap kolom yang dipilih ada di `GROUP BY` atau berupa fungsi agregat. |
| Query `= NULL` tidak menampilkan apa pun | Ini hasil yang benar. Gunakan `IS NULL`. |
| HAVING tidak menampilkan nota yang diharapkan | Periksa apakah 603 sampai 605 ada, lalu periksa ambang nilainya. |
| Urutan produk berbeda dengan modul | Periksa apakah `product_id` sudah ditulis sebagai kunci kedua pada `ORDER BY`. |
| Rata-rata menampilkan banyak angka desimal | Gunakan `ROUND(AVG(...), 2)`. |
| SET SESSION ditolak | Catat pesannya, lewati uji 2, dan laporkan kepada dosen. Jangan mengubah konfigurasi server. |

# 10. Berkas yang dikumpulkan

Gunakan template laporan praktikum yang sudah disediakan. Awali setiap berkas SQL dengan `USE` dan tuliskan nama database sesuai alokasimu.

1. Laporan P07 berisi Bukti 1 sampai 4, lembar kerja, lima jawaban mandiri, tiga refleksi, dan catatan kendala.
2. `P07_normal.sql` berisi INSERT langkah B dan seluruh query langkah C dan D, dengan komentar nomor langkah.
3. `P07_uji_penolakan.sql` berisi uji 1, uji 2, dan perbaikan pada langkah E, dengan komentar agar setiap blok dijalankan secara terpisah.

Dua berkas SQL disimpan di lokasi yang ditentukan dosen sebelum komputer lab dimatikan. Laporan dikumpulkan paling lambat pada batas waktu yang diumumkan dosen di akhir sesi.

Laporan dapat dikerjakan dalam kelompok beranggotakan 3 sampai 4 mahasiswa sesuai arahan dosen. Setiap anggota menjalankan SQL pada database miliknya sendiri, sehingga setiap anggota memiliki bukti sendiri. Setiap anggota harus dapat menjelaskan satu query GROUP BY dan alasan HAVING dipakai.

# 11. Pemeriksaan sebelum mengumpulkan

- ☐ Data praktikum 6 tetap ada: penjualan 601 dan 602 dengan total 18000 dan 5000.
- ☐ Penjualan 603 sampai 605 tersimpan dengan delapan baris detail.
- ☐ Query C1 sampai C4 dan D1 sampai D4 dijalankan, dan hasilnya sesuai dengan yang dijelaskan pada modul.
- ☐ Uji 2 memperlihatkan error 1055, dan perbaikannya menghasilkan lima baris.
- ☐ Semua tujuh baris `P07_cek_mandiri.sql` bernilai OK, dan tangkapan layarnya ada di Bukti 4.
- ☐ Laporan memuat bukti, lima jawaban, tiga refleksi, dan kendala.
- ☐ SQL normal terpisah dari uji penolakan, diawali `USE`, dan memakai database yang benar.

# 12. Glosarium

Tabel 6. Istilah yang digunakan pada praktikum 7.

| **Istilah** | **Arti dalam praktikum ini** |
|---|---|
| Klausa | Bagian query yang diawali kata kunci, misalnya WHERE atau GROUP BY. |
| Alias | Nama sementara untuk kolom hasil, ditulis dengan `AS`. |
| WHERE | Klausa untuk menyaring baris sebelum dikelompokkan. |
| Fungsi agregat | Fungsi yang menghitung satu nilai dari sekumpulan baris, misalnya COUNT, SUM, dan AVG. |
| GROUP BY | Klausa untuk mengelompokkan baris yang memiliki nilai sama pada kolom tertentu. |
| HAVING | Klausa untuk menyaring kelompok setelah agregat dihitung. |
| NULL | Penanda nilai yang tidak diketahui atau belum tersedia. Tidak sama dengan nol atau teks kosong. |
| LIMIT | Klausa untuk membatasi jumlah baris yang ditampilkan. |
| ONLY_FULL_GROUP_BY | Mode SQL yang menolak query dengan kolom yang tidak dikelompokkan dan tidak diagregasi. |

# 13. Referensi

1. [MySQL 8.4 Reference Manual: SELECT Statement.](https://dev.mysql.com/doc/refman/8.4/en/select.html)
2. [MySQL 8.4 Reference Manual: Aggregate Functions.](https://dev.mysql.com/doc/refman/8.4/en/aggregate-functions.html)
3. [MySQL 8.4 Reference Manual: Server SQL Modes.](https://dev.mysql.com/doc/refman/8.4/en/sql-mode.html)
4. [MySQL 8.4 Reference Manual: Comparison Operators.](https://dev.mysql.com/doc/refman/8.4/en/comparison-operators.html)
5. [MariaDB Documentation: SQL_MODE.](https://mariadb.com/kb/en/sql-mode/)

Gambar 1 disusun khusus untuk kasus Toko Saku sebagai ilustrasi pembelajaran. Bukti laporan berasal dari hasil database kamu sendiri.
