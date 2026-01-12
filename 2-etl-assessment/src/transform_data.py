import pandas as pd
from src.logging import log_progress

def transform_data(assessment_df:pd.DataFrame, master_df:pd.DataFrame):
    """
    Fungsi ini melakukan transformasi pada dataset assessment_df dengan merujuk pada master_df.
    
    :param assessment_df: dataframe assessment yang telah dibersihkan.
    :type assessment_df: pd.DataFrame
    :param master_df: Master data pada assessment sebagai referensi.
    :type master_df: pd.DataFrame
    :return: dataframe yang sudah di transform
    """

    log_progress("Memulai proses transformasi data.")

    # Memastikan data tidak kosong
    if assessment_df.empty or master_df.empty:
        log_progress("Data assessment/master data kosong. Proses transformasi dihentikan.")
        raise ValueError("Data assessment/master data tidak boleh kosong.")

    # Melakukan merge antara assessment_df dan master_df berdasarkan kolom daerah dan City
    assessment_copy = assessment_df.copy()
    merge_df = pd.merge(assessment_copy, master_df, left_on='daerah', right_on='City', how='inner')

    # Urutkan berdasarkan Funcloc
    merge_df = merge_df.sort_values('Funcloc')

    # Tambahkan nomor urut berdasarkan group by CityCode
    merge_df['seq'] = merge_df.groupby('CityCode').cumcount() + 1

    # Buat kolom 'internal site ID' dengan format AAA-BB-CCC
    merge_df['internal site ID'] = (
        merge_df['CityCode'] + '-' +
        merge_df['RegionalCode'].astype(str).str.zfill(1) + '-' +
        merge_df['seq'].astype(str).str.zfill(3)
    )

    log_progress("Transformasi data selesai dilakukan.")

    return merge_df[['internal site ID', 'daerah', 'Funcloc', ]]
