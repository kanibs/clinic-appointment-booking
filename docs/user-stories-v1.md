# Clinic Appointment Booking: User Stories (Version 1)

## Rules that apply everywhere

| Rule | Definition |
|---|---|
| Booking window | Today, tomorrow and the day after (today + 2). |
| Slot length | 10 minutes for every doctor. |
| Slot generation | The system creates slots from the doctor's availability. Only full 10-minute slots are created. |
| Cut-off | Cancel or reschedule is allowed up to and including 2 hours before the slot starts. |
| Appointment status | `BOOKED` (active) or `CANCELLED`. |
| Time zone | All dates and times are in IST. |
| Accounts | Patients need no account. Version 1 has no login for anyone. |

## Doctors and availability

### 1. Set availability

As an **admin**, I can set a doctor's weekly availability so that patients can book appointments.

- Availability is set per day of the week, as one or more time ranges (for example, Monday 10:00–13:00 and 17:00–20:00).
- It repeats every week until it is changed.
- A holiday (story 2) overrides it for that date.

### 2. Mark a holiday

As a **doctor**, I can mark one of my dates as a holiday so that no new appointments are booked with me on that day.

- A holiday date shows no free slots.

### 3. Add a doctor

As an **admin**, I can add a doctor to the system so that the doctor can start seeing patients.

- Name and department are required.
- A newly added doctor has no availability, so no slots are shown until story 1 is done.

## Finding a slot

### 4a. Choose a department

As a **patient**, I can select a department so that I can book an appointment in it.

### 4b. Choose a doctor

As a **patient**, I can select a doctor in that department so that I can book an appointment with that doctor.

### 4c. View slots

As a **patient**, I can view a doctor's slots for a chosen date so that I can pick a free one.

- Only dates within the booking window can be chosen.
- Slots are shown as `FREE`, `BOOKED` or `PAST`.
- Only `FREE` slots can be selected.
- No other patient's details are shown.
- If no slot is free, a clear message is shown.

## Booking and managing appointments

### 5. Book a slot

As a **patient**, I can book a free slot with my name and phone number so that I can see the doctor at that time.

- Name and phone number are both required.
- A valid phone number is a 10-digit Indian mobile number.
- If two people try to book the same slot, only one succeeds. The other is told that it is taken.
- After booking, the patient sees the doctor, date, time and a unique booking reference.

### 6a. View my appointment

As a **patient**, I can view my appointment using my phone number and booking reference so that I can check or change it.

- A wrong phone number or reference shows no booking details.

### 6b. Cancel my appointment

As a **patient**, I can cancel my appointment using my phone number and booking reference so that the slot becomes available to others.

- A cancelled slot shows as free again.
- Cancelling less than 2 hours before the slot is refused with a clear message.
- A wrong phone number or reference cancels nothing and shows no booking details.
- A cancelled appointment cannot be cancelled again.
- The cancelled record is kept.

### 7. Reschedule my appointment

As a **patient**, I can reschedule my appointment to another date or time so that I keep a visit with the same doctor when my plans change.

- The patient identifies the appointment with phone number and booking reference.
- The doctor cannot be changed.
- The 2-hour cut-off is counted from the old slot.
- The new slot must be free and within the booking window.
- The old slot stays held until the new one is booked.
- Booking the new slot and freeing the old one happen together. The patient never holds both.
- If booking the new slot fails, the old appointment stays as it was.
- The booking reference stays the same.
- A cancelled appointment cannot be rescheduled.

## The day's appointments

### 8a. Doctor's view

As a **doctor**, I can see my appointments for today so that I know how my day looks.

- Each appointment shows patient name, time and status.
- Sorted by time.
- Only active appointments are shown by default. A filter includes cancelled ones.
- If there are no appointments, a clear message is shown.

### 8b. Admin's view

As an **admin**, I can see today's appointments for all doctors so that I can oversee the clinic and contact patients when needed.

- Each appointment shows doctor name, patient name, phone number, time and status.
- Sorted by time.
- Only active appointments are shown by default. A filter includes cancelled ones.
- If there are no appointments, a clear message is shown.

## Out of scope for version 1

- Login for admins and doctors
- Patient accounts
- OTP verification of phone numbers

> **Note:** Without login, anyone can open the admin and doctor screens, including patient names and phone numbers. Use only made-up data until login is added.

## Open questions

1. What happens to existing bookings when a doctor takes a holiday or changes availability?
2. Can one phone number hold more than one active appointment?
3. Are a doctor's specialisation and consultation fee needed?

## To do after version 1

- Add login for admins and doctors.
- Consider OTP verification.