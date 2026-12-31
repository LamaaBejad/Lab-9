CREATE DATABASE Ecommerce;
USE Ecommerce;
CREATE TABLE users
(
   
    id         INT PRIMARY KEY AUTO_INCREMENT,
    user_name  VARCHAR(30) UNIQUE NOT NULL,
    password   VARCHAR(50) NOT NULL ,
    email      VARCHAR(50) UNIQUE,
    role       VARCHAR(10)  CHECK ( role IN ('admin','customer') ),
    balance    DECIMAL(10, 2) DEFAULT 0 CHECK (balance >= 0),
    created_at DATETIME   DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE categories
(
    
    id   INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20) UNIQUE NOT NULL

);

CREATE TABLE products
(
    
    id          INT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(50)    NOT NULL,
    price       DECIMAL(10, 2) NOT NULL CHECK ( price > 0 ),
    category_id INT            NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories (id)

);

CREATE TABLE orders
(
    
    id          INT PRIMARY KEY AUTO_INCREMENT,
    user_id     INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT         DEFAULT 1 CHECK ( quantity > 0),
    status      VARCHAR(10) DEFAULT 'pending' CHECK ( status IN ('pending', 'shipped', 'delivered') ),
    created_at  DATETIME    DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (id),
    FOREIGN KEY (product_id) REFERENCES products (id)


);
