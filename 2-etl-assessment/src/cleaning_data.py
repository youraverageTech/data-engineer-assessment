import pandas as pd
from src.logging import log_progress
from rapidfuzz import process, fuzz

def clean_data(assessment_data:pd.DataFrame, master_df:pd.DataFrame) -> pd.DataFrame:
    """
    Fungsi ini melakukan pembersihan data pada data assessment data,
    seperti menghapus kolom yang tidak diperlukan, membuang duplikasi,
    
    :param: assessment_data: dataframe assessment yang akan dibersihkan
    :type: assessment_data: pd.DataFrame

    :return: DataFrame yang sudah dibersihkan
    """

    log_progress("Memulai proses pembersihan data.")

    # Memastikan data tidak kosong
    if assessment_data.empty:
        log_progress("Data assessment kosong. Proses pembersihan dihentikan.")
        raise ValueError("Data assessment tidak boleh kosong.")


    assessment_data.drop(columns=['Alamat1','Alamat2','Alamat3','SiteName'], inplace=True) # Menghapus kolom yang tidak diperlukan
    assessment_data.drop_duplicates(inplace=True) # Menghapus duplikasi data
    assessment_data.dropna(inplace=True) # Menghapus data yang memiliki nilai kosong
    assessment_data['Alamat4'] = assessment_data['Alamat4'].str.strip() # Menghapus spasi yang tidak diperlukan
    assessment_data['Alamat4'] = assessment_data['Alamat4'].str.title() # Mengubah format penulisan menjadi Title Case

    penanda = assessment_data['Alamat4'].str.contains(',') # Membuat penanda untuk daerah kota
    assessment_data.loc[penanda, 'Alamat4'] = assessment_data['Alamat4'].str.split(',').str[0].str.strip() # dikarenakan ada string yang tidak diperlukan maka melakukan split pada data tersebut
    
    # mengambil daftar kota dari master_df
    master_cities = master_df['City'].unique().tolist()

    # kode dibawah menggunakan thefuzz dan membuat fungsi mencari_kota untuk fuzzy matching
    """
    from thefuzz import process
    def mencari_kota(assessment_data):
    '''
    Fungsi untuk mencari nama kota yang paling mirip dari master_cities
    menggunakan fuzzy matching.
    '''
    hasil_pencarian = process.extractOne(assessment_data, master_cities)
    if hasil_pencarian[1] >= 80:
        return hasil_pencarian[0]
    else:
        return assessment_data  # Kembalikan nilai asli jika tidak ada kecocokan yang baik

    Mencari dan memperbaiki nama kota yang mirip menggunakan fuzzy matching
    assessment_data['daerah'] = assessment_data['Alamat4'].apply(mencari_kota)
    """

    # kode dibawah ini adalah versi singkat dari fungsi mencari_kota diatas dan menggunakan library rapidfuzz
    # mempunyai kecepatan yang lebih baik dibandingkan kode diatas dan menggunakan library thefuzz
    assessment_data['daerah'] = [process.extractOne(city, master_cities, scorer=fuzz.WRatio)[0] if process.extractOne(city, master_cities, scorer=fuzz.WRatio)[1] >= 80 else city for city in assessment_data['Alamat4']]


    log_progress("Pembersihan data selesai dilakukan.")

    return assessment_data[['Funcloc', 'daerah']]