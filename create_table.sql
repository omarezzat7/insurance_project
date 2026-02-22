CREATE DATABASE insurance;

CREATE TABLE insurance_charges (
    age INT,
    sex VARCHAR,
    BMI DECIMAL,
    children INT,
    smoker varchar(10),
    region VARCHAR(50),
    charges NUMERIC(10,2)
);

\copy insurance_charges FROM 'C:\projects\SQL\4_insurance\insurance.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY insurance_charges
FROM 'C:\projects\SQL\4_insurance\insurance.csv'
DELIMITER ','
CSV HEADER;

SELECT *
from insurance_charges
limit 10;