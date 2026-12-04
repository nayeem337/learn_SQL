-- Active: 1794281816044@@127.0.0.1@5432@sales_db
-- Active: 1794281816044@@127.0.0.1@5432@dql_sql_practice
-- ============================================================================
-- *** Topic: GROUP BY and HAVING Clause (Full Detailed Notes) ***
-- ============================================================================

/*
   1. Basic Concept (GROUP BY ar HAVING kivabe kaj kore?):
      - GROUP BY : Table-er same value-gulo (e.g. same customer, category, city) 
                   ekta bucket/group-e ene segulor upor SUM(), COUNT(), AVG() chalay.
      - HAVING   : GROUP BY diye group bananor POR, sei group-er total/hisab-er 
                   upor condition (filter) bosate HAVING use hoy.

   2. WHERE vs HAVING (Most Important Interview & Project Concept):
      - WHERE  -> Group korar AGE individual row filter kore (e.g. WHERE city = 'Dhaka').
      - HAVING -> Group korar PORE Aggregate result filter kore (e.g. HAVING SUM(amount) > 60000).
      - Rule   -> WHERE diye kokhono SUM(), COUNT(), AVG() check kora jay na; tar jonno 
                  HAVING use kora mandatory.

   3. SQL Query Execution Order (Database kon serial-e query run kore):
      FROM  -->  WHERE  -->  GROUP BY  -->  HAVING  -->  SELECT  -->  ORDER BY
*/


-- ============================================================================
-- *** Step 1: Create Practice Table (sales) ***
-- ============================================================================

/*
   1. Table Structure:
      - id            : SERIAL PRIMARY KEY (Auto-increment unique ID: 1, 2, 3...)
      - customer_name : Kretar nam (Rahim, Karim, Tanvir)
      - category      : Product category (Electronics, Furniture, Clothing, Groceries)
      - amount        : NUMERIC(10,2) neya hoyeche jate text casting (::NUMERIC) 
                        charai sorasori SUM() ba math kora jay.
      - city          : Je city theke order hoyeche.
*/

CREATE TABLE sales (
    id SERIAL PRIMARY KEY,
    customer_name VARCHAR(50),
    category VARCHAR(50),
    amount NUMERIC(10,2),
    city VARCHAR(50)
);


-- ============================================================================
-- *** Step 2: Insert Dummy Data (Total 10 Sales Records) ***
-- ============================================================================

/*
   1. Data Summary (10 rows):
      - Customers (3)  : Rahim (4 orders), Karim (3 orders), Tanvir (3 orders)
      - Categories (4) : Electronics (3), Furniture (3), Clothing (2), Groceries (2)
      - Cities (7)     : Dhaka (3), Chattogram (2), Khulna (1), Rajshahi (1), 
                         Sylhet (1), Barishal (1), Rangpur (1)
*/

INSERT INTO sales (customer_name, category, amount, city) VALUES
('Rahim', 'Electronics', 25000.00, 'Dhaka'),
('Karim', 'Furniture', 18000.00, 'Chattogram'),
('Rahim', 'Clothing', 4500.00, 'Dhaka'),
('Tanvir', 'Electronics', 32000.00, 'Khulna'),
('Karim', 'Groceries', 2200.00, 'Rajshahi'),
('Rahim', 'Furniture', 27000.00, 'Sylhet'),
('Tanvir', 'Clothing', 6800.00, 'Dhaka'),
('Rahim', 'Groceries', 1500.00, 'Barishal'),
('Karim', 'Electronics', 41000.00, 'Chattogram'),
('Tanvir', 'Furniture', 12500.00, 'Rangpur');


-- ============================================================================
-- *** Step 3: Uses of GROUP BY (Data Group Kore Hisab Ber Kora) ***
-- ============================================================================

/*
   Query 3(a): Unique Customer List Ber Kora
   - Kaj     : 10 ta row-er moddhe duplicate nam-gulo merge kore unique group banabe.
   - Logic   : Rahim (4 bar), Karim (3 bar), Tanvir (3 bar) -> Merge hoye 3 ta row hobe.
   - Note    : Kono Aggregate function (SUM/COUNT) na thakle eta DISTINCT-er moto kaj kore.
*/

SELECT customer_name 
FROM sales 
GROUP BY customer_name;


/*
   Query 3(b): Customer-wise Total Shopping (customer --> Group)
   - Kaj     : Prottek customer mot koto takar shopping koreche ta jog korbe.
   - Hisab   : 
       * Tanvir = 32000 + 6800 + 12500         = 51300.00
       * Rahim  = 25000 + 4500 + 27000 + 1500  = 58000.00
       * Karim  = 18000 + 2200 + 41000         = 61200.00
   - Rule    : SELECT-e 'customer_name' likhle GROUP BY-teo 'customer_name' thaktei hobe.
*/
SELECT customer_name, SUM(amount) AS total 
FROM sales 
GROUP BY customer_name;


/*
   Query 3(c): Category-wise Total Sales (category --> Group)
   - Kaj     : Kon category-te mot koto takar product bikri hoyeche ta ber korbe.
   - Hisab   :
       * Electronics = 25000 + 32000 + 41000 = 98000.00
       * Furniture   = 18000 + 27000 + 12500 = 57500.00
       * Clothing    = 4500 + 6800           = 11300.00
       * Groceries   = 2200 + 1500           =  3700.00
*/
SELECT category, SUM(amount) AS total 
FROM sales 
GROUP BY category;


/*
   Query 3(d): City-wise Total Sales (city --> Group)
   - Kaj     : Prottek shohor (city) theke mot koto takar order esheche ta ber korbe.
   - Hisab   :
       * Chattogram = 18000 + 41000        = 59000.00
       * Dhaka      = 25000 + 4500 + 6800  = 36300.00
       * Khulna     = 32000.00 | Sylhet = 27000.00 | Rangpur = 12500.00
       * Rajshahi   =  2200.00 | Barishal = 1500.00 (Total 7 rows)
*/
SELECT city, SUM(amount) AS total 
FROM sales 
GROUP BY city;


-- ============================================================================
-- *** Step 4: Uses of HAVING (Group-er Jogfol Filter Kora) ***
-- ============================================================================

/*
   Query 4(a): Customer --> Group --> Having (Total Shopping > 60,000)
   - Step 1 (GROUP BY) : 3 jon customer-er total ber korbe (Tanvir: 51300, Rahim: 58000, Karim: 61200).
   - Step 2 (HAVING)   : Condition check korbe kar total > 60000.
   - Output            : Tanvir ar Rahim bad pore sudhu Karim (61200.00) ashbe (1 row).
*/
SELECT customer_name, SUM(amount) AS total 
FROM sales 
GROUP BY customer_name 
HAVING SUM(amount) > 60000;


/*
   Query 4(b): Category --> Group --> Having (Total Sales > 20,000)
   - Step 1 (GROUP BY) : 4 ta category-r total ber korbe (98000, 57500, 11300, 3700).
   - Step 2 (HAVING)   : Condition check korbe kon category-r total > 20000.
   - Output            : Clothing (11300) ar Groceries (3700) bad pore sudhu 
                         Electronics (98000.00) ar Furniture (57500.00) ashbe (2 rows).
*/
SELECT category, SUM(amount) AS total 
FROM sales 
GROUP BY category 
HAVING SUM(amount) > 20000;


/*
   Query 4(c): City --> Group --> Having (Total Sales > 40,000)
   - Step 1 (GROUP BY) : 7 ta city-r total ber korbe (Chattogram: 59000, Dhaka: 36300, etc.).
   - Step 2 (HAVING)   : Condition check korbe kon city-r total > 40000.
   - Output            : Dhaka (36300) shoho baki 6 ta city bad pore sudhu 
                         Chattogram (59000.00) ashbe (1 row).
*/

SELECT city, SUM(amount) AS total 
FROM sales 
GROUP BY city 
HAVING SUM(amount) > 40000;



-- ============================================================================
-- *** Topic: Removing Duplicate Data Using DISTINCT ***
-- ============================================================================

/*
   1. Basic Concept (DISTINCT kivabe kaj kore?):
      - DISTINCT : Table-er duplicate value-gulo bad diye sudhu UNIQUE (non-duplicate) 
                   value-gulo return kore.
      - Syntax   : SELECT DISTINCT column_name FROM table_name;

   2. DISTINCT vs GROUP BY (Kothay konta use korbe?):
      - DISTINCT -> Sudhu unique list dorkar hole (kono SUM, COUNT hisab chara) 
                    DISTINCT use kora sobcheye সহজ o fast.
      - GROUP BY -> Unique group bananor pasapasi SUM(), COUNT(), AVG() hisab 
                    lagle GROUP BY use korte hoy.

   3. Multiple Column-e DISTINCT-er Rule (Very Important):
      - SELECT DISTINCT col1, col2 likhle SQL alada-alada column unique kore na; 
        borong (col1 + col2)-er ENTIRE COMBINATION unique kina ta check kore!
*/


-- ============================================================================
-- *** Step 1: Without DISTINCT (Sob 10 ta row-i duplicate soho ashbe) ***
-- ============================================================================

/*
   Query 1: Duplicate Data Check
   - Kaj    : sales table-e mot 10 ta row ache, tai ekhane sob 10 ta row-i dekhabe 
              (e.g. Rahim 4 bar, Dhaka 3 bar repeat hobe).
*/
SELECT customer_name FROM sales;

SELECT category FROM sales;

SELECT city FROM sales;


-- ============================================================================
-- *** Step 2: With DISTINCT on Single Column (Duplicate Remove Kora) ***
-- ============================================================================

/*
   Query 2(a): Unique Customer List
   - Kaj    : 10 ta row theke duplicate nam bad diye sudhu 3 jon unique customer dekhabe.
   - Output : Rahim, Karim, Tanvir (Total 3 rows)
*/
SELECT DISTINCT customer_name FROM sales;


/*
   Query 2(b): Unique Category List
   - Kaj    : 10 ta row theke duplicate category bad diye sudhu 4 ta unique category dekhabe.
   - Output : Electronics, Furniture, Clothing, Groceries (Total 4 rows)
*/
SELECT DISTINCT category FROM sales;


/*
   Query 2(c): Unique City List
   - Kaj    : 10 ta row theke duplicate city bad diye sudhu 7 ta unique city dekhabe.
   - Output : Dhaka, Chattogram, Khulna, Rajshahi, Sylhet, Barishal, Rangpur (Total 7 rows)
*/
SELECT DISTINCT city FROM sales;


-- ============================================================================
-- *** Step 3: Multiple Columns (Without vs With DISTINCT) ***
-- ============================================================================

/*
   Query 3: Combination Uniqueness Check
   - Kaj    : Ekhane 3 ta column (customer_name + category + city) eksathe check hobe.
   - Logic  : Jodi kono customer ek-i city theke ek-i category 2 bar kinto, tobe 1-ta 
              bad jeto. Kintu amader sales table-e 10 ta combination-i alada 
              (e.g. 'Rahim-Electronics-Dhaka' ar 'Rahim-Clothing-Dhaka' alada pair), 
              tai DISTINCT deyar poreo 10 ta row-i ashbe!
*/

-- Without DISTINCT (10 rows):

SELECT customer_name, category, city FROM sales;

-- With DISTINCT (Check unique combination of all 3 columns -> 10 rows):

SELECT DISTINCT customer_name, category, city FROM sales;