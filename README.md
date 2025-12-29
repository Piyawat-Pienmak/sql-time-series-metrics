# SQL Time-Series Metrics (SQLite)

A small, reproducible SQL practice project demonstrating **time-series analytics patterns** in SQLite:
- Daily aggregation (**GROUP BY**)
- **Date spine** (show missing days as 0)
- **Running total** (window functions: `SUM() OVER`)
- **Rolling windows** (2-day and 7-day: `ROWS BETWEEN ...`)
- **Late-arriving data** (backfill effect)

## What you’ll learn / demonstrate
- How `GROUP BY` **reduces rows** (daily revenue)
- How window functions (`OVER`) **keep rows** and add computed columns (running/rolling metrics)
- Why a date spine is needed for charts to avoid missing dates
- How `COALESCE` prevents NULLs from breaking metrics
- How late-arriving records change historical metrics (and why backfills matter)

## Quick demo

**First-time setup (required once):**
```bash
sqlite3 practice.db < sql/01_data.sql
```

### Demo 1 — Running total
```bash
sqlite3 practice.db < sql/03_running.sql
```

![Running total](assets/running.png)

### Demo 2 — Rolling 7-day
```bash
sqlite3 practice.db < sql/05_rolling_7d.sql
```

![Rolling 7-day](assets/rolling_7d.png)

> Tip: After you’ve run `sql/01_data.sql` once, you can re-run `03` and `05` anytime without reloading data.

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

### 6) Late arriving data simulation
Adds a late PAID order on an older date, then prints updated rolling 7-day metrics.

```bash
sqlite3 practice.db < sql/06_late_arrival.sql
```

## Script map
- `sql/01_data.sql` — Create `orders` + insert sample data (includes NULL amount + canceled order)
- `sql/02_daily.sql` — Daily revenue with `GROUP BY`
- `sql/03_running.sql` — Date spine + running total with `SUM(...) OVER (ORDER BY ...)`
- `sql/04_rolling_2d.sql` — Rolling 2-day sum/avg with window frames
- `sql/05_rolling_7d.sql` — Rolling 7-day sum/avg with window frames
- `sql/06_late_arrival.sql` — Simulate late-arriving data/backfill impact

## Notes
- Scripts use a **date spine** (recursive CTE) so dates with **0** revenue still appear.
- `COALESCE(amount, 0)` ensures NULL amounts behave like 0 in metrics.
