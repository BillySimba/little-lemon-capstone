-- Little Lemon Capstone — Virtual Table, Prepared Statement & Stored Procedures
-- Implements: OrdersView, GetOrderDetail, GetMaxQuantity(), ManageBooking(),
-- CheckBooking(), AddValidBooking(), AddBooking(), UpdateBooking(), CancelBooking()

USE `LittleLemonDB`;

-- 1. Virtual Table: OrdersView (Quantity > 2)
CREATE OR REPLACE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost
FROM Orders
WHERE Quantity > 2;

-- 2. JOIN query: Customers with Orders > $150
SELECT c.CustomerID, c.FullName, o.OrderID, o.TotalCost, m.MenuName, mi.CourseName, mi.StarterName
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Menus m ON o.MenuID = m.MenuID
INNER JOIN MenuItems mi ON m.MenuItemsID = mi.MenuItemsID
WHERE o.TotalCost > 150
ORDER BY o.TotalCost ASC;

-- 3. Subquery with ANY: Menu items with > 2 orders
SELECT MenuName
FROM Menus
WHERE MenuID = ANY (SELECT MenuID FROM Orders WHERE Quantity > 2);

-- 4. Prepared Statement: GetOrderDetail
PREPARE GetOrderDetail FROM 'SELECT OrderID, Quantity, TotalCost FROM Orders WHERE CustomerID = ?';
SET @id = 1;
EXECUTE GetOrderDetail USING @id;

-- 5. Stored Procedure: GetMaxQuantity()
DROP PROCEDURE IF EXISTS GetMaxQuantity;
DELIMITER //
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS `Max Quantity in Order` FROM Orders;
END //
DELIMITER ;

-- 6. Stored Procedure: ManageBooking() / CheckBooking()
DROP PROCEDURE IF EXISTS ManageBooking;
DELIMITER //
CREATE PROCEDURE ManageBooking(IN booking_date DATE, IN table_no INT)
BEGIN
    DECLARE booking_count INT DEFAULT 0;
    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE BookingDate = booking_date AND TableNumber = table_no;

    IF booking_count > 0 THEN
        SELECT CONCAT('Table ', table_no, ' is already booked on ', booking_date) AS `Booking status`;
    ELSE
        SELECT CONCAT('Table ', table_no, ' is available on ', booking_date) AS `Booking status`;
    END IF;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS CheckBooking;
DELIMITER //
CREATE PROCEDURE CheckBooking(IN booking_date DATE, IN table_no INT)
BEGIN
    CALL ManageBooking(booking_date, table_no);
END //
DELIMITER ;

-- 7. Stored Procedure: AddValidBooking() (Transaction with ROLLBACK / COMMIT)
DROP PROCEDURE IF EXISTS AddValidBooking;
DELIMITER //
CREATE PROCEDURE AddValidBooking(IN booking_date DATE, IN table_no INT, IN cust_id INT)
BEGIN
    DECLARE booking_count INT DEFAULT 0;
    START TRANSACTION;
    SELECT COUNT(*) INTO booking_count
    FROM Bookings
    WHERE BookingDate = booking_date AND TableNumber = table_no;

    INSERT INTO Bookings (BookingDate, TableNumber, CustomerID)
    VALUES (booking_date, table_no, cust_id);

    IF booking_count > 0 THEN
        ROLLBACK;
        SELECT CONCAT('Table ', table_no, ' is already booked - booking cancelled') AS `Booking status`;
    ELSE
        COMMIT;
        SELECT CONCAT('Table ', table_no, ' booked successfully for ', booking_date) AS `Booking status`;
    END IF;
END //
DELIMITER ;

-- 8. Stored Procedure: AddBooking()
DROP PROCEDURE IF EXISTS AddBooking;
DELIMITER //
CREATE PROCEDURE AddBooking(IN booking_id INT, IN customer_id INT, IN booking_date DATE, IN table_no INT)
BEGIN
    INSERT INTO Bookings (BookingID, CustomerID, BookingDate, TableNumber)
    VALUES (booking_id, customer_id, booking_date, table_no);
    SELECT 'New booking added' AS Confirmation;
END //
DELIMITER ;

-- 9. Stored Procedure: UpdateBooking()
DROP PROCEDURE IF EXISTS UpdateBooking;
DELIMITER //
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END //
DELIMITER ;

-- 10. Stored Procedure: CancelBooking()
DROP PROCEDURE IF EXISTS CancelBooking;
DELIMITER //
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
END //
DELIMITER ;
