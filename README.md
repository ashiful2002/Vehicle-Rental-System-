# Vehicle Rental System - Database Design & SQL Queries

**Submitted by:** ashiful islam mukto
**Course/Assignment:** Vehicle Rental System - Database Assignment  
**Submission Date:** 30.12.2025  
**ERD Link:** [https://lucid.app/lucidchart/0c7247d0-929a-4c90-995d-17b6382ec0f8/edit?viewport_loc=-69%2C-740%2C1196%2C1572%2C0_0&invitationId=inv_4c335b5d-fdbf-4eca-bbc9-8c698155a5e8]

---

## Overview
This assignment demonstrates the design and implementation of a **Vehicle Rental System** database. It covers:

- Database design with **ERD (Entity-Relationship Diagram)**
- SQL queries to retrieve and analyze data
- Understanding of **relational database concepts**, including primary keys, foreign keys, and SQL operations

The system manages **users**, **vehicles**, and **bookings**, handling real-world business logic such as vehicle availability, booking status, and cost calculation.

---

## Part 1: ERD Design

The ERD represents the database schema with:

- **Tables:** `Users`, `Vehicles`, `Bookings`
- **Relationships:**
  - One-to-Many: `User → Bookings`
  - Many-to-One: `Bookings → Vehicle`
  - Logical One-to-One: Each booking connects exactly one user and one vehicle
- **Keys:**
  - **Primary Keys (PK):** `user_id`, `vehicle_id`, `booking_id`
  - **Foreign Keys (FK):** `bookings.user_id → users.user_id`, `bookings.vehicle_id → vehicles.vehicle_id`
- **Status Fields:** `availability_status` in vehicles, `booking_status` in bookings

**ERD Tool Used:** Lucidchart  
**Shareable Link:** [Insert Link]

---

## Part 2: SQL Queries

### Query 1: Retrieve booking info with customer and vehicle name (JOIN)
```sql
SELECT
    b.booking_id,
    u.name AS customer_name,
    v.vehicle_name AS vehicle_name,
    b.start_date,
    b.end_date,
    b.booking_status
FROM bookings AS b
INNER JOIN users AS u ON b.user_id = u.user_id
INNER JOIN vehicles AS v ON b.vehicle_id = v.vehicle_id;
```

### Query 2: Find vehicles never booked (NOT EXISTS)
```sql
SELECT *
FROM vehicles v
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.vehicle_id = v.vehicle_id
);
```

### Query 3: Retrieve all available vehicles of a specific type (WHERE)
```sql
SELECT *
FROM vehicles
WHERE vehicle_type = 'car' AND availability_status = 'available';
```

### Query 4: Total number of bookings per vehicle with more than 2 bookings (GROUP BY & HAVING)
```sql
SELECT v.vehicle_name, COUNT(*) AS total_bookings
FROM bookings AS b
INNER JOIN vehicles AS v ON b.vehicle_id = v.vehicle_id
GROUP BY v.vehicle_name
HAVING COUNT(*) > 2;
```

---

## Part 3: Theory Questions (Viva Preparation)

1. **What is a foreign key and why is it important?**  
   - A **foreign key** links one table to another and ensures **referential integrity**, preventing invalid data entry.

2. **Difference between WHERE and HAVING clauses:**  
   - `WHERE` filters rows **before aggregation**  
   - `HAVING` filters rows **after aggregation** (e.g., after `GROUP BY`)

3. **What is a primary key and its characteristics:**  
   - A **primary key** uniquely identifies each record in a table.  
   - It must be **unique**, **not null**, and **cannot have duplicate values**.

4. **Difference between INNER JOIN and LEFT JOIN:**  
   - **INNER JOIN** returns only rows with matching values in both tables.  
   - **LEFT JOIN** returns all rows from the left table, even if there is no match in the right table.

---

## Conclusion
- The ERD clearly represents relationships, keys, and status fields.  
- SQL queries demonstrate knowledge of **JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING**.  
- The assignment shows understanding of relational database concepts and practical query writing.

**This submission meets all requirements of the assignment and is ready for evaluation.**

