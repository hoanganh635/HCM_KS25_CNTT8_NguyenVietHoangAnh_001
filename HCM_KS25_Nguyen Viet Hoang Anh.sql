CREATE DATABASE SalesManagement ;
USE SalesManagement ;

CREATE TABLE Product (
	Product_ID INT AUTO_INCREMENT PRIMARY KEY ,
    Product_Name VARCHAR(255)  NOT NULL ,
    ProductOfCompany VARCHAR(255) UNIQUE NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Quantity INT NOT NULL
);

CREATE TABLE Customer (
	Cus_ID INT AUTO_INCREMENT PRIMARY KEY ,
    Cus_name VARCHAR(255) NOT NULL ,
    Cus_email VARCHAR(255) NOT NULL UNIQUE ,
    Cus_Phonenumber VARCHAR(255) UNIQUE ,
    Cus_adress VARCHAR(255) NOT NULL 
);

CREATE TABLE Cus_Order (
	Order_ID INT AUTO_INCREMENT PRIMARY KEY ,
    Cus_ID INT AUTO_INCREMENT NOT NULL ,
    Order_date date NOT NULL DEFAULT (CURRENT_DATE),
    Price_total DECIMAL(10,2) NOT NULL,
    CONSTRAINT FOREIGN KEY (Cus_ID) REFERENCES Customer(Cus_ID)
);

CREATE TABLE Order_Detail (
	ID_detal INT AUTO_INCREMENT PRIMARY KEY ,
    Order_ID INT AUTO_INCREMENT NOT NULL ,
    Product_Name VARCHAR(255)  NOT NULL ,
    Price DECIMAL(10,2) NOT NULL,
    Quantity INT NOT NULL ,
    CONSTRAINT FOREIGN KEY (Product_Name) REFERENCES Product(Product_Name),
    CONSTRAINT FOREIGN KEY (Price) REFERENCES Product(Price),
    CONSTRAINT FOREIGN KEY (Quantity) REFERENCES Product(Quantity),
    CONSTRAINT FOREIGN KEY (Order_ID) REFERENCES Cus_Order(Order_ID)
);

ALTER TABLE Cus_Order 
ADD COLUMN NOTE VARCHAR(255);

ALTER TABLE Product 
RENAME COLUMN ProductOfCompany TO Lable ;

ALTER TABLE Order_Detail 
DROP COLUMN ID_detal,Product_Name,Price,Quantity ;

INSERT INTO Product 
VALUES(NULL,'May tinh','Apple',100000,20),
	  (NULL,'Dien thoai','Sam Sung',400000,10),
      (NULL,'Tu lanh','Toshiba',700000,50),
      (NULL,'May lanh','LG',600000,80),
      (NULL,'TV','Sony',300000,20);
      
INSERT INTO Customer 
VALUES(NULL,'Tuan','Tuan.It.@gmail.com','113311132','TP.HCM'),      
	  (NULL,'Quan','Quan.It.@gmail.com','093311132','HP'),
      (NULL,'Thuan','Thuan.It.@gmail.com','11331888','TP.HCM'),
      (NULL,'Luan','Luan.It.@gmail.com','113311999','TP.HCM'),
      (NULL,'an','an.It.@gmail.com','113311555','TP.HCM');
      
INSERT INTO Cus_Order
VALUES(NULL,NULL,DEFAULT,'100000'),
      (NULL,NULL,DEFAULT,'400000'),
      (NULL,NULL,DEFAULT,'700000'),
      (NULL,NULL,DEFAULT,'600000'),
      (NULL,NULL,DEFAULT,'300000');
      
INSERT INTO Order_Detail
VALUES(NULL,NULL,'May tinh','100000','20'),
	   (NULL,NULL,'Dien thoai','400000','10'),
       (NULL,NULL,'Tu lanh','700000','50'),
       (NULL,NULL,'May lanh','600000','80'),
       (NULL,NULL,'TV','300000','20');
       
UPDATE Product
SET Price = Price + Price*0.1 
WHERE Lable = 'Apple';

DELETE FROM Customer
WHERE Cus_Phonenumber = NULL;

SELECT  * FROM product 
WHERE Price < 20 AND Price > 10 ;





