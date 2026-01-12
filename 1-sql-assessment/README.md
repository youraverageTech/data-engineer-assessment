# 1 SQL Assessment

## Overview
Folder ini berisi query SQL dan hasil untuk data engineer assessment mengenai ritel. Ini mencakup skrip pembuatan tabel, insert mock data dummy, dan query analitik untuk menghitung metrik seperti tingkat turnover inventory, staff performance and sales, dan customer purchase patterns.

## Struktur Folder
- **README.md**: File dokumentasi ini.
- **queries/**: Berisi skrip SQL untuk membuat tabel dan insert data.
  - `branch_details.sql`: Mendefinisikan dan mengisi tabel `branch_details` dengan informasi cabang ritel.
  - `inventory_movements.sql`: Mendefinisikan dan mengisi tabel `inventory_movements` dengan transaksi stok harian.
  - `product_hierarchy.sql`: Mendefinisikan dan mengisi tabel `product_hierarchy` dengan kategori produk.
  - `result-soal-1-sql.sql`: Query untuk menghitung metrik perputaran inventaris per cabang.
  - `sales_line_items.sql`: Mendefinisikan dan mengisi tabel `sales_line_items` dengan item baris transaksi.
  - `sales_transactions.sql`: Mendefinisikan dan mengisi tabel `sales_transactions` dengan data penjualan.
  - `staff_records.sql`: Mendefinisikan dan mengisi tabel `staff_records` dengan detail karyawan.
- **results/**: Berisi skrip SQL output dengan hasil query.
  - `result-soal-1-sql.sql`: Hasil untuk analisis perputaran inventaris.
  - `result-soal-2-sql.sql`: Hasil untuk metrik kinerja penjualan.
  - `result-soal-3-sql.sql`: Hasil untuk analisis pasangan pembelian pelanggan.

## Tabel Utama dan Hubungan
- **branch_details**: Menyimpan metadata cabang (misalnya, nama, wilayah, kapasitas).
- **inventory_movements**: Melacak stok masuk/keluar, penyesuaian, pengembalian, dan kedaluwarsa, terkait dengan cabang dan produk.
- **product_hierarchy**: Data produk hierarki (misalnya, kategori).
- **sales_transactions**: Rekaman penjualan utama, terkait dengan cabang dan staf.
- **sales_line_items**: Item baris detail per transaksi, terkait dengan produk.
- **staff_records**: Data karyawan, terkait dengan cabang.

## Penggunaan
1. Jalankan skrip pembuatan tabel dan penyisipan data di folder `queries/` secara berurutan (misalnya, mulai dengan `branch_details.sql`).
2. Jalankan query analitik seperti yang ada di `result-soal-1-sql.sql` untuk menghasilkan metrik.
3. Tinjau hasil di folder `results/` untuk wawasan tentang tingkat perputaran, pola, dan kinerja.

## Prasyarat
- Basis data SQL (misalnya, PostgreSQL atau MySQL).
- Pastikan batasan foreign key dihormati selama penyisipan data.

## Catatan
- Semua data adalah tiruan dan untuk tujuan penilaian.
- Query menggunakan SQL standar; sesuaikan untuk dialek basis data tertentu jika diperlukan.
- Mock data dummy dibuat dengan menggunakan bantuan ChatGPT.

## Hasil
 1. tingkat turnover inventory

 ![alt text](image.png)

 2. staff performance and sales

 ![alt text](image-1.png)

 3. customer purchase patterns

 untuk soal no 3 pada instruksi soal perlu memfilter kombinasi yang tampil setidaknya 10 kali, karna kurangnya
 data yang digunakan maka hasil query tidak menampilkan hasil. maka untuk gambar hasil dibawah filter tidak digunakan

 ![alt text](image-2.png)