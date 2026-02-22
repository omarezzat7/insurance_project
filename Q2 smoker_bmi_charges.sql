--Q2 Within smokers and non-smokers, how does BMI relate to charges (by BMI buckets)?

SELECT
    ROUND(AVG(CASE WHEN smoker = 'yes' THEN charges END), 0) AS smoker_avg,
    ROUND(AVG(CASE WHEN smoker = 'no' THEN charges END), 0) AS nonsmoker_avg,
    x.bmi_category
FROM (
    SELECT 
        CASE 
            WHEN bmi < 18.5 THEN 'Underweight'
            WHEN BMI BETWEEN 18.5 AND 24.9 THEN 'Normal'
            WHEN BMI BETWEEN 25 AND 30 THEN 'Overweight'
            ELSE 'Obese'
        END AS bmi_category,
        smoker,
        charges
    FROM insurance_charges
    ) x
GROUP BY
    bmi_category

/*

Here's a breakdown:

BMI vs Charges within smoking groups: averages were calculated for smokers and non-smokers

Findings: as BMI increases, average charges rise for both groups.
Smokers consistently have much higher charges than non-smokers,
and the increase is especially dramatic for the obese category (≈$41.7k vs $8.9k).

Interpretation: higher BMI leads to higher charges, and smoking amplifies this effect 
the combination of smoking and obesity is associated with the largest increase in costs.

Type of statistics: descriptive statistics, using grouped averages
to show the relationship between categorical (BMI buckets) and continuous
(charges) variables stratified by smoking status.

RESULTS:

[
  {
    "smoker_avg": "18810",
    "nonsmoker_avg": "5533",
    "bmi_category": "Underweight"
  },
  {
    "smoker_avg": "19942",
    "nonsmoker_avg": "7600",
    "bmi_category": "Normal"
  },
  {
    "smoker_avg": "22491",
    "nonsmoker_avg": "8241",
    "bmi_category": "Overweight"
  },
  {
    "smoker_avg": "41693",
    "nonsmoker_avg": "8873",
    "bmi_category": "Obese"
  }
]

*/
