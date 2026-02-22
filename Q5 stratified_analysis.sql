/*
Q5 For each region × age_decade × sex cell,
compute the smoking premium (smoker avg − non-smoker avg),
and rank cells by absolute and percentage premium. 
Identify the top 5 most impacted cells.
*/

WITH base as (
    SELECT
        region,
        FLOOR(age/10)*10 as age_decade,
        sex,
        smoker,
        charges
    FROM
        insurance_charges),
average_charges AS (
    SELECT
        region,
        age_decade,
        sex,
        AVG(CASE WHEN smoker = 'yes' then charges END) as smoker_avg,
        AVG(CASE WHEN smoker = 'no' then charges END) as nonsmoker_avg
    FROM
        base
    GROUP BY
        region,
        age_decade,
        sex
    ),
premium as (
    SELECT
        region,
        age_decade,
        sex,
        ROUND(smoker_avg - nonsmoker_avg, 0) AS smoker_premium,
        ROUND(((smoker_avg-nonsmoker_avg)/nonsmoker_avg) ,0)AS premium_percentage
    FROM
        average_charges
    WHERE
        smoker_avg - nonsmoker_avg is not null AND
        ((smoker_avg-nonsmoker_avg)*nonsmoker_avg) is not null
)

SELECT 
    *,
    RANK() OVER (ORDER BY ABS(smoker_premium) DESC) AS rank_by_absolute,
    DENSE_RANK() OVER (ORDER BY ABS(premium_percentage) DESC) AS rank_by_percentage
FROM premium
LIMIT 5

/*

Here’s a concise breakdown of the results:

-Smoking premiums vary significantly by age and region.
-Highest absolute premiums occur among individuals in their 60s,
especially in the Southwest (both males and females ~$34K).

-This reflects already high baseline healthcare costs at older ages,
with smoking adding a large dollar amount but relatively small percentage increase (2–3%).
Highest percentage premium is seen in Southeast males in their teens (17%),
followed by Southwest males in their 20s (10%).
This suggests smoking has a much stronger proportional impact at younger ages,
where baseline costs are lower.

Regional pattern:

Southwest dominates in absolute dollar impact.
Southeast shows stronger relative (percentage) impact.
Overall, smoking increases costs across all groups, but the financial impact differs:

Older groups → highest dollar burden

Younger groups → highest relative risk impact

RESULTS:

[
  {
    "region": "southwest",
    "age_decade": 60,
    "sex": "male",
    "smoker_premium": "34453",
    "premium_percentage": "2",
    "rank_by_absolute": "1",
    "rank_by_percentage": "9"
  },
  {
    "region": "southwest",
    "age_decade": 60,
    "sex": "female",
    "smoker_premium": "34434",
    "premium_percentage": "3",
    "rank_by_absolute": "2",
    "rank_by_percentage": "8"
  },
  {
    "region": "southeast",
    "age_decade": 10,
    "sex": "male",
    "smoker_premium": "33709",
    "premium_percentage": "17",
    "rank_by_absolute": "3",
    "rank_by_percentage": "1"
  },
  {
    "region": "southwest",
    "age_decade": 20,
    "sex": "male",
    "smoker_premium": "30106",
    "premium_percentage": "10",
    "rank_by_absolute": "4",
    "rank_by_percentage": "2"
  },
  {
    "region": "southeast",
    "age_decade": 60,
    "sex": "male",
    "smoker_premium": "29447",
    "premium_percentage": "2",
    "rank_by_absolute": "5",
    "rank_by_percentage": "9"
  }
]
*/