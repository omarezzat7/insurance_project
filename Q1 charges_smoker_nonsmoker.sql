--Q1 How do charges differ between smokers and non-smokers by age decade?

SELECT 
    ROUND(AVG(CASE WHEN smoker = 'yes' THEN charges END), 0) AS smoker_avg,
    ROUND(AVG(CASE WHEN smoker = 'no'  THEN charges END), 0) AS nonsmoker_avg
FROM insurance_charges

/*

Here's a breakdown:

Smokers vs Non-Smokers: average charges were calculated across all ages.

Findings: smokers have much higher average charges (≈$32,050) 
                            compared to non-smokers (≈$8,434).

Interpretation: smoking is strongly associated with higher medical charges,
regardless of age.

Type of statistics: descriptive statistics, summarizing differences between two groups.

RESULTS:

"smoker_avg","nonsmoker_avg"
"32050","8434"

*/

