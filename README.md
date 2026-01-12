# Data Engineer Technical Assessment

## Overview

Saya Ahmad Alfarrel Ghazali, Fresh graduate dari Universitas Sriwijaya Jurusan Sistem Komputer. Proyek ini adalah penilaian teknis untuk posisi Data Engineer yang saya apply. Proyek ini terdiri dari tiga bagian utama yang menilai kemampuan dalam SQL, ETL (Extract, Transform, Load), dan visualisasi data. Setiap bagian dirancang untuk menguji keterampilan praktis dalam menangani data dari ekstraksi hingga presentasi.

## Struktur Proyek

Proyek ini terorganisir dalam struktur folder sebagai berikut:

```
data-engineer-assessment/
├── README.md                    # Dokumentasi proyek ini
├── 1-sql-assessment/           # Bagian penilaian SQL
│   ├── README.md               # Dokumentasi bagian SQL
│   ├── queries/                # Query SQL untuk berbagai soal
│   │   ├── branch_details.sql
│   │   ├── inventory_movements.sql
│   │   ├── product_hierarchy.sql
│   │   ├── result-soal-1-sql.sql
│   │   ├── sales_line_items.sql
│   │   ├── sales_transactions.sql
│   │   └── staff_records.sql
│   └── results/                # Hasil query SQL
│       ├── result-soal-1-sql.sql
│       ├── result-soal-2-sql.sql
│       └── result-soal-3-sql.sql
├── 2-etl-assessment/           # Bagian penilaian ETL
│   ├── main.py                 # Script utama untuk menjalankan ETL
│   ├── README.md               # Dokumentasi bagian ETL
│   ├── data/                   # Data input dan output
│   │   ├── Assessment_Data_Asset_Dummy.csv
│   │   ├── assessment_processed.csv
│   │   └── City_Indonesia.csv
│   ├── logs/                   # File log
│   │   └── log_file.txt
│   └── src/                    # Kode sumber ETL
│       ├── __init__.py
│       ├── cleaning_data.py
│       ├── extract_data.py
│       ├── load_data.py
│       ├── logging.py
│       ├── transform_data.py
│       ├── validate_data.py
│       └── __pycache__/
└── 3-data-visualization/       # Bagian visualisasi data
    ├── Data Koperasi Indonesia - Sheet1.csv  # Data untuk visualisasi
    ├── README.md               # Dokumentasi bagian visualisasi
```

## Bagian 1: SQL Assessment

Bagian ini fokus pada kemampuan menulis query SQL untuk menganalisis data. Terdapat beberapa query yang perlu dibuat untuk menjawab pertanyaan bisnis terkait penjualan, inventori, dan struktur organisasi.

### File Utama:
- `queries/`: Berisi query SQL untuk setiap soal
- `results/`: Berisi hasil eksekusi query

### Cara Saya Menyelesaikannya
1. Membuat database dan tabel yang diperlukan dalam assessment tersebut.
2. memasukkan data dummy pada tabel yang telah dibuat. data dummy digenerate menggunakan bantuan ChatGPT.
3. membaca soal dan membuat query solusi untuk soal tersebut.

### Tools yang Digunakan
1. PostgreSQL dan PGadmin4: semua pembuatan assessment dibuat di tools tersebut.

## Bagian 2: ETL Assessment

Bagian ini menguji kemampuan dalam proses ETL menggunakan Python. Script ETL akan mengekstrak data dari file CSV, melakukan transformasi, dan memuat hasil ke file output.

Alur proses ETL:

**Extract & Cleaning -> Validate -> Transform -> Load(csv)**

### File Utama:
- `main.py`: Script utama untuk menjalankan pipeline ETL
- `src/`: Modul-modul Python untuk setiap tahap ETL
  - `extract_data.py`: Ekstraksi data
  - `transform_data.py`: Transformasi data
  - `load_data.py`: Pemuatan data
  - `cleaning_data.py`: Pembersihan data
  - `validate_data.py`: Validasi data
  - `logging.py`: Logging proses

### Cara Menjalankan:
1. Pastikan Python 3.x terinstall
2. Install dependencies yang diperlukan (jika ada)
3. Jalankan `python main.py` dari folder `2-etl-assessment/`
4. Periksa hasil di folder `data/` dan log di folder `logs/`

### Cara Saya Menyelesaikannya
1. Membaca requirment yang diperlukan dalam soal.
2. membuat alur proses dari proses etl nya. alur hasilnya adalah extract & cleaning -> validate -> transform -> load(csv)
2. melakukan eksplorasi data dari kedua dataset terlebih dahulu.
3. setelah mendapatkan informasi yang cukup, saya membuat skript python
4. skript yang saya buat awal yaitu logging, kemudian cleaning.
5. setelah skript cleaning telah dibuat saya membuat skript untuk ektraksi, skript cleaning dimasukkan ke dalam skript ekstraksi agar prosesnya menjadi satu.
6. selanjutnya membuat skript transform dan load.
7. melakukan trial dan error dan menyempurnakan skript ETL nya.

### Tools yang Digunakan
1. Library Python: Pandas (untuk melakukan ETL), Datetime (digunakan untuk logging), Rapidfuzz (untuk melakukan cleaning pada kolom daerah data raw)
2. Github Copilot: sebagai asisten dalam membuat skript
3. ChatGPT dan Gemini: digunakan untuk sebagai konsultasi.

## Bagian 3: Data Visualization

Bagian ini fokus pada kemampuan membuat visualisasi data untuk mempresentasikan insight dari data koperasi Indonesia.

### File Utama:
- `Data Koperasi Indonesia - Sheet1.csv`: Dataset untuk visualisasi
- `Dashboard Koperasi Indonesia.pbix`: file visualisasi power bi
- `README.md`: Instruksi detail untuk visualisasi

### Cara Menjalankan:
1. Gunakan tools visualisasi seperti Tableau, Power BI, atau Python (matplotlib, seaborn)
2. Import data dari CSV
3. Buat visualisasi sesuai dengan instruksi di README.md

### Cara Saya Menyelesaikannya
Cara saya menyelesaikan assessment ini ada di file readme.md pada folder 3-data-visualization.

### Tools yang Digunakan
1. Microsoft Power BI: BI tools untuk membuat visualisasinya.
2. ChatGPT: digunakan sebagai konsultasi.

## Time Spent

Waktu yang digunakan untuk menyelesaikan assessment ini adalah 6-7 jam per assessment.

## AI Utilization

1. ChatGPT
2. Gemini
3. Github Copilot

Contoh prompt yang dibuat: "buatlah dokumentasi untuk folder ["1-sql-assessment", "2-etl-assessment", "3-data visualization-assessment"] dalam bentuk bahasa indonesia dan masukka ke dalam file readme.md yang ada di folder ["1-sql-assessment", "2-etl-assessment", "3-data visualization-assessment"]"

## Persyaratan Sistem

- Python 3.7+
- Database SQL (PostgreSQL/MySQL/SQLite)
- Tools visualisasi data (opsional)

## Cara Menggunakan

1. Clone atau download repository ini
2. Baca README.md di setiap subfolder untuk instruksi spesifik
3. Jalankan setiap bagian sesuai urutan
4. Pastikan semua dependencies terinstall

## Kontribusi

Proyek ini dibuat untuk tujuan penilaian. Jika ada pertanyaan atau masukan, silakan hubungi tim penilai.

## Lisensi

Proyek ini untuk penggunaan internal penilaian teknis.
