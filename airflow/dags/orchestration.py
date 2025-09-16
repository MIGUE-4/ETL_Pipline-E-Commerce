from airflow.decorators import dag, task
from src import config
from src.extract import extract
from src.load import load
from sqlalchemy import create_engine
from pathlib import Path
from datetime import datetime
import pickle
import tempfile

@dag(
    schedule=None,                # no automatic schedule (manual run)
    start_date=datetime(2024, 1, 1),
    catchup=False,
    tags=["etl"]
)
def manage_flow():

    @task
    def connect():
        # Create the database file if it doesn't exist
        Path(config.SQLITE_BD_ABSOLUTE_PATH).touch(exist_ok=True)
        return config.SQLITE_BD_ABSOLUTE_PATH  # return path

    @task
    def extraction():
        csv_folder = config.DATASET_ROOT_PATH
        public_holidays_url = config.PUBLIC_HOLIDAYS_URL
        csv_table_mapping = config.get_csv_to_table_mapping()

        # Extract datasets (dict of DataFrames)
        csv_dataframes = extract(csv_folder, csv_table_mapping, public_holidays_url)

        # Save to a temporary pickle file
        tmp_path = Path(tempfile.gettempdir()) / "datasets.pkl"
        
        with open(tmp_path, "wb") as f:
            pickle.dump(csv_dataframes, f)

        return str(tmp_path)  # only return the path

    @task
    def loading_data(dataset_path, db_path):
        # Load datasets back from pickle
        with open(dataset_path, "rb") as f:
            datasets = pickle.load(f)

        engine = create_engine(f"sqlite:///{db_path}", echo=False)
        
        load(data_frames=datasets, database=engine)

    db_path = connect()
    dataset_path = extraction()

    loading_data(dataset_path, db_path)


manage_flow()
