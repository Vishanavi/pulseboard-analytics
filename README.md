# PulseBoard Analytics

## Project Overview
PulseBoard Analytics is a data analysis project based on the WHO Life Expectancy dataset. It explores life expectancy patterns across countries using Python, Pandas, and SQL.

## Dataset
- Source: WHO Life Expectancy Dataset
- Records: 2,938
- Columns: 22

## Technologies Used
- Python
- Pandas
- SQLite
- SQL
- DB Browser for SQLite

## Project Structure

```text
pulseboard-analytics/
│
├── data/
│   └── life_expectancy_raw.csv
│
├── scripts/
│   └── load_data.py
│
├── sql/
│   └── week1_queries.sql
│
├── findings.md
├── life_expectancy.db
└── README.md
```

## Analysis Performed
- Dataset inspection and cleaning
- SQLite database creation
- Top 10 countries by average life expectancy
- Bottom 10 countries by average life expectancy
- Developed vs developing country comparison
- Schooling and GDP analysis
- Health indicator analysis

## Key Findings
Refer to [findings.md](findings.md) for detailed findings.

## How to Run

1. Install Python.
2. Install Pandas using:

```bash
python -m pip install pandas
```

3. Run the data loading script:

```bash
python scripts/load_data.py
```

## Author
Vishanavi
