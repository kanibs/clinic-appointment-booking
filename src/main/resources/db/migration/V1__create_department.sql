CREATE TABLE department (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL
);

CREATE UNIQUE INDEX department_name_case_insensitive_uidx
    ON department (LOWER(name));
