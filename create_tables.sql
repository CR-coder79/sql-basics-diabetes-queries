-- =============================================================================
-- create_tables.sql - Table for the Pima Indians diabetes data
-- =============================================================================
-- What I did: Created one table with a column for each variable in the CSV.
-- Why: Giving each column a type (INTEGER or REAL) means SQLite does maths on
--   numbers rather than text.

CREATE TABLE diabetes (
    Pregnancies              INTEGER,
    Glucose                  INTEGER,  -- plasma glucose 2 hours after a glucose drink (mg/dL)
    BloodPressure            INTEGER,  -- diastolic blood pressure (mmHg)
    SkinThickness            INTEGER,  -- triceps skinfold (mm)
    Insulin                  INTEGER,  -- 2-hour serum insulin (mu U/ml)
    BMI                      REAL,     -- body mass index (kg/m2)
    DiabetesPedigreeFunction REAL,     -- score for family history of diabetes
    Age                      INTEGER,  -- years
    Outcome                  INTEGER   -- 1 = diabetes, 0 = no diabetes
);
