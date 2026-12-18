-- ItemNest Database Schema
-- Database: itemnest_db

CREATE DATABASE IF NOT EXISTS itemnest_db;
USE itemnest_db;

-- Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user',
    is_blocked TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Items Table
CREATE TABLE IF NOT EXISTS items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    item_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    location VARCHAR(200),
    date_lost DATE,
    description TEXT,
    image VARCHAR(255),
    status ENUM('lost', 'found') NOT NULL,
    status_admin ENUM('pending', 'approved', 'rejected', 'returned') DEFAULT 'pending',
    return_location VARCHAR(200),
    contact_info VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Notifications Table
CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    item_id INT,
    message TEXT NOT NULL,
    admin_decision VARCHAR(50),
    admin_message TEXT,
    is_read TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE SET NULL
);

-- Default Admin Account
INSERT INTO users (name, email, password, role)
VALUES ('Admin', 'admin@itemnest.com', 'admin123', 'admin')
ON DUPLICATE KEY UPDATE role='admin';
