import pandas as pd
from src.logging import log_progress

def validate_data(master_df:pd.DataFrame, assessment_df:pd.DataFrame):
    """
    Fungsi ini melakukan validasi pada dataset assessment_df dengan merujuk pada city_df.
    
    :param city_df: Master data pada assessment dalam format CSV
    :param assessment_df: dataframe assessment yang telah diproses.
    :type city_df: pd.DataFrame
    :type assessment_df: pd.DataFrame
    :return: True jika data valid, ValueError jika data tidak valid
    """

    log_progress("Memulai proses validasi data.")

    # Memastikan data tidak kosong
    if assessment_df.empty:
        log_progress("Data assessment kosong. Proses validasi dihentikan.")
        raise ValueError("Data assessment tidak boleh kosong.")
    if master_df.empty:
        log_progress("Data master kota kosong. Proses validasi dihentikan.")
        raise ValueError("Data master kota tidak boleh kosong.")

    # Melihat data assessment_df apakah kosong atau tidak
    if assessment_df['Funcloc'].empty:
        log_progress("Kolom Funcloc pada assessment data kosong.")
        raise ValueError("Kolom Funcloc pada assessment data tidak boleh kosong.")
        
    if assessment_df['daerah'].empty:
        log_progress("Kolom daerah pada assessment data kosong.")
        raise ValueError("Kolom daerah pada assessment data tidak boleh kosong.")

    # Check for duplicates in assessment data
    if assessment_df.duplicated().any():
        log_progress("Assessment data mempunyai data duplikat")

    # Check for nulls in key columns of assessment data
    if assessment_df.isnull().any().any():
        log_progress("Assessment data mempunyai data kosong.")

    # validasi data pada kolom daerah dengan data pada master_df
    data_tempat = assessment_df[~assessment_df['daerah'].isin(master_df['City'])]
    if not data_tempat.empty:
        count_data_tempat = data_tempat.shape[0]
        log_progress(f"Terdapat {count_data_tempat} data pada kolom daerah yang tidak sesuai dengan master data.")
        log_progress(f"Data pada kolom daerah mempunyai nilai yang tidak sesuai dengan master data: {data_tempat['daerah'].unique()}")
        
    log_progress("Validasi data selesai dilakukan. Data dinyatakan valid.")

    return True