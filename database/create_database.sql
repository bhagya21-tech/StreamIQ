-- =================================
-- Project: StreamIQ
-- Description: Create the StreamIQ database 
-- Author: Bhagyashri Raut 
-- =================================

-- Delete the database if it already exists 
DROP DATABASE IF EXISTS streamiq;

-- Create a new datbase
CREATE DATABASE streamiq;

-- Select the database
USE streamiq;

-- verify the selected database 
SELECT DATABASE() AS current_database;
