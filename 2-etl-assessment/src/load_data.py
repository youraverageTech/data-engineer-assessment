import pandas as pd
from src.logging import log_progress

def load_data(assessment_df: pd.DataFrame):
    """
    Fungsi untuk menyimpan data yang sudah diproses ke dalam file 
    
    :param assessment_df: dataframe assessment yang telah diproses.
    :type assessment_df: pd.DataFrame
    :return: None
    """

    log_progress("Memulai proses penyimpanan data yang telah diproses.")

    if assessment_df.empty:
        log_progress("Data assessment kosong. Proses penyimpanan dihentikan.")
        raise ValueError("Data assessment tidak boleh kosong.")
    try:
        assessment_df.to_csv('./data/assessment_processed.csv', index=False)
    except Exception as e:
        log_progress(f"Gagal menyimpan data: {e}")
        raise
    log_progress("Data yang telah diproses berhasil disimpan.")