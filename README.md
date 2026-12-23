# Clinic Appointment Booking

A web application for booking appointments at a small clinic using fixed time slots.
This is a learning project built with Spring Boot, with the aim of growing it towards a production-grade application.

**Current status:** Phase 0. The project setup is complete and the root endpoint returns a hello world message. Booking features are not built yet.

## Tech stack

- Java 25
- Spring Boot (Web, Data JPA, Validation, Lombok)
- PostgreSQL 19, running in Docker

## Prerequisites

- Java 25
- Docker (tested with 24.0.2, build cb74dfcd85)
- Git

Gradle does not need to be installed, as the project uses the Gradle wrapper.

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/kanibs/clinic-appointment-booking.git
cd clinic-appointment-booking
```

### 2. Set the database password

Set an environment variable named `DB_PASSWORD`. The database container and the application both use it.

```bash
# macOS, Linux or Git Bash
export DB_PASSWORD='choose-a-password'
```

```powershell
# Windows PowerShell
$env:DB_PASSWORD = 'choose-a-password'
```

These commands set it for the current terminal only.

### 3. Start the database

First time only (on Windows PowerShell, replace `"$DB_PASSWORD"` with `"$env:DB_PASSWORD"` and put the command on one line):

```bash
docker run --name clinic-db \
  -e POSTGRES_PASSWORD="$DB_PASSWORD" \
  -e POSTGRES_DB=clinic \
  -p 5432:5432 \
  -v clinic-db-data:/var/lib/postgresql \
  -d postgres:19
```

After that:

```bash
docker start clinic-db
```

### 4. Run the application

```bash
./gradlew bootRun
```

## Verify

With the application running:

```bash
curl http://localhost:8080/
```

On Windows PowerShell, use `curl.exe` instead of `curl`.

The response should be the hello world message.