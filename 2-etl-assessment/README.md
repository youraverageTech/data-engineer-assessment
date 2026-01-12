# 2 ETL Assessment

## Overview
Folder ini berisi skrip ETL (Extract, Transform, Load) untuk memproses data informasi daerah yang ada di indonesia, skrip ini mencakup  untuk ekstraksi data dari sumber, validasi data, dan transformasi data.

## Struktur Folder
- **README.md**: File dokumentasi ini.
- **main.py**: Skrip utama yang mengorkestrasi seluruh proses ETL.
- **src/**: Berisi skrip Python.
  - `extract_data.py`: Skrip untuk mengekstrak data dari sumber dan melakukan cleaning data.
  - `cleaning_data.py`: skrip untuk melakukan cleaning data
  - `transform_data.py`: Skrip untuk mentransformasi data seperti pembuatan kolom internal site ID.
  - `load_data.py`: Skrip untuk memuat data yang telah ditransformasi ke dalam bentuk csv.
  - `logging.py`: Skrip untuk mencatat log proses etl.
  
- **data/**: Berisi data sumber dan hasil.
  - `Assessment_Data_Asset_Dummy.csv.csv`: sebagai data yang akan dilakukan proses transformasi
  - `City_Indonesia.csv`: digunakan sebagai data master atau referensi data.
  - `Assessment_processed.csv`: hasil akhir data yang telah diproses
- **logs/**: Berisi data log dari proses etl.
  - `llog_file.txt`: Log proses ETL.

## Proses ETL Utama
- **Extract**: Mengambil data dari berbagai sumber dan melakukan cleaning data.
- **Validate**: Memvalidasi data yang telah diambil dan dibersihkan.
- **Transform**: Melakukan transformasi data menambah kolom sesuai yang dibutuhkan
- **Load**: Memuat data yang telah diproses ke dalam tabel basis data atau gudang data untuk analisis lebih lanjut.

## Penggunaan
1. Jalankan skrip `python -m main.py`

## Prasyarat
- Python 3.x dengan pustaka seperti Pandas, datetime, rapidfuzz.
- Akses ke sumber data eksternal jika diperlukan.

## Catatan
- data yang digunakan adalah data daerah di indonesia dan bersifat dummy.
- Skrip menggunakan pustaka standar Python; sesuaikan untuk lingkungan spesifik jika diperlukan.
- Pastikan untuk menjalankan skrip dalam urutan yang benar untuk menghindari kesalahan.
