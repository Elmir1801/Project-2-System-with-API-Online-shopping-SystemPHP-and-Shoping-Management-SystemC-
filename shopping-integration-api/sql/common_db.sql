CREATE DATABASE IF NOT EXISTS shopping_common_db;
USE shopping_common_db;

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    image VARCHAR(255),
    category VARCHAR(100),
    brand VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS stock (
    stock_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    contact_no VARCHAR(50),
    address TEXT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (product_name, description, price, image, category, brand)
VALUES
('T-Shirt', 'Cotton shirt', 350.00, 'tshirt.jpg', 'Clothes', 'BasicWear'),
('Shoes', 'Running shoes', 1200.00, 'shoes.jpg', 'Footwear', 'RunFast'),
('Cap', 'Black cap', 150.00, 'cap.jpg', 'Accessories', 'TopStyle');

INSERT INTO stock (product_id, quantity)
VALUES
(1, 20),
(2, 15),
(3, 30);

INSERT INTO customers (first_name, last_name, email, contact_no, address)
VALUES
('Elmir', 'Gonzales', 'elmir@example.com', '09123456789', 'Saint Bernard');
