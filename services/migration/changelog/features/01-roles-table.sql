DROP TABLE IF EXISTS msmri.roles;
CREATE TABLE msmri.roles (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);