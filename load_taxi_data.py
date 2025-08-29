import pandas as pd
from sqlalchemy import create_engine
import time
from urllib.parse import quote_plus 

file_path = "data/cleaned_taxi_data.csv"
print(f"Reading cleaned data from '{file_path}'...")

df = pd.read_csv(
    file_path, parse_dates=["tpep_pickup_datetime", "tpep_dropoff_datetime"]
)

print("Data successfully read into memory.")
print(f"DataFrame contains {len(df)} rows.")


print("\nConnecting to the PostgreSQL database...")

db_user = "postgres"
db_password_raw = "Abhin@vFaldu9" 
db_host = "localhost"
db_port = "5432"
db_name = "nyc_taxi_db"
table_name = "trips"

db_password_encoded = quote_plus(db_password_raw)

try:
    engine = create_engine(
        f"postgresql://{db_user}:{db_password_encoded}@{db_host}:{db_port}/{db_name}"
    )

    start_time = time.time()
    print(f"Loading data into the '{table_name}' table. This can take a while...")   
    df.to_sql(table_name, engine, if_exists="replace", index=False, chunksize=10000)

    end_time = time.time()

    print("Data loaded successfully into PostgreSQL!")
    print(f"Operation took {((end_time - start_time) / 60):.2f} minutes.")

except Exception as e:
    print(f"An error occurred: {e}")
