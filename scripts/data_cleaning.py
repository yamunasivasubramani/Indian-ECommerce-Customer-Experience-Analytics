"""
data_cleaning.py
E-commerce Customer Experience Analytics — Data Cleaning & PostgreSQL Load Script
Author: Yamuna Sivasubramani

Loads the raw survey CSV, profiles it, cleans it, and loads it into a
PostgreSQL database table ready for SQL analysis and Power BI reporting.
"""

import os
import logging
import numpy as np
import pandas as pd
from sqlalchemy import create_engine

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------
RAW_DATA_PATH = "data/e-commerce_data.csv"
DB_TABLE_NAME = "ecommerce_data"

# Database credentials — read from environment variables, never hardcoded.
# Set these before running (PowerShell example):
#   $env:DB_USER="postgres"
#   $env:DB_PASSWORD="your_password"
#   $env:DB_HOST="localhost"
#   $env:DB_PORT="5432"
#   $env:DB_NAME="ecommerce_bi_project"
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_NAME = os.getenv("DB_NAME", "ecommerce_bi_project")

# ---------------------------------------------------------------------------
# Logging setup
# ---------------------------------------------------------------------------
os.makedirs("docs", exist_ok=True)
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s",
    handlers=[
        logging.FileHandler("docs/pipeline_log.txt"),
        logging.StreamHandler(),
    ],
)
logger = logging.getLogger(__name__)


def load_raw_data(path: str) -> pd.DataFrame:
    """Load the raw survey CSV into a DataFrame."""
    logger.info(f"Loading raw dataset from {path}")
    df = pd.read_csv(path)
    logger.info(f"Loaded {len(df)} rows and {len(df.columns)} columns")
    return df


def profile_data(df: pd.DataFrame) -> None:
    """Log basic data quality stats before cleaning."""
    logger.info("----- Data Profiling -----")
    logger.info(f"Shape: {df.shape}")
    logger.info(f"Duplicate rows: {df.duplicated().sum()}")

    null_counts = df.isnull().sum()
    nulls = null_counts[null_counts > 0]
    if len(nulls) > 0:
        logger.info(f"Columns with missing values:\n{nulls}")
    else:
        logger.info("No missing values found.")


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    """Standardize columns, remove duplicates, and handle missing values."""
    logger.info("----- Cleaning Data -----")
    initial_rows = len(df)

    # Standardize column names: lowercase, underscores instead of spaces
    df.columns = (
        df.columns.str.strip()
        .str.lower()
        .str.replace(" ", "_")
        .str.replace(r"[^\w]", "", regex=True)
    )

    # Remove exact duplicate rows
    df = df.drop_duplicates()
    logger.info(f"Removed {initial_rows - len(df)} duplicate rows")

    # Strip whitespace from text columns
    text_cols = df.select_dtypes(include="object").columns
    for col in text_cols:
        df[col] = df[col].astype(str).str.strip()

    # Fill missing numeric values with the column median
    numeric_cols = df.select_dtypes(include=np.number).columns
    for col in numeric_cols:
        if df[col].isnull().sum() > 0:
            median_val = df[col].median()
            df[col] = df[col].fillna(median_val)
            logger.info(f"Filled missing values in '{col}' with median ({median_val})")

    # Fill missing categorical values with 'Unknown'
    for col in text_cols:
        df[col] = df[col].replace("nan", "Unknown").fillna("Unknown")

    logger.info(f"Final cleaned shape: {df.shape}")
    return df


def load_to_postgres(df: pd.DataFrame, table_name: str) -> None:
    """Load the cleaned DataFrame into a PostgreSQL table."""
    logger.info(f"----- Loading data into PostgreSQL table '{table_name}' -----")
    connection_string = (
        f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    )
    engine = create_engine(connection_string)

    try:
        df.to_sql(table_name, engine, if_exists="replace", index=False)
        logger.info(f"Successfully loaded {len(df)} rows into '{table_name}'")
    except Exception as e:
        logger.error(f"Failed to load data into PostgreSQL: {e}")
        raise
    finally:
        engine.dispose()


def main():
    df = load_raw_data(RAW_DATA_PATH)
    profile_data(df)
    df_clean = clean_data(df)
    load_to_postgres(df_clean, DB_TABLE_NAME)
    logger.info("Pipeline completed successfully.")


if __name__ == "__main__":
    main()
