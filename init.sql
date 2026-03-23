-- Create the tables and load sample data for the e-commerce database

CREATE TABLE IF NOT EXISTS customers(
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    country VARCHAR(255) NOT NULL,
    signup_date DATE NOT NULL
); 

CREATE TABLE IF NOT EXISTS products(
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
) ;


CREATE TABLE IF NOT EXISTS orders(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL, -- 'completed', 'pending', 'cancelled'
    total_amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert sample data into customers
INSERT INTO customers (name, country, signup_date) VALUES
('Alice Smith', 'USA', '2023-01-15'),
('Bob Johnson', 'Canada', '2023-02-20'),
('Charlie Brown', 'UK', '2023-03-10'),
('Diana Prince', 'USA', '2023-04-05'),
('Ethan Hunt', 'Australia', '2023-05-12'),
('Fiona Gallagher', 'Ireland', '2023-06-18'),
('George Martin', 'UK', '2023-07-22'),
('Hannah Lee', 'South Korea', '2023-08-30'),
('Ian Wright', 'USA', '2023-09-14'),
('Jessica Davis', 'Canada', '2023-10-01');

-- Insert sample data into products
INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop', 'Electronics', 999.99, 10),
('Smartphone', 'Electronics', 699.99, 20),
('Headphones', 'Electronics', 199.99, 15),
('Desk Chair', 'Furniture', 299.99, 5),
('Notebook', 'Stationery', 19.99, 100),
('Python Course', 'Books', 39.99, 999),
('Office Desk', 'Furniture', 499.99, 3),
('Gaming Console', 'Electronics', 399.99, 8),
('Coffee Maker', 'Appliances', 89.99, 12),
('Backpack', 'Accessories', 49.99, 25);

-- insert sample data into orders
INSERT INTO orders (customer_id, product_id, order_date, status, total_amount) VALUES
(1, 1, '2023-01-20', 'completed', 999.99),
(1, 2, '2023-02-24', 'completed', 699.99),
(2, 5, '2023-05-18', 'completed', 19.99),
(2, 2, '2023-02-25', 'completed', 699.99),
(3, 3, '2023-03-15', 'pending', 199.99),
(3, 2, '2023-02-21', 'completed', 699.99),
(3, 10, '2023-10-07', 'completed', 49.99),
(4, 4, '2023-04-10', 'cancelled', 299.99),
(5, 5, '2023-05-18', 'completed', 19.99),
(6, 6, '2023-06-20', 'completed', 39.99),
(7, 7, '2023-07-25', 'pending', 499.99),
(8, 8, '2023-08-30', 'completed', 399.99),
(9, 9, '2023-09-15', 'cancelled', 89.99),
(10, 10, '2023-10-05', 'completed', 49.99);