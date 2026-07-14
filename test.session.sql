-- 1. Create CUSTOMER table
CREATE TABLE Customer (
    Customer_Id    VARCHAR2(20)    CONSTRAINT pk_customer PRIMARY KEY,
    Customer_Name  VARCHAR2(20)    CONSTRAINT nn_customer_name NOT NULL,
    Customer_Tel   NUMBER
);

-- 2. Create PRODUCT table
CREATE TABLE Product (
    Product_Id     VARCHAR2(20)    CONSTRAINT pk_product PRIMARY KEY,
    Product_Name   VARCHAR2(20)    CONSTRAINT nn_product_name NOT NULL,
    Price          NUMBER          CONSTRAINT pos_price CHECK (Price > 0)
);

-- 3. Create ORDERS table (after Customer and Product, because of Foreign Keys)
CREATE TABLE Orders (
    Customer_Id    VARCHAR2(20)    CONSTRAINT fk_customer REFERENCES Customer(Customer_Id),
    Product_Id     VARCHAR2(20)    CONSTRAINT fk_product  REFERENCES Product(Product_Id),
    Quantity       NUMBER,
    Total_Amount   NUMBER,
    CONSTRAINT pk_orders PRIMARY KEY (Customer_Id, Product_Id)
);
-- Add Category column to PRODUCT
ALTER TABLE Product
ADD Category VARCHAR2(20);

-- Add OrderDate column to ORDERS with SYSDATE as default
ALTER TABLE Orders
ADD OrderDate DATE DEFAULT SYSDATE;
