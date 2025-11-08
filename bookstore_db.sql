DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db;
USE bookstore_db;

-- Then add your actual table creation and data insertion here
-- For example:
CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    author VARCHAR(255),
    price DECIMAL(10,2)
);

INSERT INTO books (title, author, price) VALUES 
('Book One', 'Author A', 25.99),
('Book Two', 'Author B', 19.99);