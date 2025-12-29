# SQL practice scripts (SQLite)

This folder contains small SQL scripts you can run against a local SQLite database (`practice.db`).

## Requirements
- macOS Terminal
- SQLite CLI (already included on macOS)

## How to run

From the folder that contains `practice.db` and the `sql/` folder:

### 1) Create data
```bash
sqlite3 practice.db < sql/01_data.sql
```

### 2) Daily revenue (GROUP BY)
```bash
sqlite3 practice.db < sql/02_daily.sql
```

### 3) Daily revenue + running total (SUM OVER)
```bash
sqlite3 practice.db < sql/03_running.sql
```

### 4) Rolling 2-day sum/avg
```bash
sqlite3 practice.db < sql/04_rolling_2d.sql
```

### 5) Rolling 7-day sum/avg
```bash
sqlite3 practice.db < sql/05_rolling_7d.sql
```

### 6) Late arriving data simulation (adds a late order, then prints rolling 7-day metrics)
```bash
sqlite3 practice.db < sql/06_late_arrival.sql
```

## Notes
- Scripts use a date spine (recursive CTE) so dates with **0** revenue still appear.
- `COALESCE(amount, 0)` ensures NULL amounts behave like 0.
