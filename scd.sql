create database products;
use products;
-- scd type 1
create table DimProduct_Type1(productID int primary key,
productname varchar(30) not null,
category varchar(20),
price decimal(10,2),
 suppier varchar(30));
 
insert into DimProduct_Type1 values
(101, 'Wireless Mouse', 'Electronics', 799, 'TechSource'),
(102, 'Office Chair', 'Furniture', 4500, 'ComfortWorks'),
(103, 'Notebook Set', 'Stationery', 150, 'PaperPlus'),
(104, 'LED Monitor', 'Electronics', 9500, 'TechSource'),
(105, 'Standing Desk', 'Furniture', 12000, 'ComfortWorks'),
(106, 'Backpack', 'Accessories', 1200, 'UrbanGear'),
(107, 'Water Bottle', 'Accessories', 350, 'UrbanGear'),
(108, 'Desk Lamp', 'Furniture', 899, 'ComfortWorks'),
(109, 'Bluetooth Speaker', 'Electronics', 2500, 'TechSource'),
(110, 'Notebook Cover', 'Stationery', 99, 'PaperPlus');
SELECT * FROM DimProduct_Type1;

update DimProduct_Type1 set price = 699 where productID = 101;
update DimProduct_Type1 set suppier = "VisionTech" where productID = 104;
update DimProduct_Type1 set category = "Accessories" where productID = 106;
update DimProduct_Type1 set price = 749 where productID = 108;
-- scd type 2
create table DimProduct_Type2 (productID int, productname varchar(30) not null, category varchar(30), price decimal(10,2), 
supplier varchar(30), start_date Date Not Null, End_date Date, IsCurrent tinyint Not Null,
Primary Key (ProductID, Start_date), Check (IsCurrent In (0,1)),
Check((IsCurrent = 1 And End_date is NUll) Or (IsCurrent = 0 And End_date Is Not Null)));

update DimProduct_Type2 set End_date = curdate(), IsCurrent = 0 where ProductID in(101, 104, 106, 108) and IsCurrent = 1;

INSERT INTO DimProduct_Type2 VALUES(101, 'Wireless Mouse', 'Electronics', 699,'TechSource', '2024-12-01', NULL, 1),
(104, 'LED Monitor', 'Electronics', 9500,'VisionTech', '2024-12-01', NULL, 1),
(106, 'Backpack', 'Travel', 1200, 'UrbanGear', '2024-12-01', NULL, 1),
(108, 'Desk Lamp', 'Furniture', 749, 'ComfortWorks', '2024-12-01', NULL, 1);

INSERT INTO DimProduct_Type2 VALUES
(102, 'Office Chair', 'Furniture', 4500, 'ComfortWorks', '2024-01-01', NULL, 1),
(103, 'Notebook Set', 'Stationery', 150, 'PaperPlus', '2024-01-01', NULL, 1),
(105, 'Standing Desk', 'Furniture', 12000, 'ComfortWorks', '2024-01-01', NULL, 1),
(107, 'Water Bottle', 'Accessories', 350, 'UrbanGear', '2024-01-01', NULL, 1),
(109, 'Bluetooth Speaker', 'Electronics', 2500, 'TechSource', '2024-01-01', NULL, 1),
(110, 'Notebook Cover', 'Stationery', 99, 'PaperPlus', '2024-01-01', NULL, 1);
INSERT INTO DimProduct_Type2 VALUES
(101, 'Wireless Mouse', 'Electronics', 799,'TechSource', '2024-01-01', '2024-11-30', 0);
SELECT * FROM DimProduct_Type2;
SELECT * FROM DimProduct_Type2 where productID = 101;

-- scd type 3
create table DimProduct_Type3 (productID int, productname varchar(30) not null, category varchar(30), previous_category varchar(30),
price decimal(10,2), previous_price decimal(10,2), supplier varchar(30), previous_supplier varchar(30));

INSERT INTO DimProduct_Type3 (ProductID, ProductName, Category, Previous_Category, Price, Previous_Price, Supplier, Previous_Supplier)
SELECT ProductID, ProductName, Category, NULL, Price, NULL, suppier, NULL
FROM DimProduct_Type1;
SELECT * FROM DimProduct_Type3;
UPDATE DimProduct_Type3 SET Previous_Price = 799
WHERE ProductID = 101;
UPDATE DimProduct_Type3 SET Previous_Price = 899
WHERE ProductID = 108;
UPDATE DimProduct_Type3 SET Previous_Supplier = 'TechSource'
WHERE ProductID = 104;
UPDATE DimProduct_Type3 SET Previous_Category = 'Accessories'
WHERE ProductID = 106;
ALTER TABLE DimProduct_Type3
ADD PRIMARY KEY (ProductID);

-- ques: 6
SELECT ProductID, Price, Start_Date, End_Date
FROM DimProduct_Type2
WHERE ProductID = 101;
 -- Type 1: It overwrites the old price when a change happens. It stores only the latest value (699), so the original price (799) is lost.
 -- Type 2: It maintains multiple historical records using Start_Date, End_Date, and IsCurrent. 
 --         We can retrieve the price valid on any date for which history was recorded.
 -- Type 3: It stores only the current value and one previous value. 
 --         It cannot reliably answer questions about arbitrary historical dates or multiple past changes.

type 1
101	Wireless Mouse	Electronics	699.00	TechSource
102	Office Chair	Furniture	4500.00	ComfortWorks
103	Notebook Set	Stationery	150.00	PaperPlus
104	LED Monitor	Electronics	9500.00	VisionTech
105	Standing Desk	Furniture	12000.00	ComfortWorks
106	Backpack	Accessories	1200.00	UrbanGear
107	Water Bottle	Accessories	350.00	UrbanGear
108	Desk Lamp	Furniture	749.00	ComfortWorks
109	Bluetooth Speaker	Electronics	2500.00	TechSource
110	Notebook Cover	Stationery	99.00	PaperPlus
				
type 2
101	Wireless Mouse	Electronics	799.00	TechSource	2024-01-01	2024-11-30	0
101	Wireless Mouse	Electronics	699.00	TechSource	2024-12-01		1

type 3
ProductID | productName | Category | Previous_Category | Price | Previous_Price | Supplier | Previous_Supplier
101	Wireless Mouse	Electronics		699.00	799.00	TechSource	
102	Office Chair	Furniture		4500.00		ComfortWorks	
103	Notebook Set	Stationery		150.00		PaperPlus	
104	LED Monitor	Electronics		9500.00		VisionTech	TechSource
105	Standing Desk	Furniture		12000.00		ComfortWorks	
106	Backpack	Accessories	Accessories	1200.00		UrbanGear	
107	Water Bottle	Accessories		350.00		UrbanGear	
108	Desk Lamp	Furniture		749.00	899.00	ComfortWorks	
109	Bluetooth Speaker	Electronics		2500.00		TechSource	
110	Notebook Cover	Stationery		99.00		PaperPlus	
							
							


