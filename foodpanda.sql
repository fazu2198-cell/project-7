CREATE DATABASE menufilter;
USE menufilter;
CREATE TABLE Menu (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(100),
    Category VARCHAR(50),
    Price INT,
    IsAvailable BOOLEAN
);
INSERT INTO Menu (ItemID, ItemName, Category, Price, IsAvailable)
VALUES
(1, 'Zinger Burger', 'Burgers', 450, 1),
(2, 'Beef Burger', 'Burgers', 750, 1),
(3, 'Cheese Burger', 'Burgers', 900, 1),
(4, 'Chicken Burger', 'Burgers', 550, 0),
(5, 'French Fries', 'Snacks', 300, 1),
(6, 'Pepsi', 'Drinks', 150, 1);
SELECT ItemName, Price
FROM Menu
WHERE Category = 'Burgers'
AND Price < 800
AND IsAvailable = 1
ORDER BY Price ASC;