-- ============================================================================
-- *** Topic: Retrieving Rows (টেবিল থেকে নির্দিষ্ট রো বা ডেটা খুঁজে বের করা) ***
-- ============================================================================

-- ১. নির্দিষ্ট রো-এর সব কলাম দেখা (SELECT *):
-- এখানে (*) মানে সব কলাম আনবে, আর (WHERE id = 30) শর্ত দেওয়ায় শুধু ৩০ নম্বর আইডির ডেটাই দেখাবে।

SELECT * FROM products WHERE id = 30;


-- ২. নির্দিষ্ট রো-এর বাছাইকৃত কলাম দেখা (Specific Columns):
-- সব কলাম (*) না এনে শুধু দরকারি কলামগুলো (name, price, unit) দেখাবে।
-- [টিপস]: রিয়েল প্রজেক্টে (*) না দিয়ে এভাবে নির্দিষ্ট কলাম লিখলে কুয়েরি অনেক ফাস্ট কাজ করে।

SELECT name, price, unit FROM products WHERE id = 30;






-- ============================================================================
-- *** Topic: Understanding Query Alias (কলাম ও টেবিলের সাময়িক ডাকনাম দেওয়া) ***
-- ============================================================================
-- Alias মানে হলো আউটপুট সুন্দর দেখানো বা বড় নাম ছোট করার জন্য সাময়িক নাম দেওয়া।
-- এটি মূল টেবিলের আসল কলাম বা টেবিলের নাম পরিবর্তন করে না।


-- ১. Column Alias (AS ব্যবহার করে কলামের ডাকনাম দেওয়া):
-- আউটপুটে name, price, unit-এর বদলে কলামের হেডার দেখাবে n, p, u
SELECT name AS n, price AS p, unit AS u FROM products;


-- ২. Column Alias Without AS (AS না লিখেও স্পেস দিয়ে ডাকনাম দেওয়া যায়):
-- উপরের কুয়েরি আর এটি হুবহু একই কাজ করবে
SELECT name n, price p, unit u FROM products;


-- ৩. Aggregate Function-এ Alias ছাড়া আউটপুট:
-- এখানে price কলামটি varchar (text) টাইপের, তাই MAX() বের করতে (::NUMERIC) দিয়ে সংখ্যায় কনভার্ট করা হয়েছে।
-- Alias না দেওয়ায় আউটপুটে কলামের নাম ডিফল্টভাবে শুধু 'max' দেখাবে।
SELECT MAX(price::NUMERIC) FROM products;


-- ৪. Aggregate Function-এর সাথে Alias (AS highest_price):
-- 'max'-এর বদলে আউটপুট কলামের নাম অর্থবহ করে 'highest_price' দেখাবে
SELECT MAX(price::NUMERIC) AS highest_price FROM products;


-- ৫. Table Alias (পুরো টেবিলের শর্ট নাম দেওয়া):
-- এখানে products টেবিলের ডাকনাম 'p' দেওয়া হয়েছে, তাই p.name, p.price লেখা যাচ্ছে।
-- [কাজে লাগে]: একাধিক টেবিল JOIN করার সময় কোন কলাম কোন টেবিলের তা সহজে বোঝাতে এটি ব্যবহার হয়।
SELECT p.name, p.price, p.unit FROM products AS p;




-- ============================================================================
-- *** Topic: SQL Aggregate Functions (MAX, MIN, AVG, SUM) ***
-- ============================================================================
-- [গুরুত্বপূর্ণ নোট]: 'products' টেবিলে price কলামটি varchar (text) টাইপের।
-- টেক্সট হিসেবে রাখলে ভুল রেজাল্ট আসে বা যোগ-গড় কাজ করে না, তাই (price::NUMERIC) 
-- দিয়ে কলামটিকে সংখ্যায় (Number) কনভার্ট করে হিসাব করা হয়েছে।


-- ১. MAX() - সবচেয়ে বেশি দাম (Highest Price) বের করা:
-- Alias ছাড়া চালালে কলামের নাম ডিফল্টভাবে শুধু 'max' দেখাবে (রেজাল্ট: 900)
SELECT MAX(price::NUMERIC) FROM products;

-- Alias (AS max_price) দিলে কলামের নাম সুন্দরভাবে 'max_price' দেখাবে
SELECT MAX(price::NUMERIC) AS max_price FROM products;


-- ২. MIN() - সবচেয়ে কম দাম (Lowest Price) বের করা (রেজাল্ট: 2):
SELECT MIN(price::NUMERIC) AS min_price FROM products;


-- ৩. AVG() - সব প্রোডাক্টের গড় দাম (Average Price) বের করা (রেজাল্ট: 108.63...):
SELECT AVG(price::NUMERIC) AS avg_price FROM products;


-- ৪. SUM() - সব প্রোডাক্টের মোট দাম (Total Price) যোগ করা (রেজাল্ট: 3259):
SELECT SUM(price::NUMERIC) AS sum_price FROM products;


-- ৫. Combined Example - চারটি Aggregate Function একসাথে চালানো:
SELECT
    MAX(price::NUMERIC) AS max_price,
    MIN(price::NUMERIC) AS min_price,
    AVG(price::NUMERIC) AS avg_price,
    SUM(price::NUMERIC) AS sum_price 
FROM products;




-- ============================================================================
-- *** Topic: Type Casting / Data Type Conversion (ডেটা টাইপ পরিবর্তন করা) ***
-- ============================================================================
-- [কেন লাগে?]: 'products' টেবিলে price কলামটি varchar (text) হিসেবে সেভ আছে।
-- টেক্সট কলামের ওপর SUM(), AVG() বা গাণিতিক হিসাব কাজ করে না, তাই সাময়িকভাবে 
-- কলামটির ডেটা টাইপ বদলে সংখ্যা (NUMERIC/DECIMAL) বা অন্য টাইপে নিতে হয়।


-- ০. মূল ডেটা দেখা (এখানে price কলামটি এখনো varchar/text টাইপে আছে):
SELECT name, price FROM products;


-- ১. Type Casting Method 1 — Using (::) [PostgreSQL-এর শর্টকাট নিয়ম]:
-- price কলামের নামের সাথে (::NUMERIC) জুড়ে দিলেই তা সংখ্যায় কনভার্ট হয়ে যাবে।
SELECT name, price::NUMERIC FROM products;


-- ২. Type Casting Method 2 — Using CAST() [Standard SQL — সব ডাটাবেসে কাজ করে]:
-- ফর্মুলা: CAST(column_name AS target_data_type) -> উপরের কুয়েরি আর এটি হুবহু একই কাজ করে।
SELECT name, CAST(price AS NUMERIC) FROM products;


-- ৩. Type Casting With Aggregate Functions (হিসাব-নিকাশের ভেতরে টাইপ কাস্টিং):
-- টেক্সট কলামের সরাসরি গড় (AVG) বের করা যায় না, তাই আগে ::NUMERIC দিয়ে সংখ্যা বানিয়ে গড় বের করা হয়েছে।
SELECT AVG(price::NUMERIC) AS avg_price FROM products;


-- ৪. Number Type Conversions (ছোট পূর্ণসংখ্যা ও দশমিক সংখ্যায় রূপান্তর):
-- SMALLINT: ছোট পূর্ণসংখ্যায় (Integer) কনভার্ট করবে (যেমন: 500)
SELECT name, price::SMALLINT FROM products;

-- DECIMAL(10,2): মোট ১০ ঘর এবং দশমিকের পর ২ ঘর দেখাবে (যেমন: 500 -> 500.00)
SELECT name, price::DECIMAL(10,2) FROM products;


-- ৫. Convert to Text (সংখ্যা বা অন্য টাইপকে আবার লেখায়/টেক্সটে রূপান্তর):
-- TEXT বা VARCHAR দিলে কলামটি স্ট্রিং হিসেবে আউটপুট দেবে (CONCAT বা টেক্সট ফাংশন চালানোর জন্য কাজে লাগে)
SELECT name, price::TEXT FROM products;

SELECT name, price::VARCHAR FROM products;


-- ============================================================================
-- [যেসব ডেটা টাইপে কাস্ট করা যায়]:
-- SMALLINT, INTEGER, BIGINT, DECIMAL, NUMERIC, TEXT, VARCHAR, DATE, TIME, TIMESTAMP, BOOLEAN, JSON
-- ============================================================================







-- ============================================================================
-- *** Topic: Applying Business Logic inside Query ***
-- ============================================================================

/*
   কেন SQL কুয়েরির ভেতরে Business Logic লেখা ভালো? (TODO.txt নোট):
   1. Reduce application-side calculations -> ব্যাকএন্ড কোডে আলাদা হিসাব করার চাপ কমে
   2. Faster reporting queries -> রিপোর্ট অনেক দ্রুত জেনারেট হয়
   3. Useful for analytics dashboards -> ড্যাশবোর্ডে সরাসরি ডেটা দেখাতে সুবিধা হয়
   4. Simplifies backend APIs -> ব্যাকএন্ড API কোড অনেক ছোট ও ক্লিন থাকে
*/


-- ১. Business Logic with Calculations (১৫% ভ্যাট হিসাব করা):
-- base_price: price কলামটি varchar (text), তাই ::NUMERIC দিয়ে সংখ্যায় কনভার্ট করা হয়েছে
-- vat_price: মূল দামের ১৫% ভ্যাট কত টাকা তা বের করবে (price * 0.15)
-- final_price: মূল দাম + ১৫% ভ্যাট সহ সর্বমোট দাম (100% + 15% = 115% বা 1.15 দিয়ে গুণ)

SELECT 
    name,
    price::NUMERIC AS base_price,
    price::NUMERIC * 0.15 AS vat_price,
    price::NUMERIC * 1.15 AS final_price
FROM products;


-- ২. Boolean Business Logic (কোন প্রোডাক্ট দামি তা true/false দিয়ে চেক করা):
-- শর্ত (price::NUMERIC > 200): দাম ২০০-এর বেশি হলে 'true' দেখাবে, আর ২০০ বা কম হলে 'false' দেখাবে।
-- আলাদা CASE না লিখেও সরাসরি শর্ত বসিয়ে এভাবে Boolean (true/false) কলাম বানানো যায়।

SELECT 
    name,
    price::NUMERIC AS base_price,
    price::NUMERIC * 0.15 AS vat_price,
    price::NUMERIC * 1.15 AS final_price,
    price::NUMERIC > 200 AS is_expensive
FROM products;


-- ============================================================================
-- [স্লাইডের বাকি ২টি টপিকের প্র্যাকটিস উদাহরণ — CASE ও Discount Logic]
-- ============================================================================

-- ৩. Business Logic Using CASE (দাম অনুযায়ী প্রোডাক্টের ক্যাটাগরি ভাগ করা):
-- ৫০০ বা বেশি হলে 'Premium', ১০০ বা বেশি হলে 'Standard', বাকিগুলো 'Budget' দেখাবে।

SELECT 
    name,
    price::NUMERIC AS base_price,
    CASE 
        WHEN price::NUMERIC >= 500 THEN 'Premium'
        WHEN price::NUMERIC >= 100 THEN 'Standard'
        ELSE 'Budget'
    END AS price_category
FROM products;


-- ৪. Conditional Discount Logic (শর্ত সাপেক্ষে ডিসকাউন্ট দেওয়া):
-- নিয়ম: প্রোডাক্টের দাম ৫০০ বা তার বেশি হলে ১০% ডিসকাউন্ট (price * 0.90), নাহলে কোনো ডিসকাউন্ট নেই।

SELECT 
    name,
    price::NUMERIC AS base_price,
    CASE 
        WHEN price::NUMERIC >= 500 THEN price::NUMERIC * 0.90
        ELSE price::NUMERIC
    END AS discounted_price
FROM products;







-- ============================================================================
-- *** Topic: CASE Statement with BETWEEN & AND (রেঞ্জ দিয়ে ক্যাটাগরি ভাগ করা) ***
-- ============================================================================

/*
   ১. মূল ধারণা (Concept):
      - প্রোগ্রামিংয়ের (if ... else if ... else)-এর মতোই SQL-এ শর্ত বসাতে CASE ব্যবহার হয়।
      - এটি মূল টেবিলের কোনো ডেটা পরিবর্তন করে না, বরং আউটপুটে নতুন একটি কলাম বানিয়ে রেজাল্ট দেখায়।

   ২. কেন এখানে (price::NUMERIC) লিখতেই হবে? [সবচেয়ে জরুরি পয়েন্ট]:
      - 'products' টেবিলে price কলামটি টেক্সট (VARCHAR) হিসেবে সেভ করা আছে।
      - টেক্সট হিসেবে তুলনা করলে কম্পিউটার অক্ষরের সিরিয়াল ধরে হিসাব করে (যেমন: টেক্সট হিসেবে '90'-কে 
        '200'-এর চেয়ে বড় মনে করবে, কারণ প্রথম অক্ষর 9 > 2!)।
      - তাই সঠিক গাণিতিক হিসাবের জন্য (::NUMERIC) দিয়ে টেক্সটকে আগে আসল সংখ্যায় কনভার্ট করা হয়েছে।

   ৩. প্রতিটি কীওয়ার্ডের কাজ (Keyword Breakdown):
      - CASE                    -> এখান থেকে শর্ত চেক করা শুরু।
      - WHEN ... THEN ...       -> যদি (WHEN) শর্ত মেলে, তবে (THEN) পরের ভ্যালুটা দেখাবে।
      - BETWEEN 50 AND 200      -> ৫০ থেকে ২০০ পর্যন্ত (শুরুর ৫০ এবং শেষের ২০০—দুটো সংখ্যাই ধরবে)।
      - ELSE                    -> উপরের কোনো শর্তই না মিললে ডিফল্ট হিসেবে এটি বসবে।
      - END AS price_category   -> শর্ত শেষ (END) এবং আউটপুট কলামের নাম হবে 'price_category'।

   ৪. আউটপুটে কী রেজাল্ট আসবে তার নমুনা (Output Preview):
      +------------------+-------+----------------+-----------------------+
      | name             | price | price_category | যে কারণে মিলল          |
      +------------------+-------+----------------+-----------------------+
      | Electric Kettle  | 40    | Cheap          | (< 50)                |
      | Blender          | 65    | Moderate       | (50 - 200 এর মধ্যে)     |
      | Microwave        | 220   | Near Expensive | (201 - 300 এর মধ্যে)    |
      | Laptop           | 900   | Expensive      | (ELSE: ৩০০-এর বেশি)    |
      +------------------+-------+----------------+-----------------------+
*/

SELECT
    name,
    price::NUMERIC,
    CASE
        WHEN price::NUMERIC < 50 THEN 'Cheap'
        WHEN price::NUMERIC BETWEEN 50 AND 200 THEN 'Moderate'
        WHEN price::NUMERIC BETWEEN 201 AND 300 THEN 'Near Expensive'
        ELSE 'Expensive'
    END AS price_category
FROM
    products;



    






    -- ============================================================================
-- *** Part 1: Conditional Discount Logic (CASE দিয়ে ডিসকাউন্ট বের করা) ***
-- ============================================================================

/*
   [ডিসকাউন্টের নিয়ম (Business Rules)]:
   - দাম ২০০-এর বেশি হলে (price > 200) -> ১০% ডিসকাউন্ট (price * 0.1)
   - দাম ১০০-এর বেশি হলে (price > 100) -> ৫% ডিসকাউন্ট (price * 0.05)
   - অন্যথায় (ELSE)                   -> কোনো ডিসকাউন্ট নেই (0)

   [মনে রাখার জরুরি লজিক]:
   1. বড় শর্ত (200) আগে দিতে হবে: CASE উপর থেকে নিচে চেক করে। আগে (> 100) দিলে 
      ৫০০ টাকার প্রোডাক্টও প্রথম শর্তে মিলে গিয়ে ১০%-এর বদলে ভুল করে ৫% ডিসকাউন্ট পেত!
   2. price::NUMERIC: কলামটি text টাইপের হওয়ায় গুণ/তুলনা করার জন্য সংখ্যায় নেওয়া হয়েছে।
*/

SELECT
    name,
    price::NUMERIC AS base_price,
    CASE
        WHEN price::NUMERIC > 200 THEN price::NUMERIC * 0.1
        WHEN price::NUMERIC > 100 THEN price::NUMERIC * 0.05
        ELSE 0
    END AS discount_price
FROM products;


-- ============================================================================
-- *** Part 2: Subquery (কুয়েরির ভেতরে কুয়েরি লিখে Final Price বের করা) ***
-- ============================================================================

/*
   [Subquery কী এবং এখানে কেন লাগল?]:
   - SQL-এর নিয়ম হলো: একই SELECT ব্লকের ভেতর নতুন বানানো কলামের নাম (যেমন: base_price 
     বা discount_price) ব্যবহার করে সরাসরি নতুন হিসাব (base_price - discount_price) করা যায় না।
   - সমাধান: আগের পুরো কুয়েরিটিকে ব্র্যাকেট (...) দিয়ে FROM-এর ভেতরে ঢুকিয়ে দেওয়া হয়েছে। 
     এতে ভেতরের কুয়েরিটি একটি ভার্চুয়াল টেবিলের মতো কাজ করে, আর বাইরের SELECT সহজেই 
     (base_price - discount_price) বিয়োগ করে final_price বের করতে পারে।

   [PostgreSQL-এর বাধ্যতামূলক নিয়ম]:
   - Syntax: SELECT ... FROM ( ...Sub Query... ) AS table_alias
   - FROM-এর ভেতর Subquery লিখলে ব্র্যাকেট শেষে অবশ্যই একটি নাম (AS products_table) 
     দিতে হবে, নাহলে PostgreSQL এরর দেবে।
   - ভেতরে price::NUMERIC না দিলে text থেকে numeric বিয়োগ করতে গিয়ে এরর আসবে।
*/

SELECT 
    product_name,
    base_price,
    discount_price,
    base_price - discount_price AS final_price
FROM (
    SELECT
        name AS product_name,
        price::NUMERIC AS base_price,
        CASE
            WHEN price::NUMERIC > 200 THEN price::NUMERIC * 0.1
            WHEN price::NUMERIC > 100 THEN price::NUMERIC * 0.05
            ELSE 0
        END AS discount_price
    FROM products
) AS products_table;










-- ============================================================================
-- *** Topic: Details on INNER JOIN (দুই বা ততোধিক টেবিল জোড়া লাগানো) ***
-- ============================================================================

/*
   ১. DB Diagram অনুযায়ী টেবিলগুলোর সম্পর্ক (Primary Key ও Foreign Key ব্রিজ):
      - categories.id (Primary Key)  <---> products.category_id (Foreign Key)
      - customers.id  (Primary Key)  <---> invoices.customer_id (Foreign Key)
      - invoices.id   (Primary Key)  <---> invoice_products.invoice_id (Foreign Key)
      - products.id   (Primary Key)  <---> invoice_products.product_id (Foreign Key)

   ২. INNER JOIN কীভাবে কাজ করে? (Food & Electronics উদাহরণ সহ):
      - INNER JOIN মানে হলো দুই টেবিলের মধ্যে শুধুমাত্র **Common / Matching** ডেটাগুলো আনা।
      - ধরি, 'categories' টেবিলে ২টি ক্যাটাগরি আছে: (id=1: Food, id=2: Electronics)
      - আর 'products' টেবিলে শুধু ১টি প্রোডাক্ট আছে: ('Apple', যার category_id = 1)
      - Electronics (id=2)-এর আন্ডারে কোনো প্রোডাক্ট নেই!

      [টেবিল ২টির অবস্থা]:
      categories টেবিল:                products টেবিল:
      +----+-------------+            +-----+-------+-------------+
      | id | name        |            | id  | name  | category_id |
      +----+-------------+            +-----+-------+-------------+
      | 1  | Food        | <---মিল---> | 101 | Apple | 1          |
      | 2  | Electronics | (মিল নেই!) |     |       |              |
      +----+-------------+            +-----+-------+-------------+

      [INNER JOIN করার পর ফলাফল]:
      +--------------+---------------+
      | product_name | category_name |
      +--------------+---------------+
      | Apple        | Food          |  <-- শুধু কমন ম্যাচিং রো-টাই আসবে!
      +--------------+---------------+
      * কেন Electronics আসলো না? কারণ INNER JOIN দুই পাশেই মিল খুঁজবে। 
        Electronics-এর কোনো প্রোডাক্ট না থাকায় সেটিকে বাদ (Drop) দিয়ে দেবে।
*/


-- ============================================================================
-- *** ১. Basic INNER JOIN (সব কলাম একসাথে দেখা) ***
-- ============================================================================
-- ON products.category_id = categories.id -> এটিই হলো দুই টেবিল জোড়া লাগানোর শর্ত/ব্রিজ।
-- [সমস্যা]: SELECT * দিলে দুই টেবিলের 'id' এবং 'name' কলাম ডুপ্লিকেট হয়ে পাশাপাশি চলে আসে।

SELECT * FROM 
products INNER JOIN categories
ON products.category_id = categories.id;


-- ============================================================================
-- *** ২. Specific Columns & Column Alias (ডুপ্লিকেট কলাম নাম ঠিক করা) ***
-- ============================================================================
-- দুই টেবিলেই 'name' কলাম থাকায় (table_name.column_name) দিয়ে আলাদা করে চিনিয়ে দেওয়া হয়েছে 
-- এবং AS দিয়ে সুন্দর নাম (product_name, category_name) দেওয়া হয়েছে।

SELECT 
    products.name AS product_name,
    categories.name AS category_name
FROM 
products INNER JOIN categories
ON products.category_id = categories.id;


-- ============================================================================
-- *** ৩. INNER JOIN With Table Alias (কোড ছোট ও ক্লিন করার প্রফেশনাল নিয়ম) ***
-- ============================================================================
-- বারবার বড় করে 'products' ও 'categories' না লিখে সংক্ষেপে (AS p) এবং (AS c) ধরা হয়েছে।
-- এখন p.name, p.price, c.name লিখলেই ডাটাবেস বুঝে নেবে কোন টেবিলের কলাম।

SELECT 
    p.name AS product_name,
    p.price AS product_price,
    p.unit AS product_unit,
    c.name AS category_name
FROM 
products AS p INNER JOIN categories AS c
ON p.category_id = c.id;


-- ============================================================================
-- *** ৪. Example Using Customers with Invoices (কে কত টাকার বিল করেছে) ***
-- ============================================================================
-- invoices (i) টেবিলের customer_id-এর সাথে customers (c) টেবিলের id মিলিয়ে ডেটা আনা।
-- [নোট]: তোর লাস্ট স্ক্রিনশটে আউটপুট 'Total 0' এসেছিল, কারণ invoices টেবিলে এখনো কোনো ডেটা 
-- ইনসার্ট করা হয়নি (অর্থাৎ কোনো কমন ম্যাচিং রো পাওয়া যায়নি—এটিই INNER JOIN-এর প্রমাণ!)।

-- ৪(ক). সব কলাম দেখা:
SELECT * FROM 
invoices AS i INNER JOIN customers AS c
ON i.customer_id = c.id;

-- ৪(খ). নির্দিষ্ট দরকারি কলাম দেখা:
SELECT 
    i.id AS invoice_id,
    i.payable AS invoice_payment,
    c.name AS customer_name
FROM 
invoices AS i INNER JOIN customers AS c
ON i.customer_id = c.id;


-- ============================================================================
-- *** ৫. Bonus (স্লাইডের শেষ পয়েন্ট): Multi-Table INNER JOIN ***
-- ============================================================================
-- DB Diagram অনুযায়ী ৩টি টেবিল একসাথে জোড়া লাগানো (কোন কাস্টমার কোন প্রোডাক্ট কিনেছে):
-- invoice_products (ip) -> যুক্ত হবে invoices (i) এবং products (p)-এর সাথে।

SELECT 
    i.id AS invoice_id,
    c.name AS customer_name,
    p.name AS product_name,
    ip.qty AS quantity,
    ip.sale_price
FROM invoice_products AS ip
INNER JOIN invoices AS i ON ip.invoice_id = i.id
INNER JOIN products AS p ON ip.product_id = p.id
INNER JOIN customers AS c ON i.customer_id = c.id;








-- ============================================================================
-- *** Topic: Multi-Table INNER JOIN (৩টি টেবিল একসাথে জোড়া লাগানো) ***
-- ============================================================================

/*
   ১. DB Diagram অনুযায়ী ৩ টেবিলের সম্পর্ক (Chain / Bridge):
      - এখানে 'products' (p) হলো মাঝখানের মূল টেবিল, যার ভেতর বাকি ২টি টেবিলের Foreign Key আছে।
      - ব্রিজ ১: products.category_id  =  categories.id  (প্রোডাক্টটি কোন ক্যাটাগরির?)
      - ব্রিজ ২: products.user_id      =  users.id       (প্রোডাক্টটি কোন ইউজার অ্যাড করেছে?)

   ২. কীভাবে কাজ করে? (Step-by-Step):
      - প্রথমে products (p)-এর সাথে categories (c) জোড়া লাগবে।
      - এরপর ওই রেজাল্টের সাথে users (u) যুক্ত হয়ে ৩ টেবিলের কমন ম্যাচিং রো একসাথে দেখাবে।
*/


-- ১. ৩ টেবিলের সব কলাম একসাথে দেখা (SELECT *):
-- [সমস্যা]: ৩টি টেবিলের সব কলাম পাশাপাশি চলে আসে এবং 'id', 'name' কলামগুলো ডুপ্লিকেট দেখায়।

SELECT *
FROM
    products AS p
INNER JOIN
    categories AS c
    ON p.category_id = c.id
INNER JOIN
    users AS u
    ON p.user_id = u.id;


-- ২. নির্দিষ্ট দরকারি কলাম ও Alias দিয়ে ক্লিন আউটপুট দেখা (Best Practice):
-- ৩ টেবিল থেকে শুধু দরকারি কলামগুলো বেছে নিয়ে আলাদা Alias দেওয়া হয়েছে।
-- [আউটপুট প্রিভিউ]: Headphones (p.name) | Electronics (c.name) | Rabbil (u.firstname)
-- [প্রো-টিপস]: PostgreSQL-এ ডাবল কোট ("") না দিলে Alias অটোমেটিক ছোট হাতের (user_firstname) হয়ে যায়।

SELECT 
    p.name AS product_name,
    c.name AS category_name,
    u.firstname AS user_firstName
FROM
    products AS p
INNER JOIN
    categories AS c
    ON p.category_id = c.id
INNER JOIN
    users AS u
    ON p.user_id = u.id;






    -- ============================================================================
-- *** Topic: LEFT JOIN & Multi-Table LEFT JOIN ***
-- ============================================================================

/*
   ১. LEFT JOIN কী এবং কীভাবে কাজ করে? (Venn Diagram লজিক):
      - এখানে FROM-এর পরের টেবিলটি হলো Left Table (Table 1 -> categories), 
        আর LEFT JOIN-এর পরের টেবিলটি হলো Right Table (Table 2 -> products)।
      - নিয়ম: Left Table (categories)-এর **সব ডেটাই** আউটপুটে আসবে—সেগুলোর কোনো 
        ম্যাচিং প্রোডাক্ট থাকুক বা না থাকুক!
      - যদি Right Table (products)-এ কোনো ম্যাচিং ডেটা না পাওয়া যায়, তবে সেই ঘরগুলোতে 
        এরর না দিয়ে **(NULL)** বসিয়ে দেবে।

   ২. বাস্তব পার্থক্য (INNER JOIN বনাম LEFT JOIN):
      - আগের INNER JOIN-এ মোট রো এসেছিল **30টি** (কারণ 'Food' ক্যাটাগরিতে কোনো প্রোডাক্ট ছিল না, 
        তাই 'Food' বাদ পড়ে গিয়েছিল)।
      - কিন্তু LEFT JOIN-এ মোট রো এসেছে **31টি**! কারণ Left Table হিসেবে 'categories'-এর সব 
        ক্যাটাগরিই এসেছে, আর 'Food'-এর পাশে product_name হিসেবে **(NULL)** বসেছে।

      [আউটপুট প্রিভিউ]:
      +-----------------+-----------------+
      | category_name   | product_name    |
      +-----------------+-----------------+
      | Home Appliances | Microwave       |  <-- মিল পাওয়া গেছে
      | Home Appliances | Electric Kettle |  <-- মিল পাওয়া গেছে
      | Food            | (NULL)          |  <-- মিল নেই, তবুও Left Table বলে এসেছে!
      +-----------------+-----------------+
*/


-- ============================================================================
-- *** ১. Basic LEFT JOIN (সব কলাম একসাথে দেখা) ***
-- ============================================================================
-- Table 1 (Left): categories | Table 2 (Right): products
-- [সমস্যা]: SELECT * দিলে দুই টেবিলের সব কলাম চলে আসে এবং 'Food'-এর ডানপাশের সব কলাম (NULL) দেখায়।

SELECT *
FROM categories
LEFT JOIN products
ON categories.id = products.category_id;


-- ============================================================================
-- *** ২. Specific Columns & Alias দিয়ে ক্লিন আউটপুট দেখা ***
-- ============================================================================
-- শুধু দরকারি কলাম (category_name এবং product_name) বেছে নেওয়া হয়েছে।

SELECT
    categories.name AS category_name,
    products.name AS product_name
FROM categories
LEFT JOIN products
ON categories.id = products.category_id;


-- ============================================================================
-- *** ৩. LEFT JOIN With Table Alias (কোড ছোট ও প্রফেশনাল করা) ***
-- ============================================================================
-- categories-কে 'C' এবং products-কে 'P' ডাকনাম দিয়ে কুয়েরি ছোট করা হয়েছে।

SELECT
    C.name AS category_name,
    P.name AS product_name
FROM categories AS C
LEFT JOIN products AS P
ON C.id = P.category_id;


-- ============================================================================
-- *** ৪. Multi-Table LEFT JOIN (৩টি টেবিল একসাথে জোড়া লাগানো) ***
-- ============================================================================
-- এখানে মূল Left Table (Table 1) হলো categories (C), যার সাথে ২টি Right Table যুক্ত হয়েছে:
--   ১) products (P) -> ব্রিজ: C.id = P.category_id (ক্যাটাগরির প্রোডাক্ট কী কী?)
--   ২) users (U)    -> ব্রিজ: C.user_id = U.id    (ক্যাটাগরিটি কোন ইউজার তৈরি করেছে?)
--
-- [গুরুত্বপূর্ণ লজিক]: এখানে users টেবিলকে P.user_id দিয়ে না জুড়ে C.user_id দিয়ে জোড়া হয়েছে।
-- তাই 'Food' ক্যাটাগরিতে কোনো প্রোডাক্ট না থাকলেও (product_name = NULL), ক্যাটাগরিটি যে 
-- তৈরি করেছে তার নাম (user_firstname = Rabbil) ঠিকই দেখাবে!

-- ৪(ক). ৩ টেবিলের সব কলাম দেখা:
SELECT *
FROM categories AS C
LEFT JOIN products AS P
    ON C.id = P.category_id
LEFT JOIN users AS U
    ON C.user_id = U.id;

-- ৪(খ). নির্দিষ্ট দরকারি কলাম দেখা (Best Practice):
SELECT
    C.name AS category_name,
    P.name AS product_name,
    U.firstname AS user_firstname
FROM categories AS C
LEFT JOIN products AS P
    ON C.id = P.category_id
LEFT JOIN users AS U
    ON C.user_id = U.id;


    -- ============================================================================
-- *** Topic: LEFT JOIN — Table Swap (Table 1: users, Table 2: categories) ***
-- ============================================================================

/*
   ১. আগের কুয়েরির সাথে এটির মূল পার্থক্য কী?
      - আগের বার 'categories' ছিল Table 1 (Left Table), তাই সব ক্যাটাগরি এসেছিল।
      - এবার 'users' (U) হলো Table 1 (Left Table) এবং 'categories' (C) হলো Table 2 (Right Table)।
      - নিয়ম অনুযায়ী, ডাটাবেসে থাকা **সব ইউজারই** (মোট ২০ জন) আউটপুটে আসবে—তারা কোনো 
        ক্যাটাগরি তৈরি করুক বা না করুক!

   ২. কেন Rahim, Sadia, Farhan-দের পাশে (NULL) আসলো?
      - প্রজেক্টের ডেটা অনুযায়ী শুধু 'Rabbil' সব ক্যাটাগরি তৈরি করেছে, বাকি ইউজাররা (Rahim, Sadia, 
        Farhan, Nusrat) কোনো ক্যাটাগরি তৈরি করেনি।
      - তাই তাদের আইডির বিপরীতে 'categories' টেবিলে কোনো ম্যাচিং ডেটা না পাওয়ায় SQL সেখানে 
        (NULL) বসিয়ে দিয়েছে।

      [আউটপুট প্রিভিউ — Total 20 Rows]:
      +----------------+---------------+------------------------------------------+
      | user_firstname | category_name | কারণ                                     |
      +----------------+---------------+------------------------------------------+
      | Rahim          | (NULL)        | কোনো ক্যাটাগরি তৈরি করেনি               |
      | Sadia          | (NULL)        | কোনো ক্যাটাগরি তৈরি করেনি               |
      | Farhan         | (NULL)        | কোনো ক্যাটাগরি তৈরি করেনি               |
      | Rabbil         | Electronics   | এই ইউজার ক্যাটাগরি তৈরি করেছে (ম্যাচিং) |
      +----------------+---------------+------------------------------------------+
*/


-- ============================================================================
-- *** ১. সব কলামসহ LEFT JOIN (SELECT *) ***
-- ============================================================================
-- বাম পাশে users টেবিলের সব তথ্য দেখাবে, আর ডান পাশে categories টেবিলের কলামগুলো 
-- ম্যাচ না করলে (NULL) দেখাবে।

SELECT *
FROM users AS U
LEFT JOIN categories AS C
    ON U.id = C.user_id;


-- ============================================================================
-- *** ২. নির্দিষ্ট কলাম ও Alias দিয়ে ক্লিন আউটপুট (Best Practice) ***
-- ============================================================================
-- কোন ইউজার কোন ক্যাটাগরি তৈরি করেছে তা এক নজরে দেখার জন্য শুধু দরকারি ২টি কলাম নেওয়া হয়েছে।

SELECT
    U.firstname AS user_firstname,
    C.name AS category_name
FROM users AS U
LEFT JOIN categories AS C
    ON U.id = C.user_id;


-- ============================================================================
-- *** ৩. প্রো-টিপস (Real-Life Use Case): যারা এখনো কোনো ক্যাটাগরিই বানায়নি ***
-- ============================================================================
-- রিয়েল প্রজেক্টে এভাবে LEFT JOIN-এর সাথে (WHERE C.id IS NULL) বসিয়ে সহজেই 
-- ইন-অ্যাক্টিভ ইউজার (যারা কোনো ডেটা এন্ট্রি দেয়নি) খুঁজে বের করা হয়।

SELECT
    U.firstname AS inactive_user
FROM users AS U
LEFT JOIN categories AS C
    ON U.id = C.user_id
WHERE C.id IS NULL;





-- ============================================================================
-- *** Topic: RIGHT JOIN (LEFT JOIN-এর সাথে সম্পূর্ণ তুলনাসহ বিস্তারিত নোট) ***
-- ============================================================================

/*
   ১. মূল ধারণা ও Venn Diagram লজিক:
      - যেকোনো JOIN-এ FROM-এর পরের টেবিলটি হলো Left Table (table1), 
        আর JOIN-এর পরের টেবিলটি হলো Right Table (table2)।
      - RIGHT JOIN হলো LEFT JOIN-এর ঠিক উল্টো (Mirror Image)!
      - LEFT JOIN-এ বাম পাশের টেবিলের (table1) সব ডেটা আসে, আর RIGHT JOIN-এ 
        ডান পাশের টেবিলের (table2) **সব ডেটাই** আউটপুটে আসবে—ম্যাচ থাকুক বা না থাকুক!
      - ডান পাশের টেবিলের কোনো রো-এর সাথে বাম পাশের টেবিলে মিল না পেলে, বাম পাশের 
        কলামগুলোতে (NULL) বসিয়ে দেবে।

   ২. এক নজরে LEFT JOIN বনাম RIGHT JOIN (Side-by-Side Comparison):
      +-----------------------+-----------------------------+-----------------------------+
      | তুলনার বিষয়            | LEFT JOIN                   | RIGHT JOIN                   |
      +-----------------------+-----------------------------+-----------------------------+
      | কোন টেবিল প্রাধান্য পায়?  | বাম পাশের টেবিল (table1)       | ডান পাশের টেবিল (table2)       |
      | কার সব রো আসবেই?    | table1-এর সব রো              | table2-এর সব রো              |
      | মিল না থাকলে কী হয়?   | table2-এর ঘরে (NULL) বসে      | table1-এর ঘরে (NULL) বসে      |
      | গোল্ডেন ফর্মুলা (ট্রিক)  | A LEFT JOIN B  ===  B RIGHT JOIN A (টেবিল অদলবদল করলে একই রেজাল্ট!) |
      +-----------------------+-----------------------------+-----------------------------+
*/


-- ============================================================================
-- *** ১. categories (Table 1) RIGHT JOIN products (Table 2) ***
-- ============================================================================
-- [LEFT JOIN-এর সাথে পার্থক্য দেখ]:
-- - আগের লেসনে (categories LEFT JOIN products) করার সময় Left Table ছিল 'categories'। 
--   তাই প্রোডাক্ট না থাকা সত্ত্বেও 'Food' ক্যাটাগরি এসেছিল (মোট রো হয়েছিল ৩১টি)।
-- - কিন্তু এখানে RIGHT JOIN দেওয়ায় Right Table হলো 'products'! তাই 'products' টেবিলের 
--   সব প্রোডাক্ট (৩০টি) আসবে, কিন্তু 'Food' ক্যাটাগরির কোনো প্রোডাক্ট না থাকায় 'Food' বাদ পড়ে যাবে!
--   (মোট রো আসবে ৩০টি)।

SELECT
    categories.name AS category_name,
    products.name AS product_name
FROM categories
RIGHT JOIN products
    ON categories.id = products.category_id;


-- ============================================================================
-- *** ২. Table Alias ব্যবহার করে RIGHT JOIN (কোড ছোট ও ক্লিন রাখা) ***
-- ============================================================================
-- উপরের কুয়েরিটাই সংক্ষেপে (categories AS C) এবং (products AS P) দিয়ে লেখা হয়েছে।

SELECT
    C.name AS category_name,
    P.name AS product_name
FROM categories AS C
RIGHT JOIN products AS P
    ON C.id = P.category_id;


-- ============================================================================
-- *** ৩. Multi-Table RIGHT JOIN (৩টি টেবিল একসাথে জোড়া লাগানো) ***
-- ============================================================================
-- ধাপ ১: categories (C) RIGHT JOIN products (P) -> এখানে ৩০টি প্রোডাক্ট ও তাদের ক্যাটাগরি যুক্ত হলো।
-- ধাপ ২: RIGHT JOIN users (U) ON C.user_id = U.id -> একদম শেষে ডান পাশে 'users' (U) থাকায় 
--        ডাটাবেসের **সব ২০ জন ইউজারই** আউটপুটে চলে আসবে!
-- [ফলাফল]: 'Rabbil' ছাড়া বাকি ১৯ জন ইউজার কোনো ক্যাটাগরি/প্রোডাক্ট বানায়নি, তাই তাদের নামের পাশে 
--          category_name এবং product_name দুটোই (NULL) দেখাবে।

SELECT
    C.name AS category_name,
    P.name AS product_name,
    U.firstname AS user_firstname
FROM categories AS C
RIGHT JOIN products AS P
    ON C.id = P.category_id
RIGHT JOIN users AS U
    ON C.user_id = U.id;


-- ============================================================================
-- *** ৪. Table Swap ট্রিক (users ও categories-এর পজিশন বদলে পার্থক্য দেখা) ***
-- ============================================================================

-- ৪(ক). users (Left) RIGHT JOIN categories (Right):
-- এখানে ডান পাশে 'categories' থাকায় শুধু ক্যাটাগরিগুলোর ডেটাই আসবে। যেহেতু সব ক্যাটাগরি 
-- 'Rabbil' তৈরি করেছে, তাই আউটপুটে শুধু Rabbil-কেই দেখাবে (বাকি ১৯ ইউজার বাদ পড়বে)।
SELECT
    U.firstname AS user_firstname,
    C.name AS category_name
FROM users AS U
RIGHT JOIN categories AS C
    ON U.id = C.user_id;


-- ৪(খ). categories (Left) RIGHT JOIN users (Right):
-- এবার টেবিল দুটির জায়গা বদলে 'users'-কে ডান পাশে রাখা হলো।
-- ফলে সব ২০ জন ইউজারই আসবে, আর যারা ক্যাটাগরি বানায়নি (Rahim, Sadia, Farhan) তাদের 
-- category_name-এর ঘরে (NULL) দেখাবে।
-- [মজার বিষয়]: এই কুয়েরিটি আর আগের লেসনের (users LEFT JOIN categories) হুবহু একই রেজাল্ট দেয়!
SELECT
    U.firstname AS user_firstname,
    C.name AS category_name
FROM categories AS C
RIGHT JOIN users AS U
    ON C.user_id = U.id;







-- ============================================================================
-- *** Topic: FULL OUTER JOIN (দুই টেবিলের সব ডেটাই একসাথে আনা) ***
-- ============================================================================

/*
   ১. মূল ধারণা ও Venn Diagram লজিক:
      - Venn Diagram-এ যেমন table1 এবং table2 দুটোই পুরোপুরি সবুজ রঙ করা, ঠিক তেমনই 
        FULL OUTER JOIN-এ বাম এবং ডান—**উভয় টেবিলেরই সব রো (Rows)** আউটপুটে আসবে!
      - সহজ সূত্র:  FULL OUTER JOIN  =  LEFT JOIN  +  RIGHT JOIN
      - মিল না থাকলে কী হবে?
        * বাম টেবিলের ডেটার সাথে ডান টেবিলে মিল না পেলে -> ডান পাশের ঘরে (NULL) বসবে।
        * ডান টেবিলের ডেটার সাথে বাম টেবিলে মিল না পেলে -> বাম পাশের ঘরে (NULL) বসবে।

   ২. এক নজরে ৪টি JOIN-এর চূড়ান্ত তুলনা (Master Cheat Sheet):
      +-----------------+-----------------------------------------------------------+
      | JOIN-এর নাম     | আউটপুটে কোন ডেটাগুলো আসবে?                                |
      +-----------------+-----------------------------------------------------------+
      | INNER JOIN      | শুধু দুই টেবিলের কমন (Matching) ডেটাগুলো                  |
      | LEFT JOIN       | বাম টেবিলের সব + ডান টেবিলের শুধু ম্যাচিং (বাকি NULL)     |
      | RIGHT JOIN      | ডান টেবিলের সব + বাম টেবিলের শুধু ম্যাচিং (বাকি NULL)     |
      | FULL OUTER JOIN | বাম ও ডান—দুই টেবিলেরই সব ডেটা (ম্যাচ না থাকলে দুই পাশেই NULL) |
      +-----------------+-----------------------------------------------------------+
*/


-- ============================================================================
-- *** ১. Basic FULL OUTER JOIN (categories এবং products) ***
-- ============================================================================
-- এখানে যা ঘটবে:
--   ১) ম্যাচিং প্রোডাক্ট ও ক্যাটাগরিগুলো পাশাপাশি আসবে।
--   ২) যে ক্যাটাগরির কোনো প্রোডাক্ট নেই (যেমন: Food), তার পাশে product_name = (NULL) আসবে।
--   ৩) আবার এমন কোনো প্রোডাক্ট যদি থাকে যার category_id সেট করা নেই (NULL), সেটিও 
--      বাদ পড়বে না—তার পাশে category_name = (NULL) হয়ে চলে আসবে!

SELECT
    categories.name AS category_name,
    products.name AS product_name
FROM categories
FULL OUTER JOIN products
    ON categories.id = products.category_id;


-- ============================================================================
-- *** ২. FULL OUTER JOIN With Table Alias (কোড ছোট ও ক্লিন রাখা) ***
-- ============================================================================
-- categories-কে 'C' এবং products-কে 'P' ডাকনাম দিয়ে উপরের কুয়েরিটাই শর্ট করা হয়েছে।

SELECT
    C.name AS category_name,
    P.name AS product_name
FROM categories AS C
FULL OUTER JOIN products AS P
    ON C.id = P.category_id;


-- ============================================================================
-- *** ৩. Multi-Table FULL OUTER JOIN (৩টি টেবিল একসাথে জোড়া লাগানো) ***
-- ============================================================================
-- এখানে categories (C), products (P), এবং users (U)—৩টি টেবিলের সব ডেটাই চলে আসবে:
--   - প্রোডাক্টহীন ক্যাটাগরি ('Food') -> product_name হবে (NULL), কিন্তু ইউজার 'Rabbil' দেখাবে।
--   - ক্যাটাগরিহীন প্রোডাক্ট থাকলে   -> category_name হবে (NULL)।
--   - যে ১৯ জন ইউজার কোনো ক্যাটাগরি বানায়নি (Rahim, Sadia, Farhan) -> তাদের নামের পাশে 
--     category_name এবং product_name দুটোই (NULL) দেখাবে।

SELECT
    C.name AS category_name,
    P.name AS product_name,
    U.firstname AS user_firstname
FROM categories AS C
FULL OUTER JOIN products AS P
    ON C.id = P.category_id
FULL OUTER JOIN users AS U
    ON C.user_id = U.id;


-- ============================================================================
-- *** ৪. categories এবং users-এর মধ্যে FULL OUTER JOIN ***
-- ============================================================================
-- সব ক্যাটাগরি এবং ডাটাবেসের সব ২০ জন ইউজারই এক টেবিলে দেখাবে।
-- [মজার বৈশিষ্ট্য]: LEFT বা RIGHT JOIN-এ টেবিলের জায়গা বদলালে রেজাল্ট বদলে যায়, 
-- কিন্তু FULL OUTER JOIN-এ (categories FULL OUTER JOIN users) আর 
-- (users FULL OUTER JOIN categories) হুবহু একই রো রিটার্ন করে!

SELECT
    U.firstname AS user_firstname,
    C.name AS category_name
FROM categories AS C
FULL OUTER JOIN users AS U
    ON C.user_id = U.id;






    -- ============================================================================
-- *** Topic: CROSS JOIN (দুই বা ততোধিক টেবিলের সব সম্ভাব্য জোড়া তৈরি করা) ***
-- ============================================================================

/*
   ১. মূল ধারণা (Cartesian Product — গুণফল লজিক):
      - আগের সব JOIN-এ মিল খোঁজার জন্য (ON ... = ...) শর্ত লাগত, কিন্তু CROSS JOIN-এ 
        **কোনো ON কন্ডিশন থাকে না!**
      - এটি প্রথম টেবিলের প্রতিটি রো-এর সাথে দ্বিতীয় টেবিলের প্রতিটি রো-কে জোড়া লাগিয়ে 
        সম্ভাব্য সব কম্বিনেশন (All Possible Combinations) তৈরি করে।

   ২.   কেন 'Total 330' রো আসলো? (হিসাব দেখ):
      - 'products' টেবিলে প্রোডাক্ট আছে = ৩০টি
      - 'categories' টেবিলে ক্যাটাগরি আছে = ১১টি
      - তাই CROSS JOIN করার পর মোট রো এসেছে:  30 × 11 = 330টি!
      - অর্থাৎ প্রতিটি প্রোডাক্ট ১১টি ক্যাটাগরির সবার সাথেই ১ বার করে জোড়া বেঁধেছে।

   ৩. রিয়েল প্রজেক্টে কোথায় কাজে লাগে?
      -  একটি টি-শার্টের ৩টি সাইজ (S, M, L) আর ২টি কালার (Black, White) আছে। 
        CROSS JOIN চালালে অটোমেটিক ৬টি ভ্যারিয়েন্ট (S-Black, S-White, M-Black...) তৈরি হয়ে যাবে।
*/


-- ============================================================================
-- *** ১. Basic CROSS JOIN (সব কলাম একসাথে দেখা — Total 330 Rows) ***
-- ============================================================================
-- কোনো ON শর্ত ছাড়াই products-এর ৩০টি রো-এর সাথে categories-এর ১১টি রো গুণ হবে।

SELECT *
FROM products
CROSS JOIN categories;


-- ============================================================================
-- *** ২. Specific Columns & Column Alias (ক্লিন আউটপুট দেখা) ***
-- ============================================================================
-- সব কলাম (*) না এনে শুধু প্রোডাক্টের নাম ও ক্যাটাগরির নাম পাশাপাশি দেখানো হয়েছে।

SELECT
    products.name AS product_name,
    categories.name AS category_name
FROM products
CROSS JOIN categories;


-- ============================================================================
-- *** ৩. Table Alias Without 'AS' (শর্টকাট ডাকনাম ব্যবহার) ***
-- ============================================================================
-- 'products AS p' না লিখে সরাসরি স্পেস দিয়ে 'products p' এবং 'categories c' লেখা যায়।
-- দুটোই হুবহু একই কাজ করে।

SELECT
    p.name AS product_name,
    c.name AS category_name
FROM products p
CROSS JOIN categories c;


-- ============================================================================
-- *** ৪. Multi-Table CROSS JOIN (৩টি টেবিলের সব কম্বিনেশন) ***
-- ============================================================================
-- এখানে ৩টি টেবিল একসাথে গুণ হবে:
--   products (৩০টি) × categories (১১টি) × users (২০ জন) = মোট 6,600টি রো তৈরি হবে!
-- [সতর্কতা]: বড় ডাটাবেসে Multi-Table CROSS JOIN সাবধানে চালাতে হয়, নাহলে লাখ লাখ রো 
-- তৈরি হয়ে কুয়েরি স্লো হয়ে যেতে পারে।

SELECT
    p.name AS product_name,
    c.name AS category_name,
    u.firstname AS user_firstName
FROM
    products AS p
CROSS JOIN
    categories AS c
CROSS JOIN
    users AS u;

    