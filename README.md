# Movie Booking System (SQL Mini Project)

## Problem Statement
Managing cinema operations manually leads to seat conflicts, revenue loss, and lack of booking insights.  
This project provides a structured database solution to manage movies, shows, seat bookings, user accounts, and box-office analytics efficiently.

---

## Project Overview
The Movie Booking System is a relational database project built using **MySQL**.  
It is designed to digitally manage core cinema operations such as movie scheduling, seat booking, payment tracking, and revenue reporting.

The system uses a **normalized relational schema** and demonstrates how SQL can efficiently handle real-world ticketing workflows — including concurrent booking safety enforced through triggers.

---

## Objectives
- Store and manage movies, screens, shows and seat information
- Handle user registration and ticket bookings
- Analyse revenue, occupancy and user activity
- Ensure data integrity and role-based security

---

## Key Concepts Used

| Concept | Description |
|---|---|
| **DDL & DML** | Table creation and data manipulation |
| **Constraints** | PRIMARY KEY, FOREIGN KEY, CHECK, NOT NULL, UNIQUE |
| **Indexes** | Query performance optimization |
| **Views** | Simplified reporting using virtual tables |
| **SQL Queries** | JOIN, GROUP BY, HAVING, Subqueries, Aggregations |
| **Stored Procedures** | Reusable parameterized SQL logic |
| **Triggers** | Automatic rule enforcement |
| **Window Functions** | Ranking and running totals |
| **RBAC** | Role-Based Access Control |

---

## Database Schema

### Tables
- **Movies** – Stores movie title, genre, duration and language
- **Screens** – Theatre screens where shows are held
- **Shows** – Each scheduled movie show with date, time and status
- **Users** – Registered customers with login credentials
- **Seats** – Individual seats mapped to each screen
- **Bookings** – Each ticket booking linking user, show, seat and payment

### Relationships
- One Movie → Many Shows
- One Screen → Many Shows
- One Screen → Many Seats
- One User → Many Bookings
- One Show → Many Bookings

---

## Key Features

### Data Integrity
- Primary Keys and Foreign Keys enforce all table relationships
- UNIQUE constraint prevents duplicate usernames and double seat assignments
- CHECK constraint ensures valid movie duration values

### Performance Optimization
- Indexes on movie_id, show_date, user_id and show_id improve query speed

### Reporting and Analytics
- Views for real-time seat availability, booking history and revenue summary
- Queries for:
  - Most booked movies and top revenue generators
  - Monthly ticket sales and revenue trends
  - Show-wise occupancy rates
  - User activity and spending patterns
  - Cancellation rates, language-wise and genre-wise revenue

### Advanced SQL Features
- Stored Procedures for user booking history and available seat lookup
- Trigger to prevent double-booking the same seat
- Window Functions for genre-wise revenue ranking and running totals

### Security (RBAC)
- Role-based access control for:
  - Admin
  - Cashier
  - Customer

---

## Project Structure

```
SQL_MiniProject/
│
├── README.md
├── Movie_Booking_System_SQL_Documentation.pdf
├── movie_booking_system.sql
│
└── Output Screenshots/
    ├── query_results_1.png
    ├── query_results_2.png
    ├── views_output.png
    └── procedure_output.png
```

---

## How to Run

1. Open **MySQL Workbench**

2. Create database:
```sql
CREATE DATABASE movie_booking_system;
USE movie_booking_system;
```

3. Run the SQL file:
```sql
SOURCE movie_booking_system.sql;
```

---

## Sample Procedure Calls

```sql
-- Get all bookings for a user
CALL GetUserBookings('karthick');


```

---

## RBAC — Restricted Access Demo

```sql
-- Login as customer_user and try accessing Bookings directly
SELECT * FROM Bookings;
-- ERROR 1142: SELECT command denied to user
--             'customer_user'@'localhost' for table 'Bookings'
```

---

## Detailed Documentation

For complete explanation including schema design, all 15 queries, stored procedures, trigger, window functions and RBAC, refer to:  
**Movie Booking System-SQL Mini Project Documentation.pdf** (available in this repository)