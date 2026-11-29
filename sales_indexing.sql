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



