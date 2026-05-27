CREATE SCHEMA bookstore;
set search_path to bookstore;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    city VARCHAR(100),
    phone_number VARCHAR(20)
);

INSERT INTO customers (first_name, last_name, email, city, phone_number) VALUES
('john', 'doe', 'john123@gmail.com', 'Nairobi', '0712345678'),
('mary', 'wanjiku', 'MARY@gmail.com', 'Kisumu', '0723456789'),
('peter', 'otieno', 'peter_otieno@gmail.com', 'Nairobi', '0734567890'),
('lucy', 'njeri', 'lucy99@yahoo.com', 'Mombasa', '0745678901'),
('david', 'kimani', 'david@gmail.com', 'Nakuru', '0756789012'),
('susan', 'achieng', 'susan123@gmail.com', 'Kisumu', '0767890123'),
('james', 'mwangi', 'james@gmail.com', 'Nairobi', '0778901234'),
('grace', 'nyambura', 'grace@gmail.com', 'Eldoret', '0789012345');

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(150) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    published_date DATE
);

INSERT INTO books (title, author, price, published_date) VALUES
('Learning SQL', 'James Mwangi', 2500, '2023-01-10'),
('Data Analytics Basics', 'Susan Njeri', 3000, '2023-02-15'),
('Python for Data Science', 'David Kimani', 3500, '2023-03-20'),
('Advanced SQL Queries', 'Grace Achieng', 2800, '2023-04-05'),
('Machine Learning Intro', 'Peter Otieno', 4000, '2023-05-12'),
('Statistics Fundamentals', 'Lucy Njeri', 2200, '2023-06-01');

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    book_id INT NOT NULL REFERENCES books(book_id) ON DELETE CASCADE,
    quantity INT DEFAULT 1 CHECK (quantity > 0),
    order_date DATE NOT NULL
);

INSERT INTO orders (customer_id, book_id, quantity, order_date) VALUES
(1, 1, 2, '2023-04-01'),
(2, 2, 1, '2023-04-01'),
(3, 3, 3, '2023-04-02'),
(1, 2, 1, '2023-04-03'),
(4, 4, 2, '2023-04-03'),
(5, 5, 1, '2023-04-04'),
(6, 1, 2, '2023-04-04'),
(7, 3, 1, '2023-04-05'),
(2, 6, 2, '2023-04-05'),
(8, 4, 1, '2023-04-06'),
(3, 2, 1, '2023-04-06');



select * from customers;


 select * from orders;

select * from books;


create or replace procedure add_customer(
p_first_name varchar,
p_last_name varchar,
p_email varchar,
p_city varchar,
p_phone_number varchar)
language plpgsql
as $$
begin
	insert  into customers(first_name,last_name,email,city,phone_number)
	values (p_first_name,p_last_name,p_email ,p_city,p_phone_number);

end;
$$;


call add_customer('Frankline','Kibet','kibetf549@mail.com','Nakuru','070540763');


SELECT table_name
FROM information_schema.tables
WHERE table_schema='public';


create or replace procedure delete_customer(
p_first_name varchar,
p_last_name varchar,
p_email varchar,
p_city varchar,
p_phone_number varchar)
language plpgsql
as $$
begin
	delete from customers
	where customer_id = p_customer_id;
end;
$$;

call delete_customer(5);



select * from order;
. Total revenue per book
SELECT b.title, SUM(o.quantity * b.price) AS total_revenue
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_revenue DESC;

-- 2. Top spending customers
SELECT c.first_name, c.last_name, c.city,
       SUM(o.quantity * b.price) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN books b ON o.book_id = b.book_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city
ORDER BY total_spent DESC;

-- 3. Orders per city
SELECT c.city, COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_orders DESC;

Most ordered books
SELECT b.title, SUM(o.quantity) AS copies_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY copies_sold DESC

