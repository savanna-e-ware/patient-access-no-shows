-- Process-improvement case study: baseline numbers for the charter
-- Run against noshows.duckdb (table stg_appointments, from 03_clean.sql)

-- PI1 Baseline: no-show rate for appointments booked 8+ days ahead
-- Related: A2 in 04_analysis.sql splits 8+ days into 3 buckets; this combines them into the one group the pilot targets.
SELECT
    COUNT(*)                        AS appointments,
    SUM(is_no_show)                 AS no_shows,
    ROUND(AVG(is_no_show) * 100, 1) AS no_show_rate_pct
FROM stg_appointments
WHERE lead_time_days >= 8
;
-- Result: 39,774 appointments, 12,750 no-shows, 32.1% no-show rate.
-- Meaning: appointments booked 8+ days ahead are missed about 1 time in 3, well above the 20.2% overall rate.


-- PI2 What share of all appointments and all no-shows come from 8+ day bookings?
SELECT
    CASE WHEN lead_time_days >= 8 THEN '8+ days' ELSE 'Under 8 days' END AS lead_group,
    COUNT(*)                                                     AS appointments,
    SUM(is_no_show)                                              AS no_shows,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1)           AS pct_of_appointments,
    ROUND(SUM(is_no_show) * 100.0 / SUM(SUM(is_no_show)) OVER (), 1) AS pct_of_no_shows
FROM stg_appointments
GROUP BY lead_group
ORDER BY lead_group
;
-- Result: 8+ days: 39,774 appointments (36.0%), 12,750 no-shows (57.1%).
--         Under 8 days: 70,747 appointments (64.0%), 9,564 no-shows (42.9%).
-- Meaning: 8+ day bookings are about a third of appointments but more than half of all no-shows,
--          so that's where reminders and follow-up calls should go first.


-- PI3 How many 8+ day appointments are missed each week (slots lost)?
-- DATE_TRUNC('week', appointment_date) turns each date into the Monday of its week.
SELECT
    DATE_TRUNC('week', appointment_date) AS week_start,
    COUNT(*)                             AS appointments,
    SUM(is_no_show)                      AS slots_lost
FROM stg_appointments
WHERE lead_time_days >= 8
GROUP BY week_start
ORDER BY week_start
;
-- Result: full weeks of May 2, 9 and 16: 2,248, 2,526 and 2,729 slots lost (about 2,500 a week).
--         Weeks of Apr 25 and Jun 6 are partial (data starts Apr 29, ends Jun 8).
--         Week of May 23 has far fewer appointments recorded (2,697 vs about 7,500), so it's left out of the average.
-- Meaning: about 2,500 appointment slots booked 8+ days ahead go unused every full week.


-- PI4 Of the missed 8+ day appointments, how many belong to patients with 2+ no-shows overall?
-- Related: A7 in 04_analysis.sql does this for ALL no-shows (35.3%); this narrows it to the pilot group.
-- Step 1 (the CTE) finds patients with 2 or more no-shows, like A7 in 04_analysis.sql.
-- Step 2 counts missed 8+ day appointments and checks whether each patient is in that list.
WITH repeat_patients AS (
    SELECT patient_id
    FROM stg_appointments
    GROUP BY patient_id
    HAVING SUM(is_no_show) >= 2
)
SELECT
    COUNT(*) AS missed_8plus,
    SUM(CASE WHEN patient_id IN (SELECT patient_id FROM repeat_patients) THEN 1 ELSE 0 END)
        AS missed_by_repeat_patients,
    ROUND(SUM(CASE WHEN patient_id IN (SELECT patient_id FROM repeat_patients) THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 1)
        AS pct_by_repeat_patients
FROM stg_appointments
WHERE lead_time_days >= 8
  AND is_no_show = 1
;
-- Result: 12,750 missed 8+ day appointments; 4,245 (33.3%) belong to patients with 2+ no-shows.
-- Meaning: a third of the missed long-lead slots come from a small group of repeat patients,
--          so calling them is a targeted second step alongside reminders.
