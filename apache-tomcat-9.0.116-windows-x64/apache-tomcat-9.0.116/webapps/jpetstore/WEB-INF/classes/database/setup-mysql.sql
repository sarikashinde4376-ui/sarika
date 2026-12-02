-- MySQL Database Setup Script for JPetStore
-- Run this script in MySQL to create the jpetstore database

-- Create database
CREATE DATABASE IF NOT EXISTS jpetstore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE jpetstore;

-- The schema and data will be loaded automatically by Spring when the application starts
-- via the jdbc:initialize-database configuration in applicationContext.xml