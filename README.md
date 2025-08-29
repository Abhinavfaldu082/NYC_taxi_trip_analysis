# NYC Taxi Trip Optimization Analysis

This project is an in-depth analysis of the NYC Yellow Taxi dataset, focusing on identifying patterns to help drivers maximize their efficiency and earnings. The final deliverable is an interactive "Driver's Guide" dashboard that provides actionable, data-driven recommendations.

### Business Problem

The NYC Taxi and Limousine Commission (TLC) aims to help its drivers operate more efficiently. Drivers need to know where to find passengers and when to drive to maximize their income, especially with competition from ride-sharing services. This project tackles the problem by analyzing a massive trip dataset to uncover the "pulse" of the city.

---

### 🛠️ Technical Stack

- **Database:** PostgreSQL
- **Data Processing:** Python (Pandas, PyArrow)
- **Data Analysis:** SQL
- **Data Visualization:** Tableau

---

### 📋 Project Workflow

1.  **Data Acquisition & Cleaning:** Acquired a large-scale dataset of over 2.9 million trips for January 2024 in Parquet format. A Python script was engineered to clean the data by removing anomalous trips (e.g., zero distance/duration) and outliers.
2.  **Feature Engineering:** Created new, insightful columns using Python, including `trip_duration_minutes`, `pickup_hour`, `pickup_day_of_week`, and `tip_percentage`, to enable deeper analysis.
3.  **Database Loading:** Developed a Python script to load the cleaned and enriched CSV into a PostgreSQL database, creating a robust environment for complex SQL queries.
4.  **SQL & Python Analysis:** Executed SQL queries to identify high-level trends like hourly demand and geographic hotspots. Used Python to analyze the correlation between trip characteristics and tipping behavior.
5.  **Interactive Visualization:** Developed a dynamic dashboard in Tableau to serve as an interactive guide for drivers, consolidating all key findings into an easy-to-use tool.

---

### 📊 Key Insights & Recommendations

- **Peak Earning Hours:** The highest trip volume occurs during the evening rush (4 PM - 7 PM). However, the highest _average fares_ occur late at night (12 AM - 3 AM), likely due to airport trips and lower traffic.

  - **Recommendation:** Drivers can choose between high volume (evening) or high value (late night) shifts based on their preference.

- **Tipping Behavior:** Credit card payments are strongly correlated with higher recorded tips (average >15%), whereas cash trips show 0% recorded tips.

  - **Recommendation:** The dashboard allows drivers to see which areas and times have a higher proportion of credit card payments, potentially leading to higher overall earnings.

- **Geographic Hotspots:** The dashboard clearly identifies the Top 10 `PULocationID`s (Pickup Location IDs), with areas in Midtown Manhattan consistently dominating the list.
  - **Recommendation:** During off-peak hours, drivers should reposition themselves to these high-traffic zones to minimize idle time.

---

### 🚀 Live Dashboard

**[➡️ View the Interactive "Driver's Guide" on Tableau Public](https://public.tableau.com/app/profile/abhinav.faldu/viz/NYCTAXIANALYSIS_17564896196940/Dashboard1)**

---

### 📁 How to Run this Project Locally

1.  **Prerequisites:** Ensure you have Python, PostgreSQL, and Tableau installed.
2.  **Download Data:** Get the January 2024 Yellow Taxi data in Parquet format from the [NYC TLC website](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page).
3.  **Install Libraries:** `pip install pandas pyarrow sqlalchemy psycopg2-binary`
4.  **Clean Data:** Place the Parquet file in the `/data` folder and run the Jupyter Notebook `01-Data-Cleaning-and-Exploration.ipynb`.
5.  **Load to Database:** Create a PostgreSQL database named `nyc_taxi_db`, update the password in `load_taxi_data.py`, and run the script.
6.  **Visualize:** Open the `yellow_tripdata_2024-01_cleaned.csv` file in Tableau and build the dashboard.
