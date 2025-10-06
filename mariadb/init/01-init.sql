-- Golden Beauty Website Database Initialization
-- Created: 2024-01-01

-- Create additional database for backups
CREATE DATABASE IF NOT EXISTS wordpress_beauty_backup;

-- Create user for backups
CREATE USER IF NOT EXISTS 'backup_user'@'%' IDENTIFIED BY 'Backup@Golden123';
GRANT SELECT, LOCK TABLES ON wordpress_beauty.* TO 'backup_user'@'%';
GRANT ALL PRIVILEGES ON wordpress_beauty_backup.* TO 'backup_user'@'%';

-- Set timezone
SET GLOBAL time_zone = '+06:30';

-- Optimize database settings for WordPress
SET GLOBAL innodb_buffer_pool_size = 256M;
SET GLOBAL max_connections = 100;

FLUSH PRIVILEGES;

-- Create initial tables for custom functionality (optional)
USE wordpress_beauty;

CREATE TABLE IF NOT EXISTS beauty_appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    service_type VARCHAR(50),
    appointment_date DATETIME,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS beauty_products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2),
    description TEXT,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);