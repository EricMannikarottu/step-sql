-- SQL Solutions for UNOX Movie Database Lab
-- Levels 1, 2, and 3 (Questions 1 & 2)

USE unox_movies;

-- ==========================================
-- LEVEL 1: INSERT STATEMENTS
-- ==========================================

-- Problem Statement 1: Add a new movie
-- A new blockbuster movie “Avatar 3” has been released. Add it to the Movie table.
INSERT INTO Movie (title, status) 
VALUES ('Avatar 3', 'Showing');

-- Problem Statement 2: Add a new screen with 120 seats
-- A new screen named “IMAX Silver” of type “Premium” is being added with a capacity of 120 seats.
INSERT INTO Screen (name, type, capacity) 
VALUES ('IMAX Silver', 'Premium', 120);


-- ==========================================
-- LEVEL 2: UPDATE STATEMENTS
-- ==========================================

-- Problem Statement 1: Update a user’s phone number
-- User “Priya Nair” has changed her phone number. Update it in the User table.
UPDATE User 
SET phone_number = '987-654-3210' 
WHERE name = 'Priya Nair';

-- Problem Statement 2: Update Movie Status
-- The movie “Avatar 3” is no longer showing. Update its status to “Archived.”
UPDATE Movie 
SET status = 'Archived' 
WHERE title = 'Avatar 3';


-- ==========================================
-- LEVEL 3: DELETE STATEMENTS
-- ==========================================

-- Problem Statement 1: Delete a cancelled booking
-- A user cancelled their booking for show_id= 12. Delete that record from the Booking table.
DELETE FROM Booking 
WHERE show_id = 12;

-- Problem Statement 2: Delete inactive screen
-- The screen named “IMAX Silver” is no longer supported. Delete it from the screen table.
DELETE FROM Screen 
WHERE name = 'IMAX Silver';
