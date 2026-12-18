
CREATE DATABASE IF NOT EXISTS SaaS_Management_DB;
USE SaaS_Management_DB;

-- 1. Tenants
CREATE TABLE IF NOT EXISTS Tenants (
    tenant_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Users
CREATE TABLE IF NOT EXISTS Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    tenant_id INT NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role VARCHAR(30) NOT NULL,
    CONSTRAINT chk_user_role
    CHECK (role IN ('Admin','Manager','Developer')),
    FOREIGN KEY (tenant_id)
    REFERENCES Tenants(tenant_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- 3. User Profiles
CREATE TABLE IF NOT EXISTS User_Profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    FOREIGN KEY (user_id)
    REFERENCES Users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- 4. Projects
CREATE TABLE IF NOT EXISTS Projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    tenant_id INT NOT NULL,
    project_name VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_project_status
    CHECK (status IN ('Active','Completed','On Hold')),
    FOREIGN KEY (tenant_id)
    REFERENCES Tenants(tenant_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. Project Members
CREATE TABLE IF NOT EXISTS Project_Members (
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id),
    FOREIGN KEY (project_id)
    REFERENCES Projects(project_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (user_id)
    REFERENCES Users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- 6. Tasks
CREATE TABLE IF NOT EXISTS Tasks (
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    project_id INT NOT NULL,
    task_name VARCHAR(150) NOT NULL,
    priority VARCHAR(20) NOT NULL,
    CONSTRAINT chk_task_priority
    CHECK (priority IN ('Low','Medium','High')),
    FOREIGN KEY (project_id)
    REFERENCES Projects(project_id)
    ON DELETE CASCADE ON UPDATE CASCADE
);

SHOW TABLES;
