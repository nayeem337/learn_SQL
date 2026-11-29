-- =========================================================
-- CREATE INDEX (INDEX তৈরি করার নিয়ম)
-- =========================================================


-- 01. SINGLE COLUMN INDEXING:
-- একটি Table-এর নির্দিষ্ট একটি Column-এর উপর Index তৈরি করাকে
-- Single Column Indexing বলা হয়।

-- SYNTAX:
-- CREATE INDEX index_name ON table_name (column);

-- EXAMPLE:
CREATE INDEX idnx_users_email ON users(email);


-- =========================================================


-- 02. MULTIPLE COLUMN INDEXING (COMPOSITE INDEXING):
-- একটি Table-এর একাধিক Column একসঙ্গে নিয়ে Index তৈরি করাকে
-- Multiple Column Indexing বা Composite Indexing বলা হয়।

-- SYNTAX:
-- CREATE INDEX index_name ON table_name (column1, column2);

-- EXAMPLE:
CREATE INDEX idnx_products_user_categories ON products(user_id, categories_id);


-- =========================================================