CREATE TABLE doctor(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL CHECK (LENGTH(TRIM(name)) > 0),
    department_id BIGINT NOT NULL REFERENCES department(id),
    specialisation TEXT NOT NULL CHECK (LENGTH(TRIM(specialisation)) > 0),
    fee NUMERIC(10, 2) NOT NULL CHECk (fee > 0)
);

CREATE TABLE holiday(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    doctor_id BIGINT NOT NULL REFERENCES doctor(id),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL CHECK (end_date >= start_date)
);

CREATE TABLE availability(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    doctor_id BIGINT NOT NULL REFERENCES doctor(id),
    day_of_week text NOT NULL check (day_of_week IN ('MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY')),
    start_time time NOT NULL,
    end_time time NOT NULL CHECK (end_time > start_time)
);

CREATE UNIQUE INDEX duplicate_availability_check
    ON availability (doctor_id, day_of_week, start_time);

CREATE TABLE PATIENT(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL CHECK (LENGTH(TRIM(name)) > 0),
    phone TEXT NOT NULL CHECK (phone ~ '^[0-9]{10}$')
);
CREATE UNIQUE INDEX patient_name_number_insensitive_uidx
    ON patient (LOWER(name), phone) ;

CREATE TABLE appointment(
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    booking_reference TEXT NOT NULL UNIQUE CHECK (booking_reference COLLATE "C" ~ '^[1-9A-Z]{8}$'),
    patient_id BIGINT NOT NULL REFERENCES patient(id),
    doctor_id BIGINT NOT NULL REFERENCES doctor(id),
    appointment_date DATE NOT NULL,
    start_time TIME NOT NULL,
    status TEXT NOT NULL check (status IN ('ACTIVE', 'CANCELLED')),
    fee NUMERIC(10, 2) NOT NULL CHECK (fee > 0)
);

CREATE UNIQUE INDEX appointment_active_slot_uidx
    ON appointment (doctor_id, appointment_date, start_time)
    WHERE status = 'ACTIVE';
