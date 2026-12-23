CREATE DATABASE IF NOT EXISTS diabetes_sql_project;
USE diabetes_sql_project;

DROP TABLE IF EXISTS raw_diabetes_prediction;

CREATE TABLE raw_diabetes_prediction (
    record_id            INT AUTO_INCREMENT PRIMARY KEY,
    gender               VARCHAR(20) NOT NULL,
    age                  DOUBLE NOT NULL,
    hypertension         TINYINT NOT NULL,
    heart_disease        TINYINT NOT NULL,
    smoking_history      VARCHAR(30) NOT NULL,
    bmi                  DOUBLE NOT NULL,
    hba1c_level          DOUBLE NOT NULL,
    blood_glucose_level  INT NOT NULL,
    diabetes             TINYINT NOT NULL
);

USE diabetes_sql_project;

SELECT COUNT(*) AS total_rows FROM raw_diabetes_prediction;
SELECT * FROM raw_diabetes_prediction LIMIT 10;

CREATE TABLE clean_diabetes_cohort (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  gender VARCHAR(20),
  bmi_category VARCHAR(20),
  bmi DOUBLE,
  HbA1c_level DOUBLE,
  blood_glucose_level INT,
  diabetes INT,
  qc_outlier_flag TINYINT
);

INSERT INTO clean_diabetes_cohort (
  gender,
  bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  qc_outlier_flag
)
SELECT
  LOWER(TRIM(gender)) AS gender,
  CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi < 25.0 THEN 'Normal'
    WHEN bmi < 30.0 THEN 'Overweight'
    ELSE 'Obese'
  END AS bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  CASE
    WHEN bmi <= 0 OR bmi > 90 OR age < 0 OR age > 120 THEN 1
    ELSE 0
  END AS qc_outlier_flag
FROM raw_diabetes_prediction;


CREATE OR REPLACE VIEW v_analysis_cohort AS
SELECT *
FROM clean_diabetes_cohort
WHERE qc_outlier_flag = 0;



USE diabetes_sql_project;

SELECT
    CASE
        WHEN hba1c_level < 5.7 THEN 'Normal (<5.7)'
        WHEN hba1c_level < 6.5 THEN 'Prediabetes (5.7-6.4)'
        ELSE 'Diabetes range (>=6.5)'
    END AS hba1c_band,
    COUNT(*) AS n_patients,
    ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY hba1c_band
ORDER BY hba1c_band;




SELECT
  bmi_category,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY bmi_category
ORDER BY diabetes_pct DESC;




SELECT
  smoking_history AS smoking_status,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM raw_diabetes_prediction
GROUP BY smoking_history
ORDER BY n_patients DESC;

CREATE DATABASE IF NOT EXISTS diabetes_sql_project;
USE diabetes_sql_project;

DROP TABLE IF EXISTS raw_diabetes_prediction;

CREATE TABLE raw_diabetes_prediction (
    record_id            INT AUTO_INCREMENT PRIMARY KEY,
    gender               VARCHAR(20) NOT NULL,
    age                  DOUBLE NOT NULL,
    hypertension         TINYINT NOT NULL,
    heart_disease        TINYINT NOT NULL,
    smoking_history      VARCHAR(30) NOT NULL,
    bmi                  DOUBLE NOT NULL,
    hba1c_level          DOUBLE NOT NULL,
    blood_glucose_level  INT NOT NULL,
    diabetes             TINYINT NOT NULL
);

USE diabetes_sql_project;

SELECT COUNT(*) AS total_rows FROM raw_diabetes_prediction;
SELECT * FROM raw_diabetes_prediction LIMIT 10;

CREATE TABLE clean_diabetes_cohort (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  gender VARCHAR(20),
  bmi_category VARCHAR(20),
  bmi DOUBLE,
  HbA1c_level DOUBLE,
  blood_glucose_level INT,
  diabetes INT,
  qc_outlier_flag TINYINT
);

INSERT INTO clean_diabetes_cohort (
  gender,
  bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  qc_outlier_flag
)
SELECT
  LOWER(TRIM(gender)) AS gender,
  CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi < 25.0 THEN 'Normal'
    WHEN bmi < 30.0 THEN 'Overweight'
    ELSE 'Obese'
  END AS bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  CASE
    WHEN bmi <= 0 OR bmi > 90 OR age < 0 OR age > 120 THEN 1
    ELSE 0
  END AS qc_outlier_flag
FROM raw_diabetes_prediction;


CREATE OR REPLACE VIEW v_analysis_cohort AS
SELECT *
FROM clean_diabetes_cohort
WHERE qc_outlier_flag = 0;



USE diabetes_sql_project;

SELECT
    CASE
        WHEN hba1c_level < 5.7 THEN 'Normal (<5.7)'
        WHEN hba1c_level < 6.5 THEN 'Prediabetes (5.7-6.4)'
        ELSE 'Diabetes range (>=6.5)'
    END AS hba1c_band,
    COUNT(*) AS n_patients,
    ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY hba1c_band
ORDER BY hba1c_band;




SELECT
  bmi_category,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY bmi_category
ORDER BY diabetes_pct DESC;




SELECT
  smoking_history AS smoking_status,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM raw_diabetes_prediction
GROUP BY smoking_history
ORDER BY n_patients DESC;

CREATE DATABASE IF NOT EXISTS diabetes_sql_project;
USE diabetes_sql_project;

DROP TABLE IF EXISTS raw_diabetes_prediction;

CREATE TABLE raw_diabetes_prediction (
    record_id            INT AUTO_INCREMENT PRIMARY KEY,
    gender               VARCHAR(20) NOT NULL,
    age                  DOUBLE NOT NULL,
    hypertension         TINYINT NOT NULL,
    heart_disease        TINYINT NOT NULL,
    smoking_history      VARCHAR(30) NOT NULL,
    bmi                  DOUBLE NOT NULL,
    hba1c_level          DOUBLE NOT NULL,
    blood_glucose_level  INT NOT NULL,
    diabetes             TINYINT NOT NULL
);

USE diabetes_sql_project;

SELECT COUNT(*) AS total_rows FROM raw_diabetes_prediction;
SELECT * FROM raw_diabetes_prediction LIMIT 10;

CREATE TABLE clean_diabetes_cohort (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  gender VARCHAR(20),
  bmi_category VARCHAR(20),
  bmi DOUBLE,
  HbA1c_level DOUBLE,
  blood_glucose_level INT,
  diabetes INT,
  qc_outlier_flag TINYINT
);

INSERT INTO clean_diabetes_cohort (
  gender,
  bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  qc_outlier_flag
)
SELECT
  LOWER(TRIM(gender)) AS gender,
  CASE
    WHEN bmi < 18.5 THEN 'Underweight'
    WHEN bmi < 25.0 THEN 'Normal'
    WHEN bmi < 30.0 THEN 'Overweight'
    ELSE 'Obese'
  END AS bmi_category,
  bmi,
  HbA1c_level,
  blood_glucose_level,
  diabetes,
  CASE
    WHEN bmi <= 0 OR bmi > 90 OR age < 0 OR age > 120 THEN 1
    ELSE 0
  END AS qc_outlier_flag
FROM raw_diabetes_prediction;


CREATE OR REPLACE VIEW v_analysis_cohort AS
SELECT *
FROM clean_diabetes_cohort
WHERE qc_outlier_flag = 0;



USE diabetes_sql_project;

SELECT
    CASE
        WHEN hba1c_level < 5.7 THEN 'Normal (<5.7)'
        WHEN hba1c_level < 6.5 THEN 'Prediabetes (5.7-6.4)'
        ELSE 'Diabetes range (>=6.5)'
    END AS hba1c_band,
    COUNT(*) AS n_patients,
    ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY hba1c_band
ORDER BY hba1c_band;


SELECT
  bmi_category,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM v_analysis_cohort
GROUP BY bmi_category
ORDER BY diabetes_pct DESC;


SELECT
  smoking_history AS smoking_status,
  COUNT(*) AS n_patients,
  ROUND(100.0 * AVG(diabetes), 2) AS diabetes_pct
FROM raw_diabetes_prediction
GROUP BY smoking_history
ORDER BY n_patients DESC;


*.sql linguist-detectable=true
*.sql linguist-language=SQL


























