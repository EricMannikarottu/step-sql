-- Dummy Schema for UNOX Movie Database
CREATE DATABASE IF NOT EXISTS unox_movies;
USE unox_movies;

CREATE TABLE IF NOT EXISTS Movie (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'Showing'
);

CREATE TABLE IF NOT EXISTS Screen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(100),
    capacity INT
);

CREATE TABLE IF NOT EXISTS User (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS Booking (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    show_id INT,
    FOREIGN KEY (user_id) REFERENCES User(id)
);

CREATE TABLE IF NOT EXISTS Membership (
    user_id INT PRIMARY KEY,
    current_points INT DEFAULT 0,
    FOREIGN KEY (user_id) REFERENCES User(id)
);

-- Seed some initial data for updates/deletes
INSERT INTO User (name, phone_number) VALUES ('Priya Nair', '123-456-7890');
INSERT INTO Booking (user_id, show_id) VALUES (1, 12);
