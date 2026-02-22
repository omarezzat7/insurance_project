--Q3 How does BMI relate to age , are older people more likely to have higher BMI?

SELECT
    age_category,
    COUNT(CASE WHEN bmi >= 30 THEN 1 END) * 100.0 / COUNT(*) AS obese_percentage
FROM (
    SELECT
        CASE
            WHEN age BETWEEN 0 AND 12 THEN 'Child'
            WHEN age BETWEEN 13 AND 20 THEN 'Teen'
            WHEN age BETWEEN 21 AND 50 THEN 'Adult'
            ELSE 'Old'
        END AS age_category,
        bmi
    FROM insurance_charges
) t
GROUP BY age_category
ORDER BY obese_percentage DESC;

/*

Here's a breakdown:

Age vs BMI: grouped people into age categories (Child, Teen, Adult, Old) 
and calculated the % with BMI ≥ 30 (obese).

Results:
[
  {
    "age_category": "Old",
    "obese_percentage": "61.5168539325842697"
  },
  {
    "age_category": "Teen",
    "obese_percentage": "52.4096385542168675"
  },
  {
    "age_category": "Adult",
    "obese_percentage": "49.1421568627450980"
  }
]

Old: ≈61.5% obese
Teen: ≈52.4% obese
Adult: ≈49.1% obese

Interpretation: older individuals in this dataset are more likely to have higher BMI,
supporting a positive association between age and obesity.
Type of statistics: this is descriptive statistics with cross-tabulation / proportion analysis,
used to summarize relationships between categorical variables.

*/