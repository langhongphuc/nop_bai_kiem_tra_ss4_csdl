CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR (50) NOT NULL
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR (50) NOT NULL UNIQUE,
    price DECIMAL (10, 2) CHECK (price > 0),
    stock INT CHECK (stock >= 0),
    category_id INT,
    FOREIGN KEY (Categories) REFERENCES Categories(Categories)
);

INSERT INTO Categories (category_name)
VALUES ('Điện tử'),
	   ('Thời trang');
       
INSERT INTO Products (product_name, price, stock, category_id)
VALUES ('iPhone 15', 25000000, 10, 1),
	   ('Samsung S23', 20000000, 5, 1),
       ('Áo sơ mi nam', 500000, 50, 2),
       ('Giày thể thao', 1200000, 20, 2);
       
UPDATE Products
SET price = 26000000
WHERE product_id = 1;

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT * FROM Products;
SELECT product_name FROM Products WHERE stock > 15;
SELECT  product_name FROM Products WHERE price >= 1000000 AND price <= 25000000;
SELECT product_name FROM Products WHERE product_name <> 'iPhone 15' AND stock > 0;
SELECT product_name FROM Products WHERE category_id <> 1 AND price > 500000;