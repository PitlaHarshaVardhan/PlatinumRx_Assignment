# PlatinumRx Data Analyst Portfolio

Welcome to my Data Analyst submission for PlatinumRx. This repository showcases my ability to manipulate and extract insights from data using SQL, Spreadsheets, and Python.

## 📁 Repository Structure

```text
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql    # Schema and Mock Data for Part A
│   ├── 02_Hotel_Queries.sql         # Solutions for Part A (Questions 1-5)
│   ├── 03_Clinic_Schema_Setup.sql   # Schema and Mock Data for Part B
│   └── 04_Clinic_Queries.sql        # Solutions for Part B (Questions 1 & 3)
├── Spreadsheets/
│   └── README_Spreadsheet_Instructions.md # Detailed Excel formulas and methodology
├── Python/
│   ├── 01_Time_Converter.py         # Script for converting minutes to hrs/mins
│   └── 02_Remove_Duplicates.py      # Script to cleanly remove duplicate characters
└── README.md                        # Project documentation
```

## 🛠️ Phases & Approach

### Phase 1: Database Management (SQL)
- **Design:** Robust schema created with Primary and Foreign Keys connecting Users, Bookings, Items, and Clinics.
- **Analysis:** Queries heavily utilize `JOIN`s, aggregations (`SUM`, `GROUP BY`), and filtering (`HAVING`).
- **Advanced Logic:** Addressed complex ranking requirements ("most/least ordered", "2nd highest bill") using Window Functions like `RANK()` and `DENSE_RANK()`. This approach accurately handles data even in the presence of ties.
- *How to run:* Scripts use standard ANSI SQL syntax (with PostgreSQL-friendly Window functions) and can be executed sequentially in pgAdmin, DBeaver, or MySQL Workbench.

### Phase 2: Spreadsheet Data Analysis
- **Data Structuring:** Steps provided to integrate disjointed `ticket` and `feedback` datasets using `VLOOKUP`/`XLOOKUP`.
- **Temporal Analysis:** Implemented `COUNTIFS` arrays with Date tracking (`INT()` to extract calendar days) and Time tracking (`HOUR()` to extract hours of exactly when operations occurred).
- *View Instructions:* Navigate to the `Spreadsheets/` directory to see the step-by-step logic map.

### Phase 3: Programming Logic (Python)
- **Time Converter:** Implements floor division `//` and modulo `%` for exact conversion without relying on heavy external datetime libraries.
- **Duplicate Removal:** Designed iteratively with a strict `in` string check, ensuring original order is completely preserved (unlike using sets).
- **Edge cases:** Both scripts check variable types to defensively handle errant input (e.g. negative numbers, empty strings).
- *How to run:* Execute scripts natively directly via the console:
  ```bash
  python Python/01_Time_Converter.py
  python Python/02_Remove_Duplicates.py
  ```

---
*Created per assignment guidelines. Mock datasets are populated to verify query behavior.*
