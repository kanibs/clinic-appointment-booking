# Database schema (version 1)

## Diagram

```mermaid
erDiagram
    DEPARTMENT ||--o{ DOCTOR : has
    DOCTOR ||--o{ AVAILABILITY : "works during"
    DOCTOR ||--o{ HOLIDAY : takes
    DOCTOR ||--o{ APPOINTMENT : attends
    PATIENT ||--o{ APPOINTMENT : books

    DEPARTMENT {
        bigint id PK
        text name UK "not null, ignores case"
    }
    DOCTOR {
        bigint id PK
        text name "not null"
        text specialisation "not null"
        bigint department_id FK "not null"
        numeric consultation_fee "not null"
    }
    AVAILABILITY {
        bigint id PK
        bigint doctor_id FK "not null"
        text day_of_week "not null"
        time start_time "not null"
        time end_time "not null"
    }
    HOLIDAY {
        bigint id PK
        bigint doctor_id FK "not null"
        date start_date "not null"
        date end_date "not null"
    }
    PATIENT {
        bigint id PK
        text name "not null"
        text phone "not null, 10 digits"
    }
    APPOINTMENT {
        bigint id PK
        text booking_reference UK "not null, random, 8 chars"
        bigint patient_id FK "not null"
        bigint doctor_id FK "not null"
        date appointment_date "not null"
        time start_time "not null"
        text status "not null"
        numeric fee "not null, copied at booking"
    }
```

## Rules enforced by the database

| Table | Rule |
|---|---|
| department | `name` is unique, ignoring case |
| availability | `end_time` is after `start_time` |
| availability | `day_of_week` is one of Monday to Saturday |
| holiday | `end_date` is on or after `start_date` |
| patient | `phone` and `name` together are unique, ignoring case |
| patient | `phone` is exactly 10 digits |
| appointment | `status` is `ACTIVE` or `CANCELLED` |
| appointment | `doctor_id`, `appointment_date` and `start_time` are unique among `ACTIVE` rows |

## Rules enforced by the application

- A doctor's availability periods on the same day must not overlap.
- Patient names are trimmed of extra spaces before saving or matching.
- Slots are 10 minutes long and are calculated from availability, not stored.
- No slots are offered on a doctor's holiday.
- Bookings are allowed for today and the next 2 days.
- Cancel and reschedule are allowed up to 2 hours before the appointment.
- Viewing or cancelling a booking needs the booking reference and phone number.
- Rescheduling updates the same appointment row in one transaction. The doctor cannot change.

# Double booking vs cancellation. 
* For checking the double booking, we will use four attributes in Appointment Table: doctor_id, appointment_date, start_time and status.
* The first three are enough to spot that a double booking is being attempted to be made.
* Together they describe one slot: who, which day and when.
* Consider below table:

| Doctor    | Date       | Start | Patient | Status    |
|-----------|------------|-------|---------|-----------|
| Dr. John  | 2024-06-01 | 10:00 | Asha    | Cancelled |
| Dr. John  | 2024-06-01 | 10:00 | Ravi    | ACTIVE    |

* If the rule used only the three columns, the database would reject Ravi's booking because of Asha's old row. 
  * So the rule is: these three must be unique among Active rows only. That is what a *partial unique index* does.
* Status is also needed because a cancelled booking stays in the table as history, but it no longer occupies the slot.