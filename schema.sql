CREATE DATABASE IF NOT EXISTS leave_management_system;

CREATE TABLE IF NOT EXISTS leave_management_system.users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS leave_management_system.employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(50),
    designation VARCHAR(50),
    manager_id INT,
    joining_date DATE,
    FOREIGN KEY (user_id) REFERENCES leave_management_system.users(id),
    FOREIGN KEY (manager_id) REFERENCES leave_management_system.employees(id)
);

CREATE TABLE IF NOT EXISTS leave_management_system.leave_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    leave_type VARCHAR(30) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason VARCHAR(255),
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    applied_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT,
    FOREIGN KEY (employee_id) REFERENCES leave_management_system.employees(id),
    FOREIGN KEY (reviewed_by) REFERENCES leave_management_system.employees(id)
);