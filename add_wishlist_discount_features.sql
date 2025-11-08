-- Create database and select it
DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db;
USE bookstore_db;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    user_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create categories table (THIS IS MISSING!)
CREATE TABLE IF NOT EXISTS categories (
    category_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create books table (with category_id foreign key)
CREATE TABLE IF NOT EXISTS books (
    book_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT,
    image_url VARCHAR(500),
    stock_quantity INT(11) DEFAULT 0,
    category_id INT(11),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create cart table
CREATE TABLE IF NOT EXISTS cart (
    cart_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    user_id INT(11) NOT NULL,
    book_id INT(11) NOT NULL,
    quantity INT(11) DEFAULT 1,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create wishlist table
CREATE TABLE IF NOT EXISTS wishlist (
    wishlist_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    user_id INT(11) NOT NULL,
    book_id INT(11) NOT NULL,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_book (user_id, book_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample categories
INSERT INTO categories (category_name, description) VALUES 
('Fiction', 'Novels and fictional stories'),
('Science Fiction', 'Sci-fi and fantasy books'),
('Mystery', 'Mystery and thriller novels'),
('Romance', 'Romance novels and love stories'),
('Biography', 'Biographies and autobiographies'),
('Science', 'Scientific and educational books'),
('Technology', 'Technology and programming books'),
('Children', 'Books for children and young adults');

-- Insert sample users
INSERT INTO users (username, email, password) VALUES 
('john_doe', 'john@example.com', 'hashed_password_123'),
('jane_smith', 'jane@example.com', 'hashed_password_456');

-- Insert sample books with categories
INSERT INTO books (title, author, price, description, stock_quantity, category_id) VALUES 
('The Great Gatsby', 'F. Scott Fitzgerald', 12.99, 'A classic American novel', 50, 1),
('1984', 'George Orwell', 10.99, 'Dystopian social science fiction', 25, 2),
('Pride and Prejudice', 'Jane Austen', 9.99, 'Romantic novel of manners', 40, 4),
('The Hobbit', 'J.R.R. Tolkien', 15.99, 'Fantasy adventure novel', 35, 2),
('Steve Jobs', 'Walter Isaacson', 18.99, 'Biography of Apple co-founder', 30, 5),
('The Da Vinci Code', 'Dan Brown', 13.99, 'Mystery thriller novel', 45, 3);

-- Add discount columns to books table
ALTER TABLE books 
ADD COLUMN discount_percentage DECIMAL(5,2) DEFAULT 0.00 AFTER price,
ADD COLUMN discount_end_date DATE NULL AFTER discount_percentage;

-- Add sample discounts
UPDATE books SET discount_percentage = 15.00, discount_end_date = '2025-12-31' WHERE book_id IN (1, 3, 6);
UPDATE books SET discount_percentage = 20.00, discount_end_date = '2025-11-30' WHERE book_id IN (2, 5);
UPDATE books SET discount_percentage = 10.00, discount_end_date = '2025-12-15' WHERE book_id IN (4);
USE bookstore_db;

CREATE TABLE IF NOT EXISTS reviews (
    review_id INT(11) AUTO_INCREMENT PRIMARY KEY,
    user_id INT(11) NOT NULL,
    book_id INT(11) NOT NULL,
    rating INT(1) NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;