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