-- Active: 1794281816044@@127.0.0.1@5432@dql_sql_practice
-- ============================================================================
-- *** Topic: ORDER BY, LIMIT, OFFSET & PAGINATION (Full Detailed Notes) ***
-- ============================================================================

/*
   1. Basic Concept:
      - ORDER BY   : Data-ke choto theke boro (ASC) ba boro theke choto (DESC) 
                     serial-e sajay (Number ebong Text duitar oporei kaj kore).
      - LIMIT      : Output-e mot koyta row dekhabe ta fixed kore dey.
      - OFFSET     : Shuru theke koyta row SKIP (bad) diye porer gulo dekhabe ta bole dey.
      - PAGINATION : LIMIT ar OFFSET eksathe use kore website/app-er Page 1, Page 2, 
                     Page 3 bananor system.

   2. Golden Pagination Formula (Backend API-te sobsomoy lage):
      - Formula :  OFFSET = (Page_Number - 1) * LIMIT
      - Example (Per page 10 items):
          * Page 1 -> LIMIT 10 OFFSET 0   -> (1 - 1) * 10 = 0  (Skip 0, Take 10)
          * Page 2 -> LIMIT 10 OFFSET 10  -> (2 - 1) * 10 = 10 (Skip 10, Take 10)
          * Page 3 -> LIMIT 10 OFFSET 20  -> (3 - 1) * 10 = 20 (Skip 20, Take 10)

   3. SQL Query Execution Order:
      FROM  -->  WHERE  -->  GROUP BY  -->  HAVING  -->  SELECT  -->  ORDER BY  -->  LIMIT  -->  OFFSET
*/


-- ============================================================================
-- *** Step 1: Create Practice Table (products) ***
-- ============================================================================

/*
   1. Note:
      - Jodi ei database-e age theke 'products' table thake, tobe niche comment kora 
        DROP TABLE line-ti un-comment kore age run kore nibe, tarpor CREATE TABLE chalabe.
*/

-- DROP TABLE IF EXISTS products;


CREATE DATABASE dql_sql_practice;

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(100),
    price NUMERIC(10,2),
    stock INT
);


-- ============================================================================
-- *** Step 2: Insert 100 Dummy Data Records ***
-- ============================================================================

/*
   1. Data Summary (Total 100 Rows):
      - 10 Categories (Electronics, Furniture, Clothing, Groceries, Home Appliances, 
        Gadgets, Books, Sports, Personal Care, Kitchen) -> Prottek category-te 10 ta kore product.
*/

INSERT INTO products (product_name, category, price, stock) VALUES

('Laptop', 'Electronics', 850.00, 25),
('Mouse', 'Electronics', 15.00, 120),
('Keyboard', 'Electronics', 30.00, 80),
('Monitor', 'Electronics', 220.00, 35),
('Headphone', 'Electronics', 45.00, 60),
('Laptop Pro', 'Electronics', 900.00, 20),
('Wireless Mouse', 'Electronics', 18.00, 110),
('Mechanical Keyboard', 'Electronics', 35.00, 75),
('Curved Monitor', 'Electronics', 250.00, 30),
('Gaming Headphone', 'Electronics', 50.00, 55),


('Chair', 'Furniture', 120.00, 40),
('Table', 'Furniture', 180.00, 20),
('Sofa', 'Furniture', 650.00, 10),
('Bed', 'Furniture', 550.00, 12),
('Wardrobe', 'Furniture', 700.00, 8),
('Bookshelf', 'Furniture', 140.00, 25),
('Dining Table', 'Furniture', 480.00, 15),
('Office Desk', 'Furniture', 260.00, 18),
('Stool', 'Furniture', 45.00, 50),
('Large Wardrobe', 'Furniture', 720.00, 7),

('Cotton T-Shirt', 'Clothing', 12.00, 200),
('Denim Jeans', 'Clothing', 35.00, 140),
('Winter Jacket', 'Clothing', 75.00, 65),
('Formal Shirt', 'Clothing', 28.00, 95),
('Polo Shirt', 'Clothing', 22.00, 130),
('Hoodie', 'Clothing', 40.00, 85),
('Sneakers', 'Clothing', 60.00, 70),
('Leather Belt', 'Clothing', 16.00, 150),
('Cap', 'Clothing', 10.00, 180),
('Sports Shorts', 'Clothing', 18.00, 115),

('Basmati Rice 5kg', 'Groceries', 14.00, 300),
('Cooking Oil 2L', 'Groceries', 9.50, 250),
('Brown Sugar 1kg', 'Groceries', 3.00, 400),
('Green Tea Pack', 'Groceries', 6.50, 190),
('Olive Oil 1L', 'Groceries', 15.00, 110),
('Honey 500g', 'Groceries', 8.00, 160),
('Almonds 500g', 'Groceries', 12.50, 140),
('Oats 1kg', 'Groceries', 5.50, 220),
('Coffee Jar', 'Groceries', 11.00, 175),
('Dark Chocolate', 'Groceries', 4.50, 260),


('Microwave Oven', 'Home Appliances', 210.00, 22),
('Electric Kettle', 'Home Appliances', 32.00, 90),
('Blender', 'Home Appliances', 55.00, 65),
('Air Fryer', 'Home Appliances', 130.00, 30),
('Vacuum Cleaner', 'Home Appliances', 160.00, 25),
('Steam Iron', 'Home Appliances', 28.00, 85),
('Room Heater', 'Home Appliances', 48.00, 40),
('Water Purifier', 'Home Appliances', 190.00, 18),
('Ceiling Fan', 'Home Appliances', 65.00, 55),
('Toaster', 'Home Appliances', 26.00, 75),

('Smart Watch', 'Gadgets', 150.00, 50),
('Bluetooth Speaker', 'Gadgets', 42.00, 80),
('Power Bank 20000mAh', 'Gadgets', 35.00, 100),
('Earbuds', 'Gadgets', 38.00, 95),
('Tablet', 'Gadgets', 320.00, 28),
('Phone', 'Gadgets', 700.00, 28),
('Webcam HD', 'Gadgets', 48.00, 60),
('USB-C Hub', 'Gadgets', 25.00, 110),
('Action Camera', 'Gadgets', 240.00, 19),
('Router WiFi 6', 'Gadgets', 85.00, 45),

('SQL Mastery Book', 'Books', 24.00, 90),
('Python Crash Course', 'Books', 29.00, 85),
('Clean Code Book', 'Books', 34.00, 70),
('System Design Guide', 'Books', 38.00, 60),
('Hardcover Notebook', 'Stationery', 6.00, 300),
('Gel Pen Set', 'Stationery', 4.00, 450),
('Desk Organizer', 'Stationery', 14.00, 120),
('Whiteboard Marker', 'Stationery', 5.00, 280),
('Sticky Notes Pack', 'Stationery', 3.00, 500),
('Laptop Stand', 'Stationery', 27.00, 95),

('Yoga Mat', 'Sports', 20.00, 110),
('Dumbbell Set 10kg', 'Sports', 45.00, 50),
('Football', 'Sports', 25.00, 85),
('Cricket Bat', 'Sports', 65.00, 40),
('Badminton Racket', 'Sports', 32.00, 75),
('Skipping Rope', 'Sports', 8.00, 200),
('Gym Bag', 'Sports', 28.00, 90),
('Water Bottle 1L', 'Sports', 11.00, 180),
('Resistance Bands', 'Sports', 15.00, 130),
('Treadmill', 'Sports', 680.00, 6),

('Sunscreen SPF 50', 'Personal Care', 14.00, 150),
('Moisturizer Cream', 'Personal Care', 12.00, 165),
('Hair Oil', 'Personal Care', 7.50, 220),
('Perfume', 'Personal Care', 35.00, 80),
('Electric Trimmer', 'Personal Care', 29.00, 95),
('Soap', 'Personal Care', 3.50, 380),
('Shampoo', 'Personal Care', 9.00, 170),
('Toothpaste', 'Personal Care', 5.00, 210),
('Face Wash', 'Personal Care', 8.00, 130),
('Body Lotion', 'Personal Care', 10.50, 145),

('Non-Stick Frying Pan', 'Kitchen', 28.00, 85),
('Pressure Cooker', 'Kitchen', 52.00, 45),
('Chef Knife Set', 'Kitchen', 36.00, 70),
('Dinner Plate Set', 'Kitchen', 44.00, 50),
('Glass Jar Set', 'Kitchen', 16.00, 125),
('Chopping Board', 'Kitchen', 9.00, 190),
('Coffee Mug', 'Kitchen', 6.50, 240),
('Lunch Box', 'Kitchen', 13.00, 160),
('Thermos Flask', 'Kitchen', 19.00, 115),
('Spice Rack', 'Kitchen', 22.00, 90);


-- ============================================================================
-- *** Step 3: ORDER BY (Data Sorting — ASC & DESC) ***
-- ============================================================================

/*
   Query 3(a): Price Sorting (Numeric Column)
   - ASC  : Choto theke boro (Lowest price -> Highest price). Default-o ASC thake.
   - DESC : Boro theke choto (Highest price -> Lowest price).
*/
SELECT * FROM products ORDER BY price ASC;

SELECT * FROM products ORDER BY price DESC;


/*
   Query 3(b): Product Name Sorting (Alphabetical / Text Column)
   - ASC  : A to Z serial-e sajabe (Air Fryer, Almonds...).
   - DESC : Z to A ulto serial-e sajabe (Yoga Mat, Wireless Mouse...).
*/
SELECT * FROM products ORDER BY product_name ASC;

SELECT * FROM products ORDER BY product_name DESC;


-- ============================================================================
-- *** Step 4: LIMIT (Top / Latest N Records Ber Kora) ***
-- ============================================================================

/*
   Query 4(a): Prothom 10 ta product dekha
   - Kaj : Table theke jekono prothom 10 ta row return korbe.
*/
SELECT * FROM products LIMIT 10;


/*
   Query 4(b): Latest 5 Products (Sobcheye sheshe add kora 5 ta product)
   - Logic : 'id DESC' dile boro id (100, 99, 98, 97, 96) upore ashbe, ar 'LIMIT 5' 
             dile sudhu oi top 5 ta dekhabe. (New arrivals dekhanor best way).
*/
SELECT * FROM products ORDER BY id DESC LIMIT 5;


/*
   Query 4(c): Top 5 Most Expensive Products (Sobcheye dami 5 ta product)
   - Logic : 'price DESC' diye dami product upore ene 'LIMIT 5' diye top 5 ta neya hoyeche.
   - Output: Laptop Pro (900), Laptop (850), Large Wardrobe (720), Wardrobe (700), Phone (700).
*/
SELECT * FROM products ORDER BY price DESC LIMIT 5;


-- ============================================================================
-- *** Step 5: OFFSET & PAGINATION (Page-by-Page Data Load Kora) ***
-- ============================================================================

/*
   Pattern A: Per Page 5 Items (LIMIT 5)
   - Formula : OFFSET = (Page - 1) * 5
   - Kaj     : Prottek page-e 5 ta kore product dekhabe.
*/
SELECT * FROM products LIMIT 5 OFFSET 0;   -- SKIP 0, TAKE 5  ---> Page 01 (id: 1 - 5)

SELECT * FROM products LIMIT 5 OFFSET 5;   -- SKIP 5, TAKE 5  ---> Page 02 (id: 6 - 10)

SELECT * FROM products LIMIT 5 OFFSET 10;  -- SKIP 10, TAKE 5 ---> Page 03 (id: 11 - 15)

SELECT * FROM products LIMIT 5 OFFSET 15;  -- SKIP 15, TAKE 5 ---> Page 04 (id: 16 - 20)

SELECT * FROM products LIMIT 5 OFFSET 20;  -- SKIP 20, TAKE 5 ---> Page 05 (id: 21 - 25)

SELECT * FROM products LIMIT 5 OFFSET 25;  -- SKIP 25, TAKE 5 ---> Page 06 (id: 26 - 30)


/*
   Pattern B: Per Page 10 Items (LIMIT 10)
   - Formula : OFFSET = (Page - 1) * 10
   - Kaj     : Prottek page-e 10 ta kore product dekhabe (100 row-er jonno total 10 page).
   - Pro Tip : Real project-e pagination korar somoy sathe 'ORDER BY id ASC' ba 'DESC' 
               deya uchit, jate page change korle row-er serial elomelo na hoy.
*/
SELECT * FROM products LIMIT 10 OFFSET 0;  -- SKIP 0, TAKE 10  ---> Page 01 (id: 1 - 10)

SELECT * FROM products LIMIT 10 OFFSET 10; -- SKIP 10, TAKE 10 ---> Page 02 (id: 11 - 20)

SELECT * FROM products LIMIT 10 OFFSET 20; -- SKIP 20, TAKE 10 ---> Page 03 (id: 21 - 30)

SELECT * FROM products LIMIT 10 OFFSET 30; -- SKIP 30, TAKE 10 ---> Page 04 (id: 31 - 40)