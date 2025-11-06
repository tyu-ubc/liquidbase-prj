# 🧪 Liquibase + PostgreSQL Mini Testing Application

A lightweight testing setup to explore **database version control** using **Liquibase** with **PostgreSQL**, containerized via **Docker Compose**.

This project demonstrates how to manage schema migrations and track database changes in a repeatable, consistent way — ideal for local experimentation or as a foundation for production-ready pipelines.

---

## 🚀 Features

- **PostgreSQL** as the target database  
- **Liquibase** for schema versioning and migrations  
- **Docker Compose** for one-command setup  
- **Environment variable support** for flexible configuration  
- **SQL changelog support** for easy testing and rollback  

---

## 🧩 Project Structure


---

## ⚙️ Setup Instructions

### 1. Clone the repository
```bash
git clone https://github.com/tyu-ubc/liquidbase-prj.git
cd liquidbase-prj
```

### 2. Configure environment variables
Edit `.env` in `services/db` as needed:
```bash
POSTGRES_USER=YOUR-DB-USERNAME
POSTGRES_PASSWORD=YOUR-DB-PASSWORD
POSTGRES_DB=YOUR-DB-NAME
```


### 3. Configure Liquibase variables
Edit `liquibase.properties` in `services/migration` as needed:
```bash
classpath: /liquibase/lib
url: jdbc:postgresql://db:5432/YOUR-DB-NAME
searchPath: /liquibase/changelog
changeLogFile: changelog.xml
username: YOUR-DB-USERNAME
password: YOUR-DB_PASSWORD
driver: org.postgresql.Driver
```

### 4. Start containers in DEV mode
```bash
docker-compose -f docker-compose.dev.yml up -d
```
Note: Cannot start container in production mode yet as we will need CI/CD pipeline to inject the database variables into the environment.

This will start both:
- `msmri-ir-db` - PostgreSQL container
- `msmri-ir-migration` - Liquibase CLI container




Resources:
https://medium.com/@lahsaini/tame-your-database-a-hands-on-liquibase-course-for-postgresql-91412d17a772