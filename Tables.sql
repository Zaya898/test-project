USE CUmongolia;
GO
CREATE TABLE Branch (
    branch_id INT IDENTITY(1,1) PRIMARY KEY,
    b_name NVARCHAR(100),
    b_address NVARCHAR(200),
    b_phone NVARCHAR(20),
    manager_name NVARCHAR(100)
);
CREATE TABLE Category (
    Category_id INT IDENTITY(1,1) PRIMARY KEY,
    Category_name NVARCHAR(100)
);
CREATE TABLE Employee (
    E_id INT IDENTITY(1,1) PRIMARY KEY,
    E_name NVARCHAR(100),
    E_phone NVARCHAR(20),
    Role NVARCHAR(50),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Product  (
    Product_id INT IDENTITY(1,1) PRIMARY KEY,
    Barcode NVARCHAR(50),
    P_name NVARCHAR(100),
    Category_id INT,
    Price DECIMAL(10,2),
    Cost DECIMAL(10,2),
    FOREIGN KEY (Category_id) REFERENCES Category(Category_id)
);
CREATE TABLE Sale (
    Sale_id INT IDENTITY(1,1) PRIMARY KEY,
    Sale_date DATE,
    Total_amount DECIMAL(10,2),
    E_id INT,
    branch_id INT,
    payment NVARCHAR(20),
    FOREIGN KEY (E_id) REFERENCES Employee(E_id),
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Sale_item (
    Sale_item_id INT IDENTITY(1,1) PRIMARY KEY,
    Sale_id INT,
    Product_id INT,
    Quantity INT,
    Unit_price DECIMAL(10,2),
    FOREIGN KEY (Sale_id) REFERENCES Sale(Sale_id),
    FOREIGN KEY (Product_id) REFERENCES Product(Product_id)
);
CREATE TABLE Daily_Sales_Report (
    Sale_date DATE,
    branch_id INT,
    Total_amount DECIMAL(12,2)
);
