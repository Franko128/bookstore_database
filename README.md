# Bookstore Database

A relational database project simulating a bookstore management system built with PostgreSQL.

## Tables
- *customers* – stores customer info (name, email, city, phone)
- *books* – stores book details (title, author, price, published date)
- *orders* – links customers to books with quantity and date

## Features
- Foreign key relationships with ON DELETE CASCADE
- CHECK constraint to validate order quantity
- Sample data with 8 customers, 6 books, and 11 orders

## How to Run
1. Open DBeaver or any PostgreSQL client
2. Run schema/creation_script.sql to create tables and insert data
3. Run queries in the queries/ folder to explore the data

## Sample Queries
- Total revenue per book
- Top spending customers
- Orders per city
- Most ordered books

## Tools Used
- PostgreSQL
- DBeaver
