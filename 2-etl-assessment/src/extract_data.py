import pandas as pd
from src.cleaning_data import clean_data
from src.logging import log_progress

def extract_date(assessment_data, city_data):
    """
    Fungsi ini melakukan ekstraksi data dari file CSV dan mengembalikan
    dua DataFrame yaitu assessment_df_cleaned dan master_df.
    
    :param assessment_data: Raw data asset assessment dalam format CSV
    :param city_data: City data dalam format CSV
    :return: assessment_df_cleaned, master_df
    """

    log_progress("Memulai proses ekstraksi data.")

    # membaca data dari file CSV menggunakan pandas
    master_df = pd.read_csv(city_data)
    assessment_df = pd.read_csv(assessment_data)

    # membersihkan data assessment menggunakan fungsi clean_data
    assessment_df_cleaned = clean_data(assessment_df, master_df)

    log_progress("Extraksi data selesai dilakukan.")

    return assessment_df_cleaned, master_df