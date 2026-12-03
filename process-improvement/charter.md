# Project charter: fewer missed appointments for long-lead bookings

> Illustrative case study built on public appointment data (110,521 appointments at public clinics in Vitória, Brazil, 29 Apr – 8 Jun 2016). The data shows what happened, not how the clinics actually work, so the workflow, stakeholders and pilot are assumptions based on typical clinic operations.

## Problem statement

One in five appointments is missed (20.2% of 110,521). The risk grows the further ahead an appointment is booked: 4.6% of same-day appointments are missed, compared with 33.0% of those booked 31+ days ahead. Missed appointments are also concentrated in a small group of patients: the 5.2% of patients with 2 or more no-shows account for 35.3% of all no-shows.

## Baseline

- Appointments booked 8+ days ahead: 39,774 appointments and 12,750 no-shows, a **32.1%** no-show rate.
- They are **36.0%** of all appointments but **57.1%** of all no-shows.

Source: `sql/05_process_improvement.sql` (PI1 and PI2).

## Scope

- **In scope:** the steps between booking and the visit: how far ahead appointments are booked, reminders, and check-in.
- **Out of scope:** transport to the clinic, patient satisfaction, the booking system itself, and clinical care.

## Goal

Reduce the no-show rate for appointments booked 8+ days ahead from **32.1% to 28%** during a 6-week pilot at one clinic.

**Why 28%:** in the data, 8+ day appointments with an SMS reminder were missed less often than those without (29.4% vs 36.0%), and 40% of them got no reminder. If every 8+ day booking got a reminder and matched the reminded group, the rate would fall to about 29.4%. Calling patients with 2 or more past no-shows covers the rest of the gap. SMS reminders weren't randomly assigned, so this is a planning estimate, not a promise; the pilot is how to test it.

## Stakeholders

- **Clinic operations lead (sponsor):** fewer empty slots, and a clear measure of whether the change works.
- **Schedulers:** guidance on how far ahead to book, and which bookings need a reminder.
- **Front desk:** a simple list of patients to call and a way to log the calls; they also record arrivals and no-shows.
- **Clinicians:** fewer empty slots and fewer disruptions to their day.
- **Patients:** a timely reminder and an easy way to confirm, cancel or rebook, so a cancelled slot can go to someone else.

## Why it matters

In about 6 weeks of data, 12,750 appointments booked 8+ days ahead were missed: over 2,000 a week. Each one is clinician time that could have gone to another patient, and a longer wait for patients trying to get seen. A no-show also disrupts the clinic's workflow, because a slot freed at the last minute is hard to refill.
