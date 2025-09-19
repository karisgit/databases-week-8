-- Library Management Database
CREATE DATABASE IF NOT EXISTS PLPlibrary_db;
USE PLPlibrary_db;

-- 1. Members table
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    library_id VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    membership_date DATE NOT NULL,
    status ENUM('active', 'inactive', 'suspended') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Authors table
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_year INT,
    death_year INT,
    nationality VARCHAR(50),
    UNIQUE KEY unique_author (first_name, last_name)
);

-- 3. Publishers table
CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    address TEXT,
    contact_email VARCHAR(100),
    contact_phone VARCHAR(20)
);

-- 4. Books table
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    author_id INT NOT NULL,
    publisher_id INT NOT NULL,
    publication_year INT,
    genre VARCHAR(50) NOT NULL,
    pages INT,
    language VARCHAR(30) DEFAULT 'English',
    total_copies INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE,
    FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id) ON DELETE CASCADE
);

-- 5. Loans table
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    status ENUM('borrowed', 'returned', 'overdue') DEFAULT 'borrowed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    CHECK (due_date >= loan_date),
    CHECK (return_date IS NULL OR return_date >= loan_date)
);

-- 6. Fines table
CREATE TABLE fines (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    loan_id INT NOT NULL,
    member_id INT NOT NULL,
    amount DECIMAL(8, 2) NOT NULL CHECK (amount >= 0),
    reason ENUM('overdue', 'damaged', 'lost') NOT NULL,
    issued_date DATE NOT NULL,
    paid_date DATE NULL,
    status ENUM('pending', 'paid') DEFAULT 'pending',
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
);

-- Implemented indexes for better performance
CREATE INDEX idx_members_email ON members(email);
CREATE INDEX idx_books_title ON books(title);
CREATE INDEX idx_books_genre ON books(genre);
CREATE INDEX idx_loans_due_date ON loans(due_date);
CREATE INDEX idx_loans_status ON loans(status);
CREATE INDEX idx_fines_status ON fines(status);

-- Insert sample data
INSERT INTO members (library_id, first_name, last_name, email, phone, membership_date) VALUES
('PLP001', 'John', 'Doe', 'john.doe@email.com', '555-0101', '2024-01-15'),
('PLP002', 'Jane', 'Smith', 'jane.smith@email.com', '555-0102', '2024-02-20'),
('PLP003', 'Alice', 'Johnson', 'alice.johnson@email.com', '555-0103', '2024-03-25'),
('PLP004', 'Bob', 'Williams', 'bob.williams@email.com', '555-0104', '2024-04-10'),
('PLP005', 'Charlie', 'Brown', 'charlie.brown@email.com', '555-0105', '2024-05-15'),
('PLP006', 'David', 'Wilson', 'david.wilson@email.com', '555-0106', '2024-06-20'),
('PLP007', 'Emma', 'Moore', 'emma.moore@email.com', '555-0107', '2024-07-25'),
('PLP008', 'Frank', 'Taylor', 'frank.taylor@email.com', '555-0108', '2024-08-30'),
('PLP009', 'Grace', 'Anderson', 'grace.anderson@email.com', '555-0109', '2024-09-15'),
('PLP010', 'Henry', 'Thomas', 'henry.thomas@email.com', '555-0110', '2024-10-10'),
('PLP011', 'Isabella', 'Jackson', 'isabella.jackson@email.com', '555-0111', '2024-11-05'),
('PLP012', 'Jack', 'White', 'jack.white@email.com', '555-0112', '2024-12-01'),
('PLP013', 'Liam', 'Brown', 'liam.brown@email.com', '555-0113', '2024-12-15'),
('PLP014', 'Mia', 'Davis', 'mia.davis@email.com', '555-0114', '2024-12-20'),
('PLP015', 'Noah', 'Miller', 'noah.miller@email.com', '555-0115', '2024-12-25');


INSERT INTO authors (first_name, last_name, birth_year, nationality) VALUES
('George', 'Orwell', 1903, 'British'),
('J.K.', 'Rowling', 1965, 'British'),
('Stephen', 'King', 1947, 'American'),
('Agatha', 'Christie', 1890, 'British'),
('Mark', 'Twain', 1835, 'American'),
('Jane', 'Austen', 1775, 'British'),
('Charles', 'Dickens', 1812, 'British'),
('Ernest', 'Hemingway', 1899, 'American'),
('F. Scott', 'Fitzgerald', 1896, 'American'),
('Leo', 'Tolstoy', 1828, 'Russian');


INSERT INTO publishers (name, contact_email) VALUES
('Penguin Books', 'contact@penguin.com'),
('Bloomsbury', 'info@bloomsbury.com'),
('Simon & Schuster', 'support@simonschuster.com');

INSERT INTO books (isbn, title, author_id, publisher_id, publication_year, genre, pages, total_copies, available_copies) VALUES
('978-0451524935', '1984', 1, 1, 1949, 'Dystopian', 328, 5, 5),
('978-0439554930', 'Harry Potter and the Philosopher''s Stone', 2, 2, 1997, 'Fantasy', 320, 3, 3),
('978-1501142970', 'The Shining', 3, 3, 1977, 'Horror', 447, 2, 2),
('978-0062073488', 'The Great Gatsby', 7, 1, 1925, 'Classic', 180, 4, 4),
('978-0141439600', 'Pride and Prejudice', 6, 1, 1813, 'Romance', 279, 6, 6),
('978-0140449136', 'War and Peace', 10, 1, 1869, 'Historical', 1225, 2, 2),
('978-0143128540', 'The Catcher in the Rye', 7, 1, 1951, 'Classic', 214, 5, 5),
('978-0142437230', 'The Picture of Dorian Gray', 5, 1, 1890, 'Classic', 254, 3, 3),
('978-0141182803', 'Brave New World', 1, 1, 1932, 'Dystopian', 268, 4, 4),
('978-0143039433', 'Anna Karenina', 10, 1, 1877, 'Romance', 864, 2, 2),
('978-0140449266', 'Crime and Punishment', 10, 1, 1866, 'Crime', 671, 3, 3),
('978-0142437177', 'Great Expectations', 7, 1, 1861, 'Classic', 505, 4, 4),
('978-0141439518', 'Sense and Sensibility', 6, 1, 1811, 'Romance', 226, 5, 5),
('978-0143127796', 'The Grapes of Wrath', 8, 1, 1939, 'Historical', 464, 3, 3),
('978-0141182575', 'Fahrenheit 451', 1, 1, 1953, 'Dystopian', 194, 4, 4),
('978-0143039952', 'Les Misérables', 10, 1, 1862, 'Historical', 1463, 2, 2),
('978-0140449273', 'The Brothers Karamazov', 10, 1, 1880, 'Philosophical', 824, 3, 3),
('978-0142437247', 'David Copperfield', 7, 1, 1850, 'Classic', 624, 4, 4),
('978-0141439723', 'Mansfield Park', 6, 1, 1814, 'Romance', 295, 5, 5);

INSERT INTO loans (book_id, member_id, loan_date, due_date) VALUES
(1, 1, '2024-10-01', '2024-10-15'),
(2, 2, '2024-10-05', '2024-10-19'),
(3, 3, '2024-10-10', '2024-10-24'),
(4, 4, '2024-10-12', '2024-10-26'),
(5, 5, '2024-10-15', '2024-10-29'),
(6, 6, '2024-10-18', '2024-11-01'),
(7, 7, '2024-10-20', '2024-11-03'),
(8, 8, '2024-10-22', '2024-11-05'),
(9, 9, '2024-10-25', '2024-11-08'),
(10, 10, '2024-10-28', '2024-11-11');

-- Create a view for currently borrowed books
CREATE VIEW current_loans AS
SELECT 
    m.first_name, 
    m.last_name, 
    m.library_id,
    b.title, 
    b.isbn,
    l.loan_date, 
    l.due_date,
    DATEDIFF(CURDATE(), l.due_date) AS days_overdue
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.status = 'borrowed' AND l.return_date IS NULL;