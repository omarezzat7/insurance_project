--Q4 If a new customer is a smoker, female, BMI 28, age 35 , estimate expected charges.

--predicted charges ŷ=β0​+β1​(x1) . in this case it's the smoking.

WITH baseline AS (
    SELECT AVG(charges) AS base_charge
    FROM insurance_charges
    WHERE smoker = 'no'
      AND sex = 'female'
      AND age BETWEEN 33 AND 37
      AND bmi BETWEEN 27 AND 29
),
smoking_additional AS (
    SELECT 
        AVG(CASE WHEN smoker='yes' THEN charges END) -
        AVG(CASE WHEN smoker='no' THEN charges END) 
        AS premium
    FROM insurance_charges
)
SELECT base_charge + premium AS predicted_charge
FROM baseline, smoking_additional

/*

Here's the breakdown:

-Baseline charge (non-smoking female, age 33–37, BMI 27–29): average from similar non-smokers.
-Smoking premium (average difference between smokers and non-smokers): added to baseline.
-Predicted charge: $29,176.52 for a 35-year-old female smoker with BMI 28.
-Assumptions: additive effect of smoking, no interaction with age/BMI/sex, premium computed across all data.
-Caveat: premium may be biased if smokers differ systematically from non-smokers in age/BMI.

RESULTS:

[ { "predicted_charge": "29176.5151882214663659" } ]

*/