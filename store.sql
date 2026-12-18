CREATE DATABASE store;
USE store;

CREATE TABLE countries (
    code INT PRIMARY KEY,
    name VARCHAR(50) UNIQUE,
    continent_name VARCHAR(50) NOT NULL
);

CREATE TABLE users (
    id INT PRIMARY KEY,
    full_name VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    gender CHAR(1) CHECK (gender IN ('m', 'f')),
    date_of_birth VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    country_code INT,
    FOREIGN KEY (country_code) REFERENCES countries(code)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT,
    status VARCHAR(10) CHECK (status IN ('start', 'finish')),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(10) NOT NULL,
    price DECIMAL DEFAULT 0,
    status VARCHAR(10) CHECK (status IN ('valid', 'expired')),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_products (
    order_id INT,
    product_id INT,
    quantity INT DEFAULT 0,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- countries
INSERT INTO countries VALUES
(1, 'Saudi Arabia', 'Asia'),
(2, 'USA', 'North America'),
(3, 'Germany', 'Europe'),
(4, 'Japan', 'Asia'),
(5, 'Brazil', 'South America');

-- users
INSERT INTO users VALUES
(1, 'Aziz Ali', 'aziz@example.invalid', 'm', '1999-02-10', NOW(), 1),
(2, 'Lina Noor', 'lina@example.invalid', 'f', '2000-05-21', NOW(), 2),
(3, 'Mark Lee', 'mark@example.invalid', 'm', '1995-08-30', NOW(), 3),
(4, 'Sara Kim', 'sara@example.invalid', 'f', '1998-12-12', NOW(), 4),
(5, 'Omar Youssef', 'omar@example.invalid', 'm', '2002-03-14', NOW(), 5);

-- orders
INSERT INTO orders VALUES
(1, 1, 'start', NOW()),
(2, 2, 'finish', NOW()),
(3, 3, 'start', NOW()),
(4, 4, 'finish', NOW()),
(5, 5, 'start', NOW());

-- products
INSERT INTO products VALUES
(1, 'Laptop', 4000, 'valid', NOW()),
(2, 'Mouse', 50, 'valid', NOW()),
(3, 'Keyboard', 150, 'expired', NOW()),
(4, 'Monitor', 800, 'valid', NOW()),
(5, 'Tablet', 1200, 'expired', NOW());

-- order_products
INSERT INTO order_products VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 1, 3),
(5, 4, 2);
