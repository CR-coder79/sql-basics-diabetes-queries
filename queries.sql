-- =============================================================================
-- queries.sql - My first SQL queries on a real health data set
-- =============================================================================
-- The data: 768 women of Pima heritage aged 21 or over, tested for diabetes.
-- Skills practised: SELECT, WHERE, ORDER BY, GROUP BY, HAVING, CASE, COUNT,
--   AVG, ROUND.


-- Query 1: How many women are in the data, and how many have diabetes?
-- What I did: Counted all rows, and added up the Outcome column (1 = diabetes).
-- Why: The first thing to know about any data set is how big it is.
SELECT COUNT(*)                         AS women,
       SUM(Outcome)                     AS with_diabetes,
       ROUND(100.0 * AVG(Outcome), 1)   AS percent_with_diabetes
FROM diabetes;
-- How I checked the results: 768 rows matches the CSV file.


-- Query 2: Average measurements for women with and without diabetes
-- What I did: Grouped by Outcome and averaged the main measurements.
-- Why: GROUP BY splits the data into groups so each group gets its own average.
SELECT Outcome,
       COUNT(*)                 AS women,
       ROUND(AVG(Glucose), 1)   AS avg_glucose,
       ROUND(AVG(BMI), 1)       AS avg_bmi,
       ROUND(AVG(Age), 1)       AS avg_age
FROM diabetes
GROUP BY Outcome;
-- Issues I came across: see Query 3 - some zeros are really missing values,
--   which pull these averages down.


-- Query 3: Data check - how many impossible zero values are there?
-- What I did: Counted rows where a measurement is 0.
-- Why: A glucose, blood pressure or BMI of 0 is impossible in a living person,
--   so these zeros must mean "not measured". Spotting this is an important
--   data quality lesson.
SELECT SUM(CASE WHEN Glucose = 0 THEN 1 ELSE 0 END)       AS glucose_zero,
       SUM(CASE WHEN BloodPressure = 0 THEN 1 ELSE 0 END) AS blood_pressure_zero,
       SUM(CASE WHEN SkinThickness = 0 THEN 1 ELSE 0 END) AS skin_thickness_zero,
       SUM(CASE WHEN Insulin = 0 THEN 1 ELSE 0 END)       AS insulin_zero,
       SUM(CASE WHEN BMI = 0 THEN 1 ELSE 0 END)           AS bmi_zero
FROM diabetes;


-- Query 4: Averages again, ignoring the impossible zeros
-- What I did: Used WHERE to keep only real measurements before averaging.
-- Why: To see how much the zeros were distorting Query 2.
SELECT Outcome,
       ROUND(AVG(Glucose), 1) AS avg_glucose,
       ROUND(AVG(BMI), 1)     AS avg_bmi
FROM diabetes
WHERE Glucose > 0 AND BMI > 0
GROUP BY Outcome;


-- Query 5: Diabetes by age group
-- What I did: Used CASE to put each woman into an age band, then grouped.
-- Why: Age is continuous, so bands make it easier to see a pattern in a table.
SELECT CASE
           WHEN Age < 30 THEN '21-29'
           WHEN Age < 40 THEN '30-39'
           WHEN Age < 50 THEN '40-49'
           ELSE '50+'
       END                              AS age_group,
       COUNT(*)                         AS women,
       ROUND(100.0 * AVG(Outcome), 1)   AS percent_with_diabetes
FROM diabetes
GROUP BY age_group
ORDER BY age_group;


-- Query 6: Diabetes by BMI category (NHS categories)
-- What I did: Grouped women into the NHS BMI categories, leaving out BMI = 0.
-- Why: To see whether diabetes is more common at higher BMI.
SELECT CASE
           WHEN BMI < 18.5 THEN '1 Underweight'
           WHEN BMI < 25   THEN '2 Healthy weight'
           WHEN BMI < 30   THEN '3 Overweight'
           ELSE '4 Obese'
       END                              AS bmi_category,
       COUNT(*)                         AS women,
       ROUND(100.0 * AVG(Outcome), 1)   AS percent_with_diabetes
FROM diabetes
WHERE BMI > 0
GROUP BY bmi_category
ORDER BY bmi_category;


-- Query 7: The 10 highest glucose readings
-- What I did: Sorted by glucose from highest to lowest and kept the top 10.
-- Why: Practising ORDER BY and LIMIT.
SELECT Age, Glucose, BMI, Outcome
FROM diabetes
ORDER BY Glucose DESC
LIMIT 10;


-- Query 8: Number of pregnancies with at least 20 women, and their diabetes rate
-- What I did: Grouped by number of pregnancies and used HAVING to drop small groups.
-- Why: HAVING filters groups after GROUP BY (WHERE filters rows before it);
--   very small groups give unreliable percentages.
SELECT Pregnancies,
       COUNT(*)                         AS women,
       ROUND(100.0 * AVG(Outcome), 1)   AS percent_with_diabetes
FROM diabetes
GROUP BY Pregnancies
HAVING COUNT(*) >= 20
ORDER BY Pregnancies;
