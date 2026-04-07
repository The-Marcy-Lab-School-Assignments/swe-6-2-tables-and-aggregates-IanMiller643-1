-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

DROP DATABASE IF EXISTS menu_db;
CREATE DATABASE menu_db;
\c menu_db

-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE menu (
    item_id  SERIAL         PRIMARY KEY, 
    name       TEXT         NOT NULL UNIQUE, 
    cuisine    TEXT         NOT NULL,
    price      NUMERIC(5,2) NOT NULL, 
    calories   INT          NOT NULL,
    vegetarian BOOLEAN      DEFAULT FALSE,    
    available  BOOLEAN      DEFAULT TRUE
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO menu (name, cuisine, price, calories, vegetarian)
VALUES  
    ('Margherita Pizza', 'Italian',	12.99, 800, TRUE),
    ('Chicken Tikka Masala', 'Indian', 15.50, 650, FALSE),
    ('Avocado Toast', 'American', 9.25,	350, TRUE),
    ('Sushi Deluxe Platter', 'Japanese', 24.00,	500, FALSE),
    ('Falafel Wrap', 'Middle Eastern', 8.75, 420, TRUE),
    ('Beef Bourguignon', 'French', 22.00, 750, FALSE),
    ('Pad Thai', 'Thai', 13.50,	940, FALSE),
    ('Mushroom Risotto', 'Italian',	16.00, 450, TRUE);