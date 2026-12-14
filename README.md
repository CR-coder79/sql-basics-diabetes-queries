# SQL basics: diabetes in the Pima Indians data set

**Learning path: SQL 1 of 3** · next: [joins](https://github.com/CR-coder79/sql-joins-liver-clinic-visits)

My first SQL project. I loaded a small, well-known health data set into a SQLite database and wrote eight queries to answer simple questions about who has diabetes.

## The question

Which groups of women in this data set are most likely to have diabetes?

## What I found

- 268 of 768 women (34.9%) had diabetes.
- Women with diabetes had higher average glucose (141 vs 110 mg/dL), BMI (35.1 vs 30.3) and age (37 vs 31).
- Diabetes rose steeply with BMI: 6.9% of women at a healthy weight, compared with 46.4% of women with obesity.
- It also rose with age, from 21% in women in their twenties to 55% in their forties.
- **A data quality lesson:** many measurements were recorded as 0, which is impossible (for example 374 insulin values and 35 blood pressures). These are really missing values, and they pull averages down if you don't spot them (Queries 3 and 4).

## Skills practised

`SELECT` · `WHERE` · `ORDER BY` · `LIMIT` · `GROUP BY` · `HAVING` · `CASE` · `COUNT` / `SUM` / `AVG` · `ROUND`

## Files

| File | What it is |
|---|---|
| `create_tables.sql` | The table definition |
| `queries.sql` | The eight queries, each with comments on what I did and why |
| `run.py` | Loads the CSV into SQLite and runs every query |
| `data/diabetes.csv` | The data |
| `output/` | The result of each query as a CSV |

## How to run it

```bash
python run.py
```

Only Python is needed (SQLite comes with it).

## Data

Pima Indians Diabetes Database, originally from the US National Institute of Diabetes and Digestive and Kidney Diseases (Smith et al., 1988), via the [plotly datasets repository](https://github.com/plotly/datasets). 768 women of Pima heritage aged 21 and over.

Smith, J.W., Everhart, J.E., Dickson, W.C., Knowler, W.C. and Johannes, R.S. (1988) 'Using the ADAP learning algorithm to forecast the onset of diabetes mellitus', *Proceedings of the Annual Symposium on Computer Application in Medical Care*, pp. 261-265.
