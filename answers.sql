SELECT 
OrderID
CustomerName,
LTRIM(RTRIM(value))AS Product
FROM PrductDetail
CROSS APPLY STRING_SPLIT(Products,'');

CREATE TABLE Orders(
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);
CREATE TABLE OrderDetails(
    OrderID INT,
    Product VARCHAR(100)
    Quantity INT,
    PRIMARY KEY(OrderID,Product),
    FOREIGN KEY(OrderID)REFERENCES Orders(OrderID)
);
CREATE TABLE Order AS
SELECT DISTINCT OrderID,CustomerName
FROM OrderDetails

CREATE TABLE OrderDetails_New AS
SELECT OrderID,Product,Quantity
FROM OrderDetails
    
