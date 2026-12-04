
import pandas as pd
import sqlite3
from pathlib import Path
import re

# Get project directory
BASE_DIR = Path(__file__).resolve().parent.parent

# Define file paths
CSV_PATH = BASE_DIR / "data" / "life_expectancy_raw.csv"
DB_PATH = BASE_DIR / "life_expectancy.db"

# Check if CSV exists
if not CSV_PATH.exists():
    raise FileNotFoundError(f"Dataset not found: {CSV_PATH}")

# Read the CSV file
print("Reading WHO dataset...")

df = pd.read_csv(CSV_PATH)

# Clean column names
def clean_column_name(column):
    column = column.strip().lower()
    column = re.sub(r"[^a-z0-9]+", "_", column)
    return column.strip("_")

df.columns = [clean_column_name(col) for col in df.columns]

# Clean text columns
df["country"] = df["country"].str.strip()
df["status"] = df["status"].str.strip()

# Convert numeric columns safely
for column in df.columns:
    if column not in ["country", "status"]:
        df[column] = pd.to_numeric(df[column], errors="coerce")

# Remove completely empty rows only
df.dropna(how="all", inplace=True)

print("Dataset loaded successfully!")
print("Total rows:", len(df))
print("Total columns:", len(df.columns))

print("\nCleaned column names:")
print(df.columns.tolist())

# Connect to SQLite database
print("\nCreating SQLite database...")

conn = sqlite3.connect(DB_PATH)

# Store dataset in SQLite
df.to_sql(
    "life_expectancy_data",
    conn,
    if_exists="replace",
    index=False
)

# Verify database
result = pd.read_sql_query(
    "SELECT * FROM life_expectancy_data LIMIT 10",
    conn
)

print("\nDatabase verification:")
print(result.to_string(index=False))

# Check total records
count = pd.read_sql_query(
    "SELECT COUNT(*) AS total_records FROM life_expectancy_data",
    conn
)

print("\nTotal records in database:")
print(count)

conn.close()

print("\nSQLite database created successfully!")
