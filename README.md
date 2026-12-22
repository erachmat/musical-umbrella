# DM099 Perancangan Basis Data: bahan pendukung praktikum

Setiap praktikum memiliki pola yang sama:

1. Jadwal ditulis untuk waktu efektif 75 menit (07.15–08.30), bukan 100 menit.
2. `cek_awal`: pemeriksaan awal yang dijalankan mahasiswa saat absensi.
3. `pulihkan`: memulihkan kondisi akhir praktikum sebelumnya tanpa DROP/DELETE, aman dijalankan ulang. Sampai P8 tanpa UPDATE; mulai P9, UPDATE hanya dipakai untuk mengulang langkah praktikum sebelumnya dengan pengaman.
4. `cek_mandiri`: pemeriksaan akhir OK/BELUM beserta tindakan, menggantikan antrean "minta dosen memeriksa".
5. Pertanyaan konsep dan refleksi dikerjakan di rumah.

| Praktikum | Revisi modul | Berkas SQL |
|---|---|---|
| 2. Membuat Tabel Toko Saku | `praktikum-02/revisi-modul-p02.docx` | `P02_cek_awal.sql`, `P02_cek_mandiri.sql` (tanpa pemulihan: kondisi awal hanya database kosong) |
| 3. DDL, Tipe Data, dan Kunci | `praktikum-03/revisi-modul-p03.docx` | `P03_cek_awal.sql`, `P03_pulihkan_p2.sql`, `P03_cek_mandiri.sql` |
| 4. Constraint dan Foreign Key | `praktikum-04/revisi-modul-p04.docx` + `lembar-dosen-p04.pdf` | `P04_cek_awal.sql`, `P04_pulihkan_p3.sql`, `P04_cek_mandiri.sql` |
| 5. Dari ERD ke Tabel | **Modul revisi lengkap:** `praktikum-05/modul/DM099_Praktikum_5_ERD_ke_Tabel.docx` dan `.md` (+ `gambar/`), `revisi-modul-p05.docx`, `lembar-dosen-p05.pdf` | `P05_cek_awal.sql`, `P05_pulihkan_p4.sql`, `P05_cek_mandiri.sql` |
| 6. Relasi Penjualan dan Detail | **Modul revisi lengkap:** `praktikum-06/modul/DM099_Praktikum_6_Relasi_Penjualan_dan_Detail.docx` dan `.md` (+ `gambar/`), `catatan-revisi-p06.md`, `lembar-dosen-p06.pdf` | `P06_cek_awal.sql`, `P06_pulihkan_p5.sql`, `P06_cek_mandiri.sql` |

Semua berkas siap dibagikan. Mahasiswa hanya perlu mengganti nama database pada baris `USE`.

Semua berkas sudah diuji pada MariaDB 10.11.14 dengan perintah persis dari modul, berurutan dari praktikum 2 sampai 6. Data hasil berkas pemulihan juga lolos cek mandiri praktikum sebelumnya.

## Membuat ulang docx dari modul .md

```bash
cd praktikum-05/modul
NODE_PATH=$(npm root -g) node ../../tools/md2docx.js DM099_Praktikum_5_ERD_ke_Tabel.md DM099_Praktikum_5_ERD_ke_Tabel.docx "DM099 Perancangan Basis Data · Praktikum 5: Dari ERD ke Tabel"
```

## UTS DM099: contoh jawaban

| Berkas | Isi |
|---|---|
| `uts-pbd/Contoh_Jawaban_UTS_PBD_DM099.docx` (dan `contoh-jawaban-uts-pbd.md`) | Contoh jawaban enam soal UTS dengan kasus Toko Saku, usulan rubrik per soal, kesalahan yang sering muncul, dan catatan untuk penyusun soal |
| `uts-pbd/sql/uts_contoh_tokosaku.sql` | SQL lengkap soal 5: enam tabel, data contoh, dan query pemeriksaan (diuji pada MariaDB 10.11.14) |
| `uts-pbd/gambar/` | ERD Crow's Foot (soal 4) dan enam tangkapan layar asli phpMyAdmin 5.2.2 (soal 5 dan 6) |

`tools/md2docx.js` kini juga dapat membuat dokumen tanpa sampul (berkas `.md` tanpa garis `---`), dengan daftar poin dan judul tengah (`%%`, `%%%`).

## Praktikum 7: Query Dasar pada Data Penjualan

| Berkas | Untuk | Isi |
|---|---|---|
| `praktikum-07/modul/DM099_Praktikum_7_Query_Dasar_Penjualan.docx` (dan `.md` + `gambar/`) | Mahasiswa | Modul 12 halaman: SELECT, WHERE, ORDER BY, LIMIT, agregat, GROUP BY, HAVING, dan uji ONLY_FULL_GROUP_BY |
| `praktikum-07/sql/P07_cek_awal.sql` | Mahasiswa | Pemeriksaan data praktikum 6 saat absensi |
| `praktikum-07/sql/P07_pulihkan_p6.sql` | Mahasiswa | Memulihkan kondisi akhir praktikum 2 sampai 6, aman dijalankan ulang |
| `praktikum-07/sql/P07_cek_mandiri.sql` | Mahasiswa | Pemeriksaan akhir 7 butir OK/BELUM |
| `praktikum-07/sql/P07_uji_penolakan.sql` | Mahasiswa | Uji ONLY_FULL_GROUP_BY (error 1055) dan perbaikannya |
| `praktikum-07/sql/P07_kunci_dosen.sql` | **Dosen saja** | Seluruh query modul dengan hasil yang diharapkan sebagai komentar |
| `praktikum-07/lembar-dosen-p07.pdf` | Dosen | Lembar pegangan 1 halaman, termasuk kunci hasil |

Semua berkas diuji pada MariaDB 10.11.14 dari kondisi akhir praktikum 6. Seluruh blok SQL modul dijalankan berurutan, dan hanya blok uji 2 yang menghasilkan error, sesuai rancangan.

## Praktikum 8: Update, Delete, dan Transaksi

| Berkas | Untuk | Isi |
|---|---|---|
| `praktikum-08/modul/DM099_Praktikum_8_Update_Delete_Transaksi.docx` (dan `.md` + `gambar/`) | Mahasiswa | Modul 11 halaman: UPDATE aman, finalisasi nota dalam transaksi (COMMIT/ROLLBACK), DELETE anak lalu induk, ON UPDATE CASCADE vs RESTRICT |
| `praktikum-08/sql/P08_cek_awal.sql` | Mahasiswa | Pemeriksaan data praktikum 7 saat absensi |
| `praktikum-08/sql/P08_pulihkan_p7.sql` | Mahasiswa | Memulihkan kondisi akhir praktikum 2 sampai 7, aman dijalankan ulang |
| `praktikum-08/sql/P08_cek_mandiri.sql` | Mahasiswa | Pemeriksaan akhir 6 butir OK/BELUM |
| `praktikum-08/sql/P08_uji_penolakan.sql` | Mahasiswa | Tiga uji: DELETE induk (1451), salah ketik dalam transaksi (1690), ganti ID kategori yang dipakai products_v2 (1451) |
| `praktikum-08/sql/P08_kunci_dosen.sql` | **Dosen saja** | Seluruh langkah normal dan latihan 4 dengan hasil yang diharapkan |
| `praktikum-08/lembar-dosen-p08.pdf` | Dosen | Lembar pegangan 1 halaman, termasuk kunci hasil |

Diuji pada MariaDB 10.11.14 dan phpMyAdmin 5.2.2 (sandbox): satu transaksi harus selesai dalam satu kali klik Go; transaksi yang dipecah ke dua klik Go hilang; DELETE tunggal memunculkan kotak konfirmasi phpMyAdmin.

## Praktikum 9: Join Antar Tabel

| Berkas | Untuk | Isi |
|---|---|---|
| `praktikum-09/modul/DM099_Praktikum_9_Join_Antar_Tabel.docx` (dan `.md` + `gambar/`) | Mahasiswa | Modul 11 halaman: INNER JOIN dua sampai empat tabel, JOIN dengan GROUP BY, LEFT JOIN dan IS NULL, COUNT(*) vs COUNT(kolom), serta tiga JOIN yang keliru |
| `praktikum-09/sql/P09_cek_awal.sql` | Mahasiswa | Pemeriksaan data praktikum 8 dan empat foreign key yang diikuti JOIN |
| `praktikum-09/sql/P09_pulihkan_p8.sql` | Mahasiswa | Memulihkan kondisi akhir praktikum 2 sampai 8, aman dijalankan ulang. Langkah B dan C1 praktikum 8 diulang dengan pengaman |
| `praktikum-09/sql/P09_cek_mandiri.sql` | Mahasiswa | Pemeriksaan akhir 6 butir OK/BELUM, termasuk jumlah baris yang benar untuk C2 dan D1 |
| `praktikum-09/sql/P09_uji_penolakan.sql` | Mahasiswa | Uji 1 kolom ambigu (1052), uji 2 JOIN tanpa ON (20 baris), uji 3 syarat tabel kanan di WHERE (4 baris), beserta perbaikannya |
| `praktikum-09/sql/P09_kunci_dosen.sql` | **Dosen saja** | Seluruh query modul, perbaikan uji, dan latihan 4 dengan hasil yang diharapkan |
| `praktikum-09/lembar-dosen-p09.pdf` | Dosen | Lembar pegangan 1 halaman, termasuk kunci hasil |
| `praktikum-09/unduh/DM099_Praktikum_9_paket_mahasiswa.zip` | Mahasiswa | Modul dan empat berkas SQL mahasiswa (tanpa kunci) |

Diuji pada MariaDB 10.11.14 dari kondisi akhir praktikum 8, dengan dan tanpa `ONLY_FULL_GROUP_BY`. Semua blok SQL modul dijalankan berurutan; hanya uji 1 yang error. Pemulihan diuji dari database kosong dan dari kondisi akhir praktikum 7. Di phpMyAdmin 5.2.2 (sandbox), setiap hasil JOIN memunculkan pesan "Current selection does not contain a unique column"; pesan ini normal dan sudah dijelaskan di modul.

## Praktikum 10: Subquery dan View

| Berkas | Untuk | Isi |
|---|---|---|
| `praktikum-10/modul/DM099_Praktikum_10_Subquery_dan_View.docx` (dan `.md` + `gambar/`) | Mahasiswa | Modul 12 halaman: subquery skalar, IN, NOT EXISTS, subquery di FROM, view rincian dan total nota, view yang selalu mengikuti data (transaksi + ROLLBACK), serta tiga uji penolakan |
| `praktikum-10/sql/P10_cek_awal.sql` | Mahasiswa | Pemeriksaan data praktikum 9 dan status kedua view |
| `praktikum-10/sql/P10_pulihkan_p9.sql` | Mahasiswa | Memulihkan kondisi akhir praktikum 2 sampai 9, aman dijalankan ulang. View tidak dibuat |
| `praktikum-10/sql/P10_cek_mandiri.sql` | Mahasiswa | Pemeriksaan akhir 6 butir OK/BELUM. Tidak error walaupun view belum dibuat |
| `praktikum-10/sql/P10_uji_penolakan.sql` | Mahasiswa | Uji 1 subquery lebih dari satu baris (1242), uji 2 CREATE VIEW dua kali (1050), uji 3 UPDATE view agregat (1288), beserta perbaikannya |
| `praktikum-10/sql/P10_kunci_dosen.sql` | **Dosen saja** | Seluruh query modul, perbaikan uji, dan latihan 4 dengan hasil yang diharapkan |
| `praktikum-10/lembar-dosen-p10.pdf` | Dosen | Lembar pegangan 1 halaman, termasuk kunci hasil |
| `praktikum-10/unduh/DM099_Praktikum_10_paket_mahasiswa.zip` | Mahasiswa | Modul dan empat berkas SQL mahasiswa (tanpa kunci) |

Diuji pada MariaDB 10.11.14 dari kondisi akhir praktikum 9, dengan dan tanpa `ONLY_FULL_GROUP_BY`. Semua blok SQL modul dijalankan berurutan; hanya tiga blok uji yang error. Pemulihan diuji dari database kosong dan dari kondisi akhir praktikum 7. Di phpMyAdmin 5.2.2 (sandbox): CREATE VIEW hanya menampilkan "MySQL returned an empty result set"; hasil SELECT dari view JOIN menampilkan tautan Edit, Copy, dan Delete yang dapat mengubah tabel asli, sehingga modul melarang mahasiswa mengkliknya. Subquery di FROM tanpa alias menghasilkan error berbeda (MySQL 1248, MariaDB 1064), sehingga tidak dijadikan uji.
