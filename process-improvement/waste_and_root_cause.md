# Waste and root cause

> Illustrative analysis based on public appointment data and typical clinic operations. Anything the data doesn't show is labeled as an assumption.

## Problem

32.1% of appointments booked 8+ days ahead are missed (12,750 of 39,774).

## Wastes

Lean groups waste into 8 types. Three show up in this workflow:

| Waste | Where it shows up in the workflow | Evidence |
|---|---|---|
| **Waiting** | A clinician's slot sits empty, and other patients wait longer for an appointment | 12,750 missed 8+ day appointments, about 2,500 a week |
| **Defects** (including rework) | A booked appointment ends in a no-show, and the patient has to be rebooked | 32.1% of 8+ day bookings are missed; 33.3% of those missed slots belong to patients with 2+ no-shows |
| **Extra processing** | Front-desk time spent marking, chasing and rebooking no-shows | Assumption: staff time isn't in the data |

## 5 Whys

1. **Why are so many 8+ day appointments missed?**
   The longer the wait between booking and the visit, the more likely patients forget or their plans change. The no-show rate rises from 4.6% for same-day bookings to 33.0% at 31+ days.
2. **Why doesn't the clinic catch this before the appointment day?**
   Contact between booking and the visit is inconsistent: 40% of 8+ day bookings got no SMS reminder, and those were missed more often (36.0% vs 29.4% with a reminder).
3. **Why is contact inconsistent?**
   There's no standard rule for which bookings get a reminder or when it's sent (assumption: the data shows who got an SMS, not how that was decided).
4. **Why is there no rule?**
   No-shows are recorded at the end of the day but not reviewed or tracked as a measure, so no one owns the problem and repeat no-show patients aren't flagged (assumption). Those repeat patients account for 33.3% of missed 8+ day slots.

## Root cause

The clinic has no standard process for contacting patients between booking and the visit: reminders for long-lead bookings are inconsistent, and patients with repeated no-shows aren't flagged for extra follow-up. The pilot plan targets both gaps.

## Ideas checked along the way

- **Do repeat no-show patients book further ahead?** Only slightly: 40.3% of their appointments are booked 8+ days ahead, vs 35.3% for other patients. That's not the main driver.
- **No-show penalties?** Set aside: penalties target patient behavior rather than the clinic's process, and can discourage patients from booking at all.

## Impact

- **Slots lost:** 12,750 missed 8+ day appointments in about 6 weeks of data, about 2,500 a week (full weeks only).
- **Repeat no-show patients:** 4,245 of those missed slots (33.3%).
- **Clinician time lost:** about 2,500 slots × 20 minutes per visit (assumption) ≈ 830 hours a week across the clinics in the data.

Source: `sql/05_process_improvement.sql` (PI1, PI3, PI4) and `sql/04_analysis.sql` (A2, A5).
