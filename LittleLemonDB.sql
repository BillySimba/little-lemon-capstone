-- MySQL Workbench Forward Engineering — LittleLemonDB
-- Author: Billy Simba | Meta Database Engineer Capstone

CREATE SCHEMA IF NOT EXISTS `LittleLemonDB` DEFAULT CHARACTER SET utf8mb4;
USE `LittleLemonDB`;

CREATE TABLE IF NOT EXISTS `Customers` (
  `CustomerID` INT NOT NULL AUTO_INCREMENT,
  `FullName` VARCHAR(150) NOT NULL,
  `ContactNumber` VARCHAR(30) NOT NULL,
  `Email` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`CustomerID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Staff` (
  `StaffID` INT NOT NULL AUTO_INCREMENT,
  `FullName` VARCHAR(150) NOT NULL,
  `Role` VARCHAR(80) NOT NULL,
  `Salary` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`StaffID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `MenuItems` (
  `MenuItemsID` INT NOT NULL AUTO_INCREMENT,
  `CourseName` VARCHAR(100) NOT NULL,
  `StarterName` VARCHAR(100) NOT NULL,
  `DesertName` VARCHAR(100) NOT NULL,
  `DrinkName` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`MenuItemsID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Menus` (
  `MenuID` INT NOT NULL AUTO_INCREMENT,
  `MenuName` VARCHAR(100) NOT NULL,
  `Cuisine` VARCHAR(60) NOT NULL,
  `MenuItemsID` INT NOT NULL,
  PRIMARY KEY (`MenuID`),
  CONSTRAINT `fk_menus_menuitems` FOREIGN KEY (`MenuItemsID`) REFERENCES `MenuItems` (`MenuItemsID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Bookings` (
  `BookingID` INT NOT NULL AUTO_INCREMENT,
  `BookingDate` DATE NOT NULL,
  `TableNumber` INT NOT NULL,
  `CustomerID` INT NOT NULL,
  `StaffID` INT NULL,
  PRIMARY KEY (`BookingID`),
  CONSTRAINT `fk_bookings_customer` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`),
  CONSTRAINT `fk_bookings_staff` FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `Orders` (
  `OrderID` INT NOT NULL AUTO_INCREMENT,
  `OrderDate` DATE NOT NULL,
  `Quantity` INT NOT NULL,
  `TotalCost` DECIMAL(10,2) NOT NULL,
  `CustomerID` INT NOT NULL,
  `MenuID` INT NOT NULL,
  `BookingID` INT NULL,
  `StaffID` INT NULL,
  PRIMARY KEY (`OrderID`),
  CONSTRAINT `fk_orders_customer` FOREIGN KEY (`CustomerID`) REFERENCES `Customers` (`CustomerID`),
  CONSTRAINT `fk_orders_menu` FOREIGN KEY (`MenuID`) REFERENCES `Menus` (`MenuID`),
  CONSTRAINT `fk_orders_booking` FOREIGN KEY (`BookingID`) REFERENCES `Bookings` (`BookingID`),
  CONSTRAINT `fk_orders_staff` FOREIGN KEY (`StaffID`) REFERENCES `Staff` (`StaffID`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `OrderDeliveryStatus` (
  `DeliveryID` INT NOT NULL AUTO_INCREMENT,
  `OrderID` INT NOT NULL,
  `DeliveryDate` DATE NULL,
  `Status` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`DeliveryID`),
  CONSTRAINT `fk_delivery_order` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`)
) ENGINE=InnoDB;

-- Seed Data for Testing
INSERT INTO Customers (CustomerID, FullName, ContactNumber, Email) VALUES
(1, 'Anna Iversen', '555-0101', 'anna.iversen@example.com'),
(2, 'Joakim Iversen', '555-0102', 'joakim.iversen@example.com'),
(3, 'Vanessa McCarthy', '555-0103', 'vanessa.m@example.com'),
(4, 'Marcos Romero', '555-0104', 'marcos.r@example.com');

INSERT INTO Staff (StaffID, FullName, Role, Salary) VALUES
(1, 'Mario Gollini', 'Manager', 70000.00),
(2, 'Adrian Gollini', 'Assistant Manager', 65000.00),
(3, 'Giorgos Dioudis', 'Head Chef', 50000.00);

INSERT INTO MenuItems (MenuItemsID, CourseName, StarterName, DesertName, DrinkName) VALUES
(1, 'Greek Salad', 'Olives', 'Greek Yoghurt', 'Athens White Wine'),
(2, 'Pizza', 'Minestrone', 'Cheesecake', 'Corfu Red Wine'),
(3, 'Kabasa', 'Falafel', 'Ice Cream', 'Turkish Coffee');

INSERT INTO Menus (MenuID, MenuName, Cuisine, MenuItemsID) VALUES
(1, 'Moussaka', 'Greek', 1),
(2, 'Manti', 'Italian', 2),
(3, 'Kabasa', 'Turkish', 3);

INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID, StaffID) VALUES
(1, '2022-10-10', 5, 1, 1),
(2, '2022-11-12', 3, 3, 1),
(3, '2022-10-11', 2, 2, 2),
(4, '2022-10-13', 2, 1, 2);

INSERT INTO Orders (OrderID, OrderDate, Quantity, TotalCost, CustomerID, MenuID, BookingID, StaffID) VALUES
(1, '2022-10-10', 3, 210.00, 1, 1, 1, 1),
(2, '2022-11-12', 2, 165.00, 3, 2, 2, 1),
(3, '2022-10-11', 5, 320.00, 2, 3, 3, 2),
(4, '2022-10-13', 1, 55.00, 4, 1, 4, 2);
