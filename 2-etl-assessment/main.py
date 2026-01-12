from src.extract_data import extract_date
from src.validate_data import validate_data
from src.transform_data import transform_data
from src.load_data import load_data
from src.logging import log_progress
from datetime import datetime

city_data = './data/City_Indonesia.csv'
assessment_data = './data/Assessment_Data_Asset_Dummy.csv'


start_time = datetime.now()
log_progress("Memulai proses ETL.")
extracted_data = extract_date(assessment_data, city_data)
assessment_df_cleaned, master_df = extracted_data
validate_data(master_df, assessment_df_cleaned)
transformed_data = transform_data(assessment_df_cleaned, master_df)
load_data(transformed_data)
log_progress("Proses ETL selesai.")
end_time = datetime.now()
log_progress(f"Total waktu eksekusi ETL: {end_time - start_time}")