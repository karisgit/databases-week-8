# Library Management System Database

A simple and efficient MySQL database for managing library operations including book tracking, member management, and loan processing.

## Database Schema

### Tables

- **members** - Library users with membership information
- **authors** - Book authors and their details  
- **publishers** - Publishing companies information
- **books** - Book inventory with copy management
- **loans** - Book borrowing and return records
- **fines** - Penalty system for overdue/lost books

## Key Features

- **Member Management**: Track library members with unique library IDs and membership status
- **Book Inventory**: Manage books with ISBN, title, author, publisher, and copy tracking
- **Loan System**: Handle book borrowing with due dates and return tracking  
- **Fine System**: Manage penalties for overdue, damaged, or lost books
- **Copy Management**: Track total and available copies of each book
- **Status Tracking**: Monitor member status, loan status, and fine status

## Constraints

### Primary Keys
- All tables have auto-incrementing primary keys
- Unique constraints on library_id (members), ISBN (books), and author names

### Foreign Keys
- books → authors (author_id)
- books → publishers (publisher_id) 
- loans → books (book_id)
- loans → members (member_id)
- fines → loans (loan_id)
- fines → members (member_id)

### Data Validation
- Check constraints ensure positive values for copies, amounts, and pages
- Date validation (due_date ≥ loan_date, return_date ≥ loan_date)
- Enum constraints for fixed status values
- Unique email addresses for members
- Unique ISBN for books

## Relationships

- One-to-Many: authors → books, publishers → books, members → loans
- One-to-Many: books → loans, members → fines  
- Self-contained: loans → fines

## Views

**current_loans**: Shows currently borrowed books with member details and overdue status

## Installation

1. Execute the SQL script in your MySQL database
2. The database `library_db` will be created with all tables and constraints
3. Sample data is included for testing purposes

## Usage Examples

- Add new members and books
- Process book loans and returns
- Track member loan history
- Manage fines and payments
- Track available book copies
- Monitor overdue books and members
- Check available books by specific authors