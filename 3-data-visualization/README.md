# 3Data Visualization Assessment

## Overview
Folder ini merupakan bagian dari assessment data engineer yang fokus pada visualisasi data. Tujuan utama adalah untuk menganalisis dan memvisualisasikan data koperasi di Indonesia menggunakan dataset yang disediakan.

## Struktur Folder
- `README.md`: File dokumentasi ini yang berisi penjelasan tentang folder dan dataset.
- `Data Koperasi Indonesia - Sheet1.csv`: Dataset utama yang berisi informasi tentang koperasi-koperasi di Indonesia.
- `Dashboard Koperasi Indonesia.pbix`: file berisi visualisasi yang telah dibuat.

## BI tools
BI tools yang digunakan yaitu Microsoft Power BI.

## Deskripsi Dataset
Dataset `Data Koperasi Indonesia - Sheet1.csv` berisi data tentang koperasi di seluruh Indonesia dengan kolom-kolom sebagai berikut:

- **Koperasi**: Nama koperasi
- **Nomor Badan Hukum Pendirian**: Nomor badan hukum saat pendirian
- **Tanggal Badan Hukum Pendirian**: Tanggal pendirian badan hukum
- **Nomor Perubahan Anggaran Dasar (Terbaru)**: Nomor perubahan anggaran dasar terbaru
- **Tanggal Perubahan Anggaran Dasar (Terbaru)**: Tanggal perubahan anggaran dasar terbaru
- **Tanggal RAT Terakhir**: Tanggal Rapat Anggota Tahunan terakhir
- **Alamat**: Alamat koperasi
- **Kelurahan / Desa**: Kelurahan atau desa lokasi
- **Kecamatan**: Kecamatan lokasi
- **Kabupaten**: Kabupaten lokasi
- **Provinsi**: Provinsi lokasi
- **Bentuk Koperasi**: Bentuk koperasi (Primer/Sekunder)
- **Jenis Koperasi**: Jenis koperasi (Konsumen, Produsen, Simpan Pinjam, dll.)
- **Kelompok Koperasi**: Kelompok koperasi
- **Sektor Usaha**: Sektor usaha koperasi
- **Nama Ketua**: Nama ketua koperasi
- **Nama Sekretaris**: Nama sekretaris
- **Nama Bendahara**: Nama bendahara
- **Nama Pengawas**: Nama pengawas
- **Jumlah Anggota Pria**: Jumlah anggota pria
- **Jumlah Anggota Wanita**: Jumlah anggota wanita
- **Total Anggota**: Total jumlah anggota
- **Total Manajer**: Jumlah manajer
- **Total Karyawan**: Jumlah karyawan
- **Nomor Induk Koperasi (NIK)**: Nomor Induk Koperasi
- **Status NIK**: Status NIK (Aktif, Kadaluarsa, Belum Daftar)
- **Tanggal Berlaku Sertifikat**: Tanggal berlaku sertifikat
- **Status Grade**: Grade koperasi (A, B, C1, C2, C3, D1, D2, E)
- **address**: Alamat lengkap
- **latitude**: Koordinat latitude
- **longitude**: Koordinat longitude
- **lat_long**: Kombinasi latitude dan longitude
- **Tahun Pendirian**: Tahun pendirian koperasi

Dataset ini memiliki  5000 baris data, mencakup berbagai aspek koperasi dari seluruh provinsi di Indonesia.

## Tujuan Assessment
Assessment ini bertujuan untuk:
1. Menganalisis distribusi koperasi berdasarkan provinsi, jenis, dan status.
2. Membuat visualisasi data yang informatif dan mudah dipahami.
3. Mengidentifikasi pola atau tren dalam data koperasi Indonesia.
4. Menggunakan teknik visualisasi data untuk menyampaikan insight dari dataset.

## Langkah yang dilakukan dalam pembuatan visualisasi
1. memasukkan dataset ke dalam power bi dengan menggunakan fitur "get data".
2. melakukan transformasi data
    - remove duplicate
    - melakukan replace value pada kolom Nomor Perubahan Anggaran Dasar (Terbaru), kelurahan/desa, Nomor Badan Hukum Pendirian.
    - menambahkan kolom koperasi melakukan perubahan, dan koperasi melaksanakan RAT.
3. membuat DAX untuk metrik seperti total koperasi, total anggota, total koperasi aktif, total anggota pria dan wanita.
4. membuat visualisasi.

## Visualisasi dashboard
Visualisasi yang ditampilkan pada dashboard antara lain:
1. menampilkan metrik KPI seperti total koperasi, total anggota koperasi, total koperasi aktif, dan total karyawan koperasi.
2. menampilkan persentase status koperasi (aktif, kadaluarsa, belum daftar)
3. menampilkan persentase koperasi yang melakukan perubahan anggaran
4. menampilkan persentase koperasi yang melakukan RAT
5. menampilkan perbandingan gender anggota
6. menampilkan distribusi jenis dan bentuk koperasi
7. menampilkan distribusi kelompok koperasi
8. menampilkan distribusi grade koperasi
9. menampilkan distribusi koperasi per wilayah (provinsi, kecamatan, kelurahan) menggunakan fitur dropdown
10. menampilkan 5 provinsi dengan koperasi terbanyak
11. menampilkan 5 sektor usaha koperasi terbanyak

## Instruksi Penggunaan
1. Baca dan pahami struktur dataset.
2. Gunakan tools visualisasi data seperti Python (matplotlib, seaborn, plotly), Tableau, Power BI, atau Excel untuk membuat visualisasi.
3. Buat visualisasi yang mencakup:
   - Distribusi koperasi per provinsi
   - Jenis koperasi yang paling umum
   - Status grade koperasi
   - Perbandingan jumlah anggota berdasarkan jenis kelamin
   - Peta distribusi koperasi menggunakan koordinat latitude dan longitude
4. Dokumentasikan analisis dan insight yang diperoleh dari visualisasi.

## Catatan
- Pastikan untuk membersihkan data jika diperlukan sebelum visualisasi.
- Gunakan visualisasi yang sesuai dengan jenis data (kategorikal, numerik, geografis).
- Simpan hasil visualisasi dalam format yang mudah dibagikan (PNG, PDF, HTML).

## Tampilan Dashboard
![alt text](image.png)