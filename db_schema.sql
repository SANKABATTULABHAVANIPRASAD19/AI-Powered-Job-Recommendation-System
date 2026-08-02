-- db_schema.sql
-- Reference only: Django's `migrate` command generates and applies the
-- real migrations automatically based on models.py. You do NOT need to
-- run this file by hand -- it's here so you can see the shape of the
-- tables Django will create in MySQL.

CREATE DATABASE IF NOT EXISTS djangodb
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE djangodb;

-- Django's built-in auth_user table (created by `django.contrib.auth`)
-- id, username, password, email, first_name, last_name, is_active, ...

CREATE TABLE IF NOT EXISTS accounts_userprofile (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    skills TEXT,
    resume_text TEXT,
    experience_years INT UNSIGNED NOT NULL DEFAULT 0,
    preferred_location VARCHAR(255),
    created_at DATETIME(6) NOT NULL,
    updated_at DATETIME(6) NOT NULL,
    CONSTRAINT fk_userprofile_user FOREIGN KEY (user_id) REFERENCES auth_user(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS jobs_job (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    company VARCHAR(255) NOT NULL,
    location VARCHAR(255) NOT NULL,
    skills TEXT NOT NULL,
    description TEXT NOT NULL,
    experience_years INT UNSIGNED NOT NULL DEFAULT 0,
    job_type VARCHAR(20) NOT NULL DEFAULT 'Full-time',
    salary_range VARCHAR(100),
    created_at DATETIME(6) NOT NULL
);

CREATE TABLE IF NOT EXISTS jobs_application (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    job_id BIGINT NOT NULL,
    applied_at DATETIME(6) NOT NULL,
    UNIQUE KEY uniq_user_job_application (user_id, job_id),
    CONSTRAINT fk_application_user FOREIGN KEY (user_id) REFERENCES auth_user(id) ON DELETE CASCADE,
    CONSTRAINT fk_application_job FOREIGN KEY (job_id) REFERENCES jobs_job(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS jobs_savedjob (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    job_id BIGINT NOT NULL,
    saved_at DATETIME(6) NOT NULL,
    UNIQUE KEY uniq_user_job_saved (user_id, job_id),
    CONSTRAINT fk_savedjob_user FOREIGN KEY (user_id) REFERENCES auth_user(id) ON DELETE CASCADE,
    CONSTRAINT fk_savedjob_job FOREIGN KEY (job_id) REFERENCES jobs_job(id) ON DELETE CASCADE
);
