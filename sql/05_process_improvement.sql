-- Process-improvement case study: baseline numbers for the charter
-- Run against noshows.duckdb (table stg_appointments, from 03_clean.sql)

-- PI1 Baseline: no-show rate for appointments booked 8+ days ahead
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
