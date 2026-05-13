# README – Supermarket Database System

## Project Overview
This project is a supermarket database management system built using SQL.

The database models:
- Workers
- Managers
- Cashiers
- Members
- Sales
- Receipts
- Products

The project demonstrates relational database concepts including:
- Primary Keys
- Foreign Keys
- Weak Entities
- Many-to-Many relationships
- One-to-One relationships
- Self-Joins
- IS-A hierarchy (inheritance)

The database also includes sample data and example SQL queries.

---

# Important Changes Made

The following changes were made and should also be reflected in the ER Diagram:

## 1. Transaction renamed to Sale
`Transaction` is a reserved SQL keyword, so it was renamed to `Sale`.

## 2. tid renamed to sid
Since the table became `Sale`, the identifier changed from `tid` to `sid`.

## 3. Non_Food removed
The `Non_Food` entity was removed because products can simply exist as generic products if they are neither food nor drink.

This also simplified the database structure.

## 4. Removed relationship between Sale and Products
The direct relationship between `Sale` and `Products` was removed because it did not make sense structurally.

The relationship is now handled through the `Receipt` table.

## 5. Added relationship between Receipt and Products
`Receipt` now connects sales to purchased products.

## 6. Workers.ssn must be underlined in ERD
`ssn` is the primary key of `Workers`.

## 7. Receipt is a Weak Entity
Since `Receipt` depends on `Sale`, its weak entity attribute in the ER Diagram should use a dotted/partial underline instead of a full underline.

---

# Database Structure

## Workers
Stores regular workers.

Attributes:
- ssn (Primary Key)
- fullname
- age
- total_shift_hours
- wage_per_hour

---

## Manager
Stores manager information.

Attributes:
- mid (Primary Key)
- fullname
- age
- salary

---

## Cashiers
Stores cashier information.

Attributes:
- cid (Primary Key)
- fullname
- age
- total_shift_hours
- wage_per_hour

---

## CashRegister
Represents cash registers used by cashiers.

Attributes:
- crid (Primary Key)
- total_in
- total_out
- cid (Unique Foreign Key)

This models a one-to-one relationship between Cashier and CashRegister.

---

## Members
Represents supermarket members/customers.

Attributes:
- mid (Primary Key)
- fullname
- email
- phone_number
- member_since
- referral_id

`referral_id` references another member, creating a self-join relationship.

---

## Sale
Represents customer purchases.

Attributes:
- sid (Primary Key)
- time_of_transaction
- method_of_payment
- total_sale_price
- crid (Foreign Key)
- mid (Foreign Key)

One member can have many sales.

---

## Receipt (Weak Entity)
Represents detailed purchase information for a sale.

Attributes:
- rid
- sid
- pid
- quantity
- total_price

Composite Primary Key:
- (rid, sid, pid)

Relationships:
- References Sale
- References Products

`ON DELETE CASCADE` is used because Receipt depends on Sale.

---

## Products
Base entity for all products.

Attributes:
- pid (Primary Key)
- product_name
- price
- stock

---

## Drinks
Subclass of Products.

Attributes:
- pid (Primary Key + Foreign Key)
- drink_type
- alcoholic
- refrigerated
- halal

Binary constraints are enforced using:
```sql
CHECK (value IN (0,1))
```

---

## Foods
Subclass of Products.

Attributes:
- pid (Primary Key + Foreign Key)
- food_type
- refrigerated
- halal

---

# Relationships

## Supervises
Many-to-Many relationship between:
- Manager
- Workers

Composite Primary Key:
```sql
(ssn, mid)
```

---

## Oversee
Many-to-Many relationship between:
- Manager
- Cashiers

Composite Primary Key:
```sql
(mid, cid)
```

---

# IS-A Hierarchy

Inheritance is implemented using:
- Products (parent table)
- Drinks (subclass)
- Foods (subclass)

Shared attributes remain in `Products`, while specialized attributes are stored in subclass tables.

---

# Weak Entity Explanation

`Receipt` is modeled as a weak entity because:
- A receipt cannot exist without a sale
- Its existence depends on `Sale`

This is enforced using:
```sql
FOREIGN KEY (sid) REFERENCES Sale(sid) ON DELETE CASCADE
```

---

# Example Queries Included

## Member Purchase History
Uses `INNER JOIN` to show all sales for a specific member.

## Product Count per Sale
Uses:
- GROUP BY
- SUM
- ORDER BY

Shows the amount of products purchased in each sale.

## Combined Employee Roles
Uses `UNION` to combine:
- Managers
- Cashiers
- Workers

Into a single result set.

## Products Bought by a Member
Uses:
- Subqueries
- JOIN operations

To show products purchased by a specific member.

## Receipt Total Calculation
Uses:
```sql
SUM(total_price)
```

## Gmail Member Filter
Uses:
```sql
LIKE '%@gmail.com'
```

To find members using Gmail addresses.

---

# SQL Concepts Demonstrated

This project demonstrates:
- SQL DDL
- SQL DML
- Composite Primary Keys
- Foreign Keys
- Weak Entities
- Self Joins
- One-to-One relationships
- Many-to-Many relationships
- Subqueries
- Aggregation
- UNION operations
- Inheritance / IS-A hierarchy

---

# Notes

- The database is written using SQL syntax compatible with SQLite.
- Sample data is included for testing.
- The ER Diagram should match the final SQL implementation after all listed modifications are applied.
