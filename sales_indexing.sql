/*
=========================================================
TABLE: users
INDEXING PURPOSE:
=========================================================

1. Login Optimization:
   - email দিয়ে User খোঁজার Query দ্রুত করার জন্য Index।

2. Profile Data Optimization:
   - id হলো PRIMARY KEY, তাই এটি Auto Index দ্বারা Indexed।
   - id ব্যবহার করে নির্দিষ্ট User-এর Profile Data খোঁজা যায়।
*/

CREATE INDEX indx_users_email ON users(email);


/*
=========================================================
TABLE: categories
INDEXING PURPOSE:
=========================================================

1. User-wise Categories Optimization:
   - user_id দিয়ে নির্দিষ্ট User-এর Categories খোঁজার Query
     দ্রুত করার জন্য Index।

   - WHERE user_id = ? Query-তে এই Index ব্যবহার হতে পারে।
*/

CREATE INDEX indx_categories_user_id ON categories(user_id);





/*
=========================================================
TABLE: customers
INDEXING PURPOSE:
=========================================================

1. User-wise Customers Optimization:
   - user_id দিয়ে নির্দিষ্ট User-এর Customers খুঁজতে Index।

2. Customer Lookup Optimization:
   - email দিয়ে নির্দিষ্ট Customer খুঁজতে Index।
   - mobile দিয়ে নির্দিষ্ট Customer খুঁজতে Index।
*/

CREATE INDEX indx_customers_user_id ON customers(user_id);

CREATE INDEX indx_customers_email ON customers(email);

CREATE INDEX indx_customers_mobile ON customers(mobile);





/*
=========================================================
TABLE: products
INDEXING PURPOSE:
=========================================================

1. User-wise Products Optimization:
   - user_id দিয়ে নির্দিষ্ট User-এর Products খুঁজতে Index।

2. Product Lookup Optimization:
   - name দিয়ে নির্দিষ্ট Product খুঁজতে Index।
   - category_id দিয়ে নির্দিষ্ট Category-এর Products খুঁজতে Index।
*/



CREATE INDEX indx_products_user_id ON products(user_id);


CREATE INDEX indx_products_name ON products(name);


CREATE INDEX indx_products_category_id ON products(category_id);




/*
=========================================================
TABLE: invoices
INDEXING PURPOSE:
=========================================================

1. User-wise Invoices Optimization:
   - user_id দিয়ে নির্দিষ্ট User-এর Invoices খুঁজতে Index।

2. Invoice Lookup Optimization:
   - created_at দিয়ে নির্দিষ্ট সময় বা তারিখ অনুযায়ী Invoices খুঁজতে Index।
   - customer_id দিয়ে নির্দিষ্ট Customer-এর Invoices খুঁজতে Index।
*/



CREATE INDEX indx_invoices_user_id ON invoices(user_id);

CREATE INDEX indx_invoices_created_at ON invoices(created_at);

CREATE INDEX indx_invoices_customer_id ON invoices(customer_id);




/*
=========================================================
TABLE: invoice_products
INDEXING PURPOSE:
=========================================================

1. User-wise Invoice Products Optimization:
   - user_id দিয়ে নির্দিষ্ট User-এর Invoice Products খুঁজতে Index।

2. Invoice Products Lookup Optimization:
   - invoice_id দিয়ে নির্দিষ্ট Invoice-এর Products খুঁজতে Index।
   - product_id দিয়ে নির্দিষ্ট Product কোন কোন Invoice-এ রয়েছে,
     তা খুঁজতে Index।
*/



CREATE INDEX indx_invoice_products_user_id ON invoice_products(user_id);

CREATE INDEX indx_invoice_products_invoice_id ON invoice_products(invoice_id);

CREATE INDEX indx_invoice_products_product_id ON invoice_products(product_id);







/*
=========================================================
WHEN NOT TO CREATE AN INDEX
(INDEXING PRECAUTIONS)
=========================================================

1. Small Tables:
   - ছোট Table-এ সাধারণত Index প্রয়োজন হয় না।
   - Sequential Scan অনেক সময় বেশি Efficient হতে পারে।

2. Frequently Updated Columns:
   - যেসব Column-এ বারবার INSERT, UPDATE, DELETE হয়,
     সেগুলোতে অপ্রয়োজনীয় Index তৈরি করা উচিত নয়।
   - কারণ Index Maintain করতে অতিরিক্ত কাজ করতে হয়।

3. Low Cardinality Columns:
   - যেসব Column-এ অল্প কিছু Unique Value থাকে,
     যেমন: gender, status, is_active।
   - এসব Column-এ Single Column Index সবসময় কার্যকর নয়।

4. Unused Columns:
   - যেসব Column সাধারণত WHERE, JOIN, ORDER BY
     বা প্রয়োজনীয় Query-তে ব্যবহার হয় না,
     সেগুলোতে Index তৈরি করা উচিত নয়।

5. Too Many Indexes:
   - একই Table-এ প্রয়োজনের অতিরিক্ত Index তৈরি করা উচিত নয়।
   - এতে Storage খরচ বাড়ে এবং Write Performance কমতে পারে।

6. Duplicate Indexes:
   - একই Column বা একই Purpose-এর জন্য
     অপ্রয়োজনীয় Duplicate Index তৈরি করা উচিত নয়।

7. Before Query Analysis:
   - শুধু অনুমানের ভিত্তিতে Index তৈরি করা উচিত নয়।
   - EXPLAIN ANALYZE দিয়ে Query Performance পরীক্ষা করে
     প্রয়োজন অনুযায়ী Index তৈরি করতে হবে।

=========================================================
IMPORTANT NOTE:
=========================================================

- Index মূলত SELECT Query দ্রুত করতে সাহায্য করে।
- অতিরিক্ত Index INSERT, UPDATE, DELETE ধীর করতে পারে।
- প্রতিটি Index-এর নির্দিষ্ট Query Optimization Purpose থাকা উচিত।
- Index তৈরি করার পর Query Performance যাচাই করতে হবে।

=========================================================
*/






/*
=========================================================
COMPOSITE INDEX (MULTICOLUMN INDEX)
=========================================================
*/


/*
=========================================================
COMPOSITE INDEX (MULTICOLUMN INDEX)
=========================================================

DEFINITION:
- যখন একটি Index-এর মধ্যে একাধিক Column একসঙ্গে রাখা হয়,
  তখন তাকে Composite Index বা Multicolumn Index বলে।

WHEN TO USE COMPOSITE INDEX:
---------------------------------------------------------

1. Multiple Column Filtering:
   - যখন Frequently একই Query-তে একাধিক Column দিয়ে
     Data Filter করা হয়।
   - যেমন: user_id এবং category_id একসঙ্গে ব্যবহার করা।

2. User-wise Category Filtering:
   - নির্দিষ্ট User-এর নির্দিষ্ট Category-এর Products
     দ্রুত খুঁজে বের করার জন্য।

3. Frequently Used Queries:
   - যখন Application-এ একই Multiple Column Filtering
     Query বারবার Execute হয়।

COLUMN ORDER IMPORTANCE:
---------------------------------------------------------

1. Leftmost Column:
   - Composite Index-এর প্রথম Column সবচেয়ে গুরুত্বপূর্ণ।
   - B-tree Index সাধারণত Leftmost Column দিয়ে
     Search করলে সবচেয়ে কার্যকরভাবে কাজ করে।

2. Column Sequence:
   - Query Pattern অনুযায়ী Column-এর Order নির্ধারণ
     করতে হবে।
   - প্রথমে কোন Column দিয়ে Filter বেশি হয়,
     সেটি বিবেচনা করতে হবে।

3. Index Usage:
   - (user_id, category_id) Index ব্যবহার করে
     user_id দিয়ে Search করা যায়।
   - user_id এবং category_id একসঙ্গে Search করাও যায়।
   - শুধু category_id দিয়ে Search করলে সাধারণত
     এই Index কম কার্যকর হয়।

WHEN NOT TO USE COMPOSITE INDEX:
---------------------------------------------------------

1. Rarely Used Combination:
   - একাধিক Column একসঙ্গে Filter করার প্রয়োজন
     খুব কম হলে অপ্রয়োজনীয় Composite Index এড়িয়ে চলবে।

2. Separate Column Searches:
   - প্রতিটি Column আলাদাভাবে Search করার প্রয়োজন
     বেশি হলে Index Strategy আলাদাভাবে বিবেচনা করবে।

3. Small Tables:
   - ছোট Table-এর ক্ষেত্রে Sequential Scan
     অনেক সময় বেশি Efficient হতে পারে।

4. Unnecessary Duplicate Indexes:
   - একই Query Purpose-এর জন্য অতিরিক্ত
     Single বা Composite Index তৈরি করবে না।

5. Write Performance:
   - অতিরিক্ত Index INSERT, UPDATE এবং DELETE
     Operations-এর Performance কমাতে পারে।

IMPORTANT NOTES:
---------------------------------------------------------

- Composite Index মানে একাধিক Column-এর জন্য একটি Index।
- Column Order খুব গুরুত্বপূর্ণ।
- Query Pattern অনুযায়ী Index তৈরি করতে হবে।
- সব Multiple Column Query-এর জন্য Composite Index
  প্রয়োজন হয় না।
- EXPLAIN ANALYZE দিয়ে Query Performance যাচাই করতে হবে।
- প্রয়োজনের অতিরিক্ত Composite Index তৈরি করা উচিত নয়।

=========================================================
EXAMPLE:
=========================================================

CREATE INDEX indx_products_user_id_category_id
ON products(user_id, category_id);

=========================================================
*/

CREATE INDEX indx_products_user_id_category_id ON products(user_id, category_id);




/*
=========================================================
DATABASE NORMALIZATION
=========================================================

DEFINITION:
- Database Normalization হলো Database Design Process,
  যেখানে Data-কে একাধিক Related Table-এ Logicalভাবে
  সাজানো হয়, যাতে Data Redundancy কমে এবং
  Data Consistency বজায় থাকে।

MAIN PURPOSES:
---------------------------------------------------------

1. Reduce Data Redundancy:
   - একই Data বারবার Store করা কমানো।

2. Maintain Data Consistency:
   - Data-এর মধ্যে Consistency বজায় রাখা।

3. Avoid Data Anomalies:
   - INSERT, UPDATE এবং DELETE Operations-এর সময়
     অনাকাঙ্ক্ষিত সমস্যা এড়ানো।

4. Establish Relationships:
   - Primary Key এবং Foreign Key ব্যবহার করে
     Table-এর মধ্যে Relationship তৈরি করা।

5. Improve Data Organization:
   - Data-কে Logical এবং Structuredভাবে Store করা।

=========================================================
DATA MODELING APPROACHES
=========================================================

1. NORMALIZED DATA MODEL (SQL):
---------------------------------------------------------

- Relational Database-এ সাধারণত Normalized Data Model
  ব্যবহার করা হয়।

- Data আলাদা Related Tables-এ Store করা হয়।

- Primary Key এবং Foreign Key দিয়ে Relationship
  Maintain করা হয়।

- JOIN ব্যবহার করে একাধিক Table-এর Data Retrieve করা যায়।

- Example: PostgreSQL, MySQL.


2. EMBEDDED DATA MODEL (NoSQL):
---------------------------------------------------------

- Document Database-এ Related Data একই Document-এর
  মধ্যে Nested বা Embedded আকারে Store করা যায়।

- Related Data একসঙ্গে Retrieve করা সহজ হয়।

- অনেক ক্ষেত্রে Multiple Query বা JOIN-এর প্রয়োজন
  কমানো যায়।

- Data Duplication হতে পারে, তাই Update-এর সময়
  Data Consistency বিবেচনা করতে হয়।

- Example: MongoDB.


=========================================================
IMPORTANT NOTES:
=========================================================

- Normalization Data Redundancy কমাতে সাহায্য করে।
- Data Consistency এবং Integrity বজায় রাখতে সাহায্য করে।
- Primary Key ও Foreign Key গুরুত্বপূর্ণ ভূমিকা রাখে।
- Normalized Model-এ JOIN-এর প্রয়োজন হতে পারে।
- Embedded Model Read Performance উন্নত করতে পারে।
- Embedded Data Model-এ Data Duplication হতে পারে।
- Database Design করার সময় Application-এর
  Data Access Pattern বিবেচনা করতে হবে।

=========================================================



=========================================================================================================


=========================================================================================================



/*
=========================================================
DATABASE NORMALIZATION LEVELS (NORMAL FORMS)
=========================================================

DEFINITION:
- Database Normalization হলো একটি Database Design Process,
  যেখানে Data-কে একাধিক Related Tables-এ Logicalভাবে
  সাজানো হয়, যাতে Data Redundancy কমে এবং
  Data Consistency ও Integrity বজায় থাকে।

MAIN OBJECTIVES:
---------------------------------------------------------

1. Reduce Data Redundancy:
   - একই Data বারবার Store করা কমানো।

2. Maintain Data Consistency:
   - Data-এর মধ্যে Consistency বজায় রাখা।

3. Prevent Data Anomalies:
   - INSERT, UPDATE এবং DELETE Operations-এর সময়
     অনাকাঙ্ক্ষিত সমস্যা প্রতিরোধ করা।

4. Improve Data Organization:
   - Data-কে Logical এবং Structuredভাবে সাজানো।

=========================================================
IMPORTANT NORMALIZATION CONCEPTS
=========================================================

1. FUNCTIONAL DEPENDENCY:
   - একটি Attribute অন্য Attribute-এর Value নির্ধারণ করলে
     তাকে Functional Dependency বলে।
   - Example: customer_id -> customer_name

2. COMPOSITE KEY:
   - একাধিক Column মিলে একটি Key তৈরি করলে
     তাকে Composite Key বলে।

3. PARTIAL DEPENDENCY:
   - Composite Key-এর সম্পূর্ণ অংশের পরিবর্তে
     শুধুমাত্র একটি অংশের ওপর Non-Key Attribute
     নির্ভরশীল হলে তাকে Partial Dependency বলে।

4. TRANSITIVE DEPENDENCY:
   - একটি Non-Key Attribute অন্য একটি Non-Key Attribute-এর
     ওপর নির্ভরশীল হলে তাকে Transitive Dependency বলে।

5. MULTIVALUED DEPENDENCY:
   - একটি Attribute-এর বিপরীতে একাধিক Independent Value
     থাকলে তাকে Multivalued Dependency বলে।

=========================================================
1. FIRST NORMAL FORM (1NF)
=========================================================

MAIN RULE: ATOMIC VALUES

REQUIREMENTS:
- প্রতিটি Column-এ Atomic (Single) Value থাকতে হবে।
- একটি Cell-এ Multiple Independent Values রাখা যাবে না।
- Repeating Groups বা Repeating Columns থাকা যাবে না।
- প্রতিটি Row-কে Identify করার জন্য উপযুক্ত Key থাকতে হবে।

PURPOSE:
- Repeating Groups দূর করা।
- Data-কে Structured Table Format-এ রাখা।

EXAMPLE:
- একটি Cell-এ একাধিক Phone Number না রেখে
  প্রতিটি Phone Number আলাদা Row-তে রাখা।

=========================================================
2. SECOND NORMAL FORM (2NF)
=========================================================

MAIN RULE: NO PARTIAL DEPENDENCY

REQUIREMENTS:
- Table অবশ্যই 1NF পূরণ করবে।
- প্রতিটি Non-Key Attribute সম্পূর্ণ Candidate Key-এর
  ওপর Functionally Dependent হতে হবে।
- Composite Key-এর শুধুমাত্র একটি অংশের ওপর
  Non-Key Attribute নির্ভরশীল হতে পারবে না।
- Partial Dependency দূর করতে হবে।

PURPOSE:
- Composite Key-এর ওপর সম্পূর্ণ Dependency নিশ্চিত করা।
- অপ্রয়োজনীয় Data Duplication কমানো।

EXAMPLE:
- order_id এবং product_id মিলে Composite Primary Key।
- কিন্তু product_name শুধুমাত্র product_id-এর ওপর
  নির্ভরশীল।
- তাই Product Information আলাদা products Table-এ রাখা।

IMPORTANT:
- Single-Column Candidate Key থাকলে Partial Dependency
  হওয়ার সুযোগ থাকে না।

=========================================================
3. THIRD NORMAL FORM (3NF)
=========================================================

MAIN RULE: NO TRANSITIVE DEPENDENCY

REQUIREMENTS:
- Table অবশ্যই 2NF পূরণ করবে।
- Non-Key Attribute-এর মধ্যে Transitive Dependency
  দূর করতে হবে।
- সাধারণভাবে Non-Key Attribute সরাসরি Key-এর ওপর
  নির্ভরশীল থাকবে।

PURPOSE:
- Non-Key Attribute-এর মধ্যে অপ্রয়োজনীয় Dependency
  এবং Data Redundancy কমানো।

EXAMPLE:
- customer_id -> city_id
- city_id -> city_name

- এখানে city_name, customer_id-এর মাধ্যমে
  city_id-এর ওপর নির্ভরশীল।
- তাই City Information আলাদা cities Table-এ রাখা।

=========================================================
ADVANCED NORMALIZATION LEVELS
=========================================================

4. BOYCE-CODD NORMAL FORM (BCNF)
---------------------------------------------------------

MAIN RULE: EVERY DETERMINANT MUST BE A SUPERKEY

REQUIREMENTS:
- Table অবশ্যই 3NF পূরণ করবে।
- প্রতিটি Non-Trivial Functional Dependency-এর
  Determinant অবশ্যই Superkey হতে হবে।

PURPOSE:
- 3NF-এর পরেও থেকে যাওয়া কিছু বিশেষ Functional
  Dependency-জনিত Redundancy দূর করা।

IMPORTANT:
- BCNF হলো 3NF-এর তুলনায় আরও Strict Normal Form।
- প্রতিটি BCNF Table অবশ্যই 3NF পূরণ করবে।
- কিন্তু প্রতিটি 3NF Table অবশ্যই BCNF পূরণ করবে না।

5. FOURTH NORMAL FORM (4NF)
---------------------------------------------------------

MAIN RULE: NO INDEPENDENT MULTIVALUED DEPENDENCY

REQUIREMENTS:
- Table অবশ্যই BCNF পূরণ করবে।
- Independent Multivalued Dependency দূর করতে হবে।
- একই Table-এ একাধিক Independent Multi-Valued
  Information অপ্রয়োজনীয়ভাবে রাখা যাবে না।

PURPOSE:
- Independent Multivalued Dependency-এর কারণে
  তৈরি হওয়া Data Redundancy দূর করা।

EXAMPLE:
- একজন Student-এর একাধিক Skills এবং Hobbies রয়েছে।
- Skills এবং Hobbies Independent হলে
  আলাদা Tables-এ Store করা।

=========================================================
PRACTICAL DATABASE DESIGN NOTES
=========================================================

1. 1NF, 2NF এবং 3NF হলো সাধারণ Relational Database
   Design-এর গুরুত্বপূর্ণ Normalization Levels।

2. Production Database Design-এ 3NF একটি প্রচলিত
   Practical Design Target হিসেবে ব্যবহৃত হয়।

3. BCNF প্রয়োজন অনুযায়ী আরও Strict Functional
   Dependency সমস্যা সমাধানে ব্যবহার করা হয়।

4. 4NF Independent Multivalued Dependency-এর
   সমস্যা সমাধানে ব্যবহার করা হয়।

5. Normalization করার সময় Lossless Decomposition
   এবং Dependency Preservation বিবেচনা করতে হবে।

6. অতিরিক্ত Normalization-এর কারণে JOIN-এর সংখ্যা
   এবং Query Complexity বাড়তে পারে।

7. Application Requirements এবং Query Performance
   বিবেচনা করে Database Design করতে হবে।

8. প্রয়োজন অনুযায়ী Performance Optimization-এর জন্য
   Controlled Denormalization করা যেতে পারে।

=========================================================
NORMALIZATION QUICK REVISION
=========================================================

1NF  -> Atomic Values
2NF  -> No Partial Dependency
3NF  -> No Transitive Dependency
BCNF -> Every Determinant Must Be a Superkey
4NF  -> No Independent Multivalued Dependency

=========================================================
IMPORTANT REMINDER
=========================================================

- Higher Normal Form মানেই সবসময় Better Performance নয়।
- প্রতিটি Table-এর Functional Dependency বুঝে
  Normalization করতে হবে।
- Data Integrity, Consistency এবং Query Performance-এর
  মধ্যে Balance বজায় রাখাই ভালো Database Design-এর লক্ষ্য।

=========================================================
*/




/*
+=========================================================+
|           DATABASE NORMALIZATION LEVELS                 |
+=========================================================+
|                                                         |
|  NORMAL FORM       MAIN RULE                            |
|  -----------------------------------------------------  |
|  1NF               Atomic (Single) Values               |
|  2NF               No Partial Dependency                |
|  3NF               No Transitive Dependency             |
|  BCNF              Every Determinant Must Be a Superkey |
|  4NF               No Independent Multivalued           |
|                    Dependency                           |
|                                                         |
+=========================================================+
|                   QUICK UNDERSTANDING                   |
+=========================================================+
|                                                         |
|  1NF  ->  One Value Per Cell                            |
|  2NF  ->  Depend on the Whole Key                       |
|  3NF  ->  Depend on the Key, Not Non-Key Columns        |
|  BCNF ->  Every Determinant Must Be a Superkey          |
|  4NF  ->  Separate Independent Multi-Valued Data        |
|                                                         |
+=========================================================+
|                    MAIN OBJECTIVE                       |
+=========================================================+
|                                                         |
|  - Reduce Data Redundancy                               |
|  - Maintain Data Consistency                            |
|  - Prevent Insert, Update & Delete Anomalies            |
|  - Improve Database Structure & Data Integrity          |
|                                                         |
+=========================================================+
*/

