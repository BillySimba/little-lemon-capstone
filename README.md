# Little Lemon Database Engineer Capstone (`db-capstone-project`)

**Author:** Billy Simba  
**Program:** Meta Database Engineer Professional Certificate — Database Engineer Capstone

## Project Components

| Deliverable | File | Description |
|---|---|---|
| **3NF ER Diagram** | [`LittleLemon_ER_Diagram.png`](./LittleLemon_ER_Diagram.png) | Normalized relational ER diagram (`Customers`, `Bookings`, `Orders`, `OrderDeliveryStatus`, `Menus`, `MenuItems`, `Staff`) |
| **MySQL Schema** | [`LittleLemonDB.sql`](./LittleLemonDB.sql) | Forward-engineered MySQL Workbench schema + seed data |
| **Stored Procedures & Queries** | [`LittleLemon_Procedures_and_Queries.sql`](./LittleLemon_Procedures_and_Queries.sql) | Implements `OrdersView`, `GetOrderDetail`, `GetMaxQuantity()`, `ManageBooking()`, `CheckBooking()`, `AddValidBooking()`, `AddBooking()`, `UpdateBooking()`, and `CancelBooking()` |
| **Python Database Client** | [`LittleLemon_Python_Client.ipynb`](./LittleLemon_Python_Client.ipynb) | MySQL Connector/Python client notebook testing `SHOW TABLES`, `JOIN` promo query (`> $60`), and all 5 stored procedures |
| **Tableau Sales & Profits Dashboard** | [`LittleLemon_Tableau_Dashboard.png`](./LittleLemon_Tableau_Dashboard.png) | Customer Sales, 2019–2022 Profit Trend, Cuisine Comparison, and Sales Bubble Chart |

## Entity-Relationship Diagram
![Little Lemon ER Diagram](./LittleLemon_ER_Diagram.png)

## Tableau Sales & Profits Dashboard
![Little Lemon Tableau Dashboard](./LittleLemon_Tableau_Dashboard.png)
