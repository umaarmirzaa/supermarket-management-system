----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--To model 1-to-1 relation a foreign key reference is needed of the other table and it needs a UNIQUE constraint.
CREATE TABLE CashRegister (
    crid INTEGER PRIMARY KEY,
    total_in INTEGER,
    total_out INTEGER,
    cid INTEGER UNIQUE,
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--For relation (sale to members) Members is the many side so the foreign key is reffering to Sale.
--Members Table with self-join, uses a Members attribute (that is not the primary key) as a Foreign Key in FOREIGN KEY REFERENCES
CREATE TABLE Members (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    email TEXT,
    phone_number TEXT,
    member_since DATE,
    referral_id INTEGER,
    FOREIGN KEY (referral_id) REFERENCES Members(mid)
);


-- Sale table has 4 relations; "Connected to", "For", "About", WEAK ENTITY "Attached to". ON DELETE CASCADE makes it
--clear that Receipt is the WEAK ENTITY in the table
--One sale can have many receipts
--(see receipt comments first) total_sale_price = summation of all the total_price (from receipt) in a sale
CREATE TABLE Sale (
    sid INTEGER PRIMARY KEY,
    time_of_transaction DATETIME,
    method_of_payment TEXT,
    total_sale_price REAL,
    crid INTEGER NOT NULL,
    mid INTEGER,
    FOREIGN KEY (crid) REFERENCES CashRegister(crid),
    FOREIGN KEY (mid) REFERENCES Members(mid)
);


--WEAK ENTITY (receipt), Composite PRIMARY KEY of Receipt_id and Sale_id.
--quantity refers to how many of each pid (type of products in the receipt, pid works like a real life barcode)
--total_price is calculated by finding the type of product and multiply it by the quantity in Receipt.
CREATE TABLE Receipt (
   rid INTEGER,
   sid INTEGER NOT NULL,
   pid INTEGER,
   quantity INTEGER,
   total_price REAL,
   PRIMARY KEY (rid, sid, pid),
   FOREIGN KEY (sid) REFERENCES Sale(sid) ON DELETE CASCADE,
   FOREIGN KEY (pid) REFERENCES Products(pid)
);



--Start of the "IS-A" Hierarchy,
--Main class named Products, all the attributes in Products are shared and copied to the subclasses below.
CREATE TABLE Products (
    pid INTEGER PRIMARY KEY,
    product_name TEXT,
    price REAL,
    stock INTEGER
);


--INTEGER NOT NULL is a binary constraint on attached attributes, done to enforce binary 0 (FALSE) or 1 (TRUE), NOT NULL
--is there to make sure an entry is required.
--Drinks table has its own drink_type to further specify what type of drinks

--To query product_name, price, quantity of Drinks, Food, NonFood respectfully. You need to query the subclass and then
--join it with the main table (Products) to get the specified attributes in Products.

CREATE TABLE Drinks (
    pid INTEGER PRIMARY KEY,
    drink_type TEXT,
    alcoholic INTEGER NOT NULL CHECK (alcoholic IN (0,1)),
    refrigerated INTEGER NOT NULL CHECK (refrigerated IN (0,1)),
    halal INTEGER NOT NULL CHECK (halal IN (0,1)),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);

--Same deal as Drinks, for food_type
CREATE TABLE Foods (
    pid INTEGER PRIMARY KEY,
    food_type TEXT,
    refrigerated INTEGER NOT NULL CHECK (refrigerated IN (0,1)),
    halal INTEGER NOT NULL CHECK (halal IN (0,1)),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);


-- Querying

-- Managers
INSERT INTO Manager VALUES (1, 'Mark Iplier', 36, 5.00);
INSERT INTO Manager VALUES (2, 'Rachel Dijon', 50, 6500.00);
INSERT INTO Manager VALUES (3, 'Shawn Detangler', 69, 4200.00);
INSERT INTO Manager VALUES (4, 'Sabrina Carpenter', 18, 2800.00);
INSERT INTO Manager VALUES (5, 'Ryan Gosling', 36, 3400.00);

-- Workers
INSERT INTO Workers VALUES (1001, 'Wade Barnes', 28, 169.0, 12.50);
INSERT INTO Workers VALUES (1002, 'Grace Lee', 23, 127.0, 11.00);
INSERT INTO Workers VALUES (1003, 'Guy Fiery', 35, 184.0, 13.00);
INSERT INTO Workers VALUES (1004, 'The Rick', 26, 145.0, 12.00);
INSERT INTO Workers VALUES (1005, 'Prajaat Rameesh', 31, 151.0, 12.75);

-- Supervises
INSERT INTO Supervises VALUES (1, 1001);
INSERT INTO Supervises VALUES (1, 1002);
INSERT INTO Supervises VALUES (2, 1003);
INSERT INTO Supervises VALUES (2, 1004);
INSERT INTO Supervises VALUES (3, 1005);
INSERT INTO Supervises VALUES (3, 1001); -- Worker 1001 supervised by two managers

-- Cashiers (crid FK → CashRegister; register 101 is shared by two cashiers)
INSERT INTO Cashiers VALUES (201, 'Tyrone Morrison', 22, 130.0, 15.50);
INSERT INTO Cashiers VALUES (202, 'Quan Mills', 25, 145.0, 24.00);
INSERT INTO Cashiers VALUES (203, 'Jack Johnson', 27, 160.0, 19.50);
INSERT INTO Cashiers VALUES (204, 'John Snow', 30, 155.0, 25.55);
INSERT INTO Cashiers VALUES (205, 'Jenny Ortega', 24, 140.0, 21.25);

-- CashRegisters
INSERT INTO CashRegister VALUES (101, 2538.00, 1200.00, 201);
INSERT INTO CashRegister VALUES (102, 3595.00, 2100.00, 202);
INSERT INTO CashRegister VALUES (103, 1280.00, 900.00, 203);
INSERT INTO CashRegister VALUES (104, 2175.00, 1500.00, 204);
INSERT INTO CashRegister VALUES (105, 1350.00, 1800.00, 205);

-- Oversee
INSERT INTO Oversee VALUES (1, 201);
INSERT INTO Oversee VALUES (1, 202);
INSERT INTO Oversee VALUES (1, 203);
INSERT INTO Oversee VALUES (3, 204);
INSERT INTO Oversee VALUES (4, 205);
INSERT INTO Oversee VALUES (4, 201); -- cashier 201 overseen by two managers

-- Members (self-join: referral_id points to the mid of the referrer)
INSERT INTO Members VALUES (301, 'Paul Walker',  'paul@hotmail.com',   '0612345678', '2022-01-15', NULL);
INSERT INTO Members VALUES (302, 'Quinn Adams',  'quinn@gmail.com',  '0623456789', '2022-03-20', 301);
INSERT INTO Members VALUES (303, 'Rachel Baker', 'rachel@outlook.com', '0634567890', '2023-05-10', 301);
INSERT INTO Members VALUES (304, 'Sam Carter',   'sam@gmail.com',    '0645678901', '2023-07-22', 302);
INSERT INTO Members VALUES (305, 'Tina Evans',   'tina@gmail.com',   '0656789012', '2024-02-01', 303);

-- Products (base table)
INSERT INTO Products VALUES (401, 'Bebszi 500ml',        1.50, 200);
INSERT INTO Products VALUES (402, 'Heineken 330ml',      2.20, 150);
INSERT INTO Products VALUES (403, 'White Bread',         1.20,  80);
INSERT INTO Products VALUES (404, 'Greek Yogurt',        1.80, 100);
INSERT INTO Products VALUES (405, 'Spa Red',             0.90, 300);
INSERT INTO Products VALUES (406, 'Batteries AA 4pack',    3.50,  60); -- neither Food nor Drink
INSERT INTO Products VALUES (407, 'Aloe Vera Water',      1.40, 175);
INSERT INTO Products VALUES (408, 'Croissant',           0.95,  50);

-- Drinks
INSERT INTO Drinks VALUES (401, 'Soft Drink',  0, 1, 1);
INSERT INTO Drinks VALUES (402, 'Beer',        1, 1, 0);
INSERT INTO Drinks VALUES (405, 'Water',       0, 1, 1);
INSERT INTO Drinks VALUES (407, 'Dairy Drink', 0, 1, 1);

-- Foods
INSERT INTO Foods VALUES (403, 'Baked Goods', 0, 1);
INSERT INTO Foods VALUES (404, 'Dairy',  1, 1);
INSERT INTO Foods VALUES (408, 'Baked Goods', 0, 1);

-- Sales
INSERT INTO Sale VALUES (501, '2024-06-01 10:15:00', 'Card',  7.20, 101, 301);
INSERT INTO Sale VALUES (502, '2024-06-01 11:30:00', 'Cash',  3.40, 102, 302);
INSERT INTO Sale VALUES (503, '2024-06-02 09:00:00', 'Card',  6.50, 103, NULL); -- Not a member but a customer
INSERT INTO Sale VALUES (504, '2024-06-02 14:45:00', 'Card',  4.40, 101, 303);
INSERT INTO Sale VALUES (505, '2024-06-03 16:20:00', 'Cash', 10.50, 104, 301);

-- Receipts (WEAK ENTITY — composite PK)
INSERT INTO Receipt VALUES (1, 501, 401, 5, 7.50);
INSERT INTO Receipt VALUES (1, 501, 403, 1, 1.20);
INSERT INTO Receipt VALUES (1, 501, 402, 1, 2.20);
INSERT INTO Receipt VALUES (2, 502, 405, 4, 3.60);
INSERT INTO Receipt VALUES (2, 502, 404, 1, 1.80);
INSERT INTO Receipt VALUES (3, 503, 408, 2, 1.90);
INSERT INTO Receipt VALUES (3, 503, 407, 2, 2.80);
INSERT INTO Receipt VALUES (4, 504, 403, 6, 7.20);
INSERT INTO Receipt VALUES (4, 504, 404, 1, 1.80);
INSERT INTO Receipt VALUES (5, 505, 402, 3, 6.60);
INSERT INTO Receipt VALUES (5, 505, 401, 8, 24.00);
INSERT INTO Receipt VALUES (5, 505, 406, 1, 3.50);


-- 3b We believe we captured all constraints in the ER-Diagram to SQL-DDL well.




-- 4a
SELECT *
FROM Members M
INNER JOIN Sale S
ON M.mid = S.mid
WHERE S.mid = 301;
-- 4b shows all the information of Members and Sale combined in one place, for a specific member


-- 4c
SELECT sid, SUM(quantity) AS [Types of Products]
FROM Receipt
GROUP BY sid
ORDER BY COUNT(quantity) DESC;
-- 4d For each Sale it shows the total amount of products in the receipt, from most to least amount.


-- 4e
SELECT fullname, 'Manager' AS role
FROM Manager
UNION
SELECT fullname, 'Cashier' AS role
FROM Cashiers
UNION
SELECT fullname, 'Store Worker' AS role
FROM Workers
ORDER BY role;
-- 4f This combines the names from different tables and adds a role label to show whether each person is a manager, cashier, or worker.

-- 4g
SELECT product_name
FROM Products
WHERE pid IN (
    SELECT pid
    FROM Receipt R
    JOIN Sale S ON S.sid = R.sid
    WHERE S.mid = 302
);
-- 4h Shows all the names of products that a specified member has bought.



-- 4i
SELECT R.sid, SUM(total_price)
FROM Receipt R
GROUP BY R.sid;
-- 4j Gets the total price of the receipt.


-- 4k
SELECT fullname, email
FROM Members
WHERE email LIKE '%@gmail.com';
-- 4l This query finds the names and email addresses of all members who registered using a gmail address

----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
----READ ME----
--Transaction is a keyword in sql i changed it to Sale in the code so also change it in the ERD
--TOOK AWAY non_food as it is either a food or drink if not, then it can just be a product. plus this makes the code easier for me.
--TOOK AWAY connection between transaction and Products as it didnt make sense when coding
--ADDED NEW connection between receipt and products
--Workers ssn needs a underline
--tid in transaction is now "sid"
--For receipt, since its a weak entity; weak entity attribute should not be a full uninterupted underline but a dotted underline.


CREATE TABLE Workers (
    ssn INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--Supervises relation is a separate table because of the (many-to-many relation), uses primary keys of workers and
--managers to make a composite key.
CREATE TABLE Supervises (
      mid INTEGER, ssn INTEGER,
      PRIMARY KEY (ssn, mid),
      FOREIGN KEY (mid) REFERENCES Manager(mid),
      FOREIGN KEY (ssn) REFERENCES Workers(ssn)
);


CREATE TABLE Manager (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    salary REAL
);

--Oversee relation (manager to cashier) (Many-to-Many) see line 11-12.
CREATE TABLE Oversee (
    mid INTEGER, cid INTEGER,
    PRIMARY KEY (mid, cid),
    FOREIGN KEY (mid) REFERENCES Manager(mid),
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--Cashier (1-to-1 relation, see CashRegister for constraint)
CREATE TABLE Cashiers (
    cid INTEGER PRIMARY KEY,
    fullname TEXT,
    age INTEGER,
    total_shift_hours REAL,
    wage_per_hour REAL
);

--To model 1-to-1 relation a foreign key reference is needed of the other table and it needs a UNIQUE constraint.
CREATE TABLE CashRegister (
    crid INTEGER PRIMARY KEY,
    total_in INTEGER,
    total_out INTEGER,
    cid INTEGER UNIQUE,
    FOREIGN KEY (cid) REFERENCES Cashiers(cid)
);

--For relation (sale to members) Members is the many side so the foreign key is reffering to Sale.
--Members Table with self-join, uses a Members attribute (that is not the primary key) as a Foreign Key in FOREIGN KEY REFERENCES
CREATE TABLE Members (
    mid INTEGER PRIMARY KEY,
    fullname TEXT,
    email TEXT,
    phone_number TEXT,
    member_since DATE,
    referral_id INTEGER,
    FOREIGN KEY (referral_id) REFERENCES Members(mid)
);


-- Sale table has 4 relations; "Connected to", "For", "About", WEAK ENTITY "Attached to". ON DELETE CASCADE makes it
--clear that Receipt is the WEAK ENTITY in the table
--One sale can have many receipts
--(see receipt comments first) total_sale_price = summation of all the total_price (from receipt) in a sale
CREATE TABLE Sale (
    sid INTEGER PRIMARY KEY,
    time_of_transaction DATETIME,
    method_of_payment TEXT,
    total_sale_price REAL,
    crid INTEGER NOT NULL,
    mid INTEGER,
    FOREIGN KEY (crid) REFERENCES CashRegister(crid),
    FOREIGN KEY (mid) REFERENCES Members(mid)
);


--WEAK ENTITY (receipt), Composite PRIMARY KEY of Receipt_id and Sale_id.
--quantity refers to how many of each pid (type of products in the receipt, pid works like a real life barcode)
--total_price is calculated by finding the type of product and multiply it by the quantity in Receipt.
CREATE TABLE Receipt (
   rid INTEGER,
   sid INTEGER NOT NULL,
   pid INTEGER,
   quantity INTEGER,
   total_price REAL,
   PRIMARY KEY (rid, sid, pid),
   FOREIGN KEY (sid) REFERENCES Sale(sid) ON DELETE CASCADE,
   FOREIGN KEY (pid) REFERENCES Products(pid)
);



--Start of the "IS-A" Hierarchy,
--Main class named Products, all the attributes in Products are shared and copied to the subclasses below.
CREATE TABLE Products (
    pid INTEGER PRIMARY KEY,
    product_name TEXT,
    price REAL,
    stock INTEGER
);


--INTEGER NOT NULL is a binary constraint on attached attributes, done to enforce binary 0 (FALSE) or 1 (TRUE), NOT NULL
--is there to make sure an entry is required.
--Drinks table has its own drink_type to further specify what type of drinks

--To query product_name, price, quantity of Drinks, Food, NonFood respectfully. You need to query the subclass and then
--join it with the main table (Products) to get the specified attributes in Products.

CREATE TABLE Drinks (
    pid INTEGER PRIMARY KEY,
    drink_type TEXT,
    alcoholic INTEGER NOT NULL CHECK (alcoholic IN (0,1)),
    refrigerated INTEGER NOT NULL CHECK (refrigerated IN (0,1)),
    halal INTEGER NOT NULL CHECK (halal IN (0,1)),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);

--Same deal as Drinks, for food_type
CREATE TABLE Foods (
    pid INTEGER PRIMARY KEY,
    food_type TEXT,
    refrigerated INTEGER NOT NULL CHECK (refrigerated IN (0,1)),
    halal INTEGER NOT NULL CHECK (halal IN (0,1)),
    FOREIGN KEY (pid) REFERENCES Products(pid)
);


-- Querying

-- Managers
INSERT INTO Manager VALUES (1, 'Mark Iplier', 36, 5.00);
INSERT INTO Manager VALUES (2, 'Rachel Dijon', 50, 6500.00);
INSERT INTO Manager VALUES (3, 'Shawn Detangler', 69, 4200.00);
INSERT INTO Manager VALUES (4, 'Sabrina Carpenter', 18, 2800.00);
INSERT INTO Manager VALUES (5, 'Ryan Gosling', 36, 3400.00);

-- Workers
INSERT INTO Workers VALUES (1001, 'Wade Barnes', 28, 169.0, 12.50);
INSERT INTO Workers VALUES (1002, 'Grace Lee', 23, 127.0, 11.00);
INSERT INTO Workers VALUES (1003, 'Guy Fiery', 35, 184.0, 13.00);
INSERT INTO Workers VALUES (1004, 'The Rick', 26, 145.0, 12.00);
INSERT INTO Workers VALUES (1005, 'Prajaat Rameesh', 31, 151.0, 12.75);

-- Supervises
INSERT INTO Supervises VALUES (1, 1001);
INSERT INTO Supervises VALUES (1, 1002);
INSERT INTO Supervises VALUES (2, 1003);
INSERT INTO Supervises VALUES (2, 1004);
INSERT INTO Supervises VALUES (3, 1005);
INSERT INTO Supervises VALUES (3, 1001); -- Worker 1001 supervised by two managers

-- Cashiers (crid FK → CashRegister; register 101 is shared by two cashiers)
INSERT INTO Cashiers VALUES (201, 'Tyrone Morrison', 22, 130.0, 15.50);
INSERT INTO Cashiers VALUES (202, 'Quan Mills', 25, 145.0, 24.00);
INSERT INTO Cashiers VALUES (203, 'Jack Johnson', 27, 160.0, 19.50);
INSERT INTO Cashiers VALUES (204, 'John Snow', 30, 155.0, 25.55);
INSERT INTO Cashiers VALUES (205, 'Jenny Ortega', 24, 140.0, 21.25);

-- CashRegisters
INSERT INTO CashRegister VALUES (101, 2538.00, 1200.00, 201);
INSERT INTO CashRegister VALUES (102, 3595.00, 2100.00, 202);
INSERT INTO CashRegister VALUES (103, 1280.00, 900.00, 203);
INSERT INTO CashRegister VALUES (104, 2175.00, 1500.00, 204);
INSERT INTO CashRegister VALUES (105, 1350.00, 1800.00, 205);

-- Oversee
INSERT INTO Oversee VALUES (1, 201);
INSERT INTO Oversee VALUES (1, 202);
INSERT INTO Oversee VALUES (1, 203);
INSERT INTO Oversee VALUES (3, 204);
INSERT INTO Oversee VALUES (4, 205);
INSERT INTO Oversee VALUES (4, 201); -- cashier 201 overseen by two managers

-- Members (self-join: referral_id points to the mid of the referrer)
INSERT INTO Members VALUES (301, 'Paul Walker',  'paul@hotmail.com',   '0612345678', '2022-01-15', NULL);
INSERT INTO Members VALUES (302, 'Quinn Adams',  'quinn@gmail.com',  '0623456789', '2022-03-20', 301);
INSERT INTO Members VALUES (303, 'Rachel Baker', 'rachel@outlook.com', '0634567890', '2023-05-10', 301);
INSERT INTO Members VALUES (304, 'Sam Carter',   'sam@gmail.com',    '0645678901', '2023-07-22', 302);
INSERT INTO Members VALUES (305, 'Tina Evans',   'tina@gmail.com',   '0656789012', '2024-02-01', 303);

-- Products (base table)
INSERT INTO Products VALUES (401, 'Bebszi 500ml',        1.50, 200);
INSERT INTO Products VALUES (402, 'Heineken 330ml',      2.20, 150);
INSERT INTO Products VALUES (403, 'White Bread',         1.20,  80);
INSERT INTO Products VALUES (404, 'Greek Yogurt',        1.80, 100);
INSERT INTO Products VALUES (405, 'Spa Red',             0.90, 300);
INSERT INTO Products VALUES (406, 'Batteries AA 4pack',    3.50,  60); -- neither Food nor Drink
INSERT INTO Products VALUES (407, 'Aloe Vera Water',      1.40, 175);
INSERT INTO Products VALUES (408, 'Croissant',           0.95,  50);

-- Drinks
INSERT INTO Drinks VALUES (401, 'Soft Drink',  0, 1, 1);
INSERT INTO Drinks VALUES (402, 'Beer',        1, 1, 0);
INSERT INTO Drinks VALUES (405, 'Water',       0, 1, 1);
INSERT INTO Drinks VALUES (407, 'Dairy Drink', 0, 1, 1);

-- Foods
INSERT INTO Foods VALUES (403, 'Baked Goods', 0, 1);
INSERT INTO Foods VALUES (404, 'Dairy',  1, 1);
INSERT INTO Foods VALUES (408, 'Baked Goods', 0, 1);

-- Sales
INSERT INTO Sale VALUES (501, '2024-06-01 10:15:00', 'Card',  7.20, 101, 301);
INSERT INTO Sale VALUES (502, '2024-06-01 11:30:00', 'Cash',  3.40, 102, 302);
INSERT INTO Sale VALUES (503, '2024-06-02 09:00:00', 'Card',  6.50, 103, NULL); -- Not a member but a customer
INSERT INTO Sale VALUES (504, '2024-06-02 14:45:00', 'Card',  4.40, 101, 303);
INSERT INTO Sale VALUES (505, '2024-06-03 16:20:00', 'Cash', 10.50, 104, 301);

-- Receipts (WEAK ENTITY — composite PK)
INSERT INTO Receipt VALUES (1, 501, 401, 5, 7.50);
INSERT INTO Receipt VALUES (1, 501, 403, 1, 1.20);
INSERT INTO Receipt VALUES (1, 501, 402, 1, 2.20);
INSERT INTO Receipt VALUES (2, 502, 405, 4, 3.60);
INSERT INTO Receipt VALUES (2, 502, 404, 1, 1.80);
INSERT INTO Receipt VALUES (3, 503, 408, 2, 1.90);
INSERT INTO Receipt VALUES (3, 503, 407, 2, 2.80);
INSERT INTO Receipt VALUES (4, 504, 403, 6, 7.20);
INSERT INTO Receipt VALUES (4, 504, 404, 1, 1.80);
INSERT INTO Receipt VALUES (5, 505, 402, 3, 6.60);
INSERT INTO Receipt VALUES (5, 505, 401, 8, 24.00);
INSERT INTO Receipt VALUES (5, 505, 406, 1, 3.50);


-- 3b We believe we captured all constraints in the ER-Diagram to SQL-DDL well.




-- 4a
SELECT *
FROM Members M
INNER JOIN Sale S
ON M.mid = S.mid
WHERE S.mid = 301;
-- 4b shows all the information of Members and Sale combined in one place, for a specific member


-- 4c
SELECT sid, SUM(quantity) AS [Types of Products]
FROM Receipt
GROUP BY sid
ORDER BY COUNT(quantity) DESC;
-- 4d For each Sale it shows the total amount of products in the receipt, from most to least amount.


-- 4e
SELECT fullname, 'Manager' AS role
FROM Manager
UNION
SELECT fullname, 'Cashier' AS role
FROM Cashiers
UNION
SELECT fullname, 'Store Worker' AS role
FROM Workers
ORDER BY role;
-- 4f This combines the names from different tables and adds a role label to show whether each person is a manager, cashier, or worker.

-- 4g
SELECT product_name
FROM Products
WHERE pid IN (
    SELECT pid
    FROM Receipt R
    JOIN Sale S ON S.sid = R.sid
    WHERE S.mid = 302
);
-- 4h Shows all the names of products that a specified member has bought.



-- 4i
SELECT R.sid, SUM(total_price)
FROM Receipt R
GROUP BY R.sid;
-- 4j Gets the total price of the receipt.


-- 4k
SELECT fullname, email
FROM Members
WHERE email LIKE '%@gmail.com';
-- 4l This query finds the names and email addresses of all members who registered using a gmail address

