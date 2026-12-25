-- SQLite schema for the Project 2 cleaned retail-orders dataset
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    Order_ID TEXT PRIMARY KEY,
    Customer TEXT,
    City TEXT,
    Order_Date TEXT,
    Product TEXT,
    Quantity INTEGER,
    Unit_Price REAL,
    Status TEXT,
    Customer_Age INTEGER
);
