-- ============================================================================
-- *** Topic: BETWEEN, IN, and EXISTS Operators (Full Detailed Notes) ***
-- ============================================================================

/*
   1. Basic Concept (3 Operators at a Glance):
      - BETWEEN : Specific range-er (shuru theke shesh porjonto) moddher data filter kore.
      - IN      : Ekadhik specific value-r list theke match kore (Multiple OR-er shortcut).
      - EXISTS  : Subquery-te kono data exist kore kina (TRUE / FALSE) ta check kore.

   2. Important Rules:
      - BETWEEN is Inclusive : (BETWEEN 100 AND 500) dile 100 ebong 500 duto value-i 
                               output-e count hobe (>= 100 AND <= 500).
      - Why SELECT 1         : EXISTS-er vitore SELECT 1 lekhar mane 1-ti row khoja noy, 
                               ba boolean TRUE-o noy. Eta sudhu ekta dummy constant. 
                               Subquery joto row-i return koruk na keno, ontoto 1-ti row 
                               (>= 1) paoa gele EXISTS = TRUE hoy; 0 row hole FALSE hoy.
      - Database Note        : Ei query-gulo tomar 'dql_sql_practice' database-er 
                               existing 'products' table-ei sorasori run hobe.
*/


-- ============================================================================
-- *** Step 1: Check All Data in Products Table ***
-- ============================================================================

/*
   Query 1: Table-er sob product dekha
   - Kaj : Filter korar age table-er sob row check kore neya.
*/

SELECT * FROM products;


-- ============================================================================
-- *** Step 2: BETWEEN and NOT BETWEEN (Range-Based Filtering) ***
-- ============================================================================

/*
   Query 2(a): BETWEEN (100 theke 500 takar moddher sob product)
   - Logic  : price >= 100 AND price <= 500 er poriborte clean shortcut.
   - Output : Jesob product-er dam 100 theke 500-er moddhe (100 o 500 shoho) segulo ashbe.
*/

SELECT * FROM products WHERE price BETWEEN 100 AND 500;


/*
   Query 2(b): NOT BETWEEN (100 theke 500 range-er BAIRE sob product)
   - Logic  : price < 100 OR price > 500.
   - Output : 100-er kom dami ebong 500-er beshi dami sob product dekhabe (100-500 bad jabe).
*/

SELECT * FROM products WHERE price NOT BETWEEN 100 AND 500;


-- ============================================================================
-- *** Step 3: IN and NOT IN (Multiple Specific Values Matching) ***
-- ============================================================================

/*
   Query 3(a): IN Operator (Numeric & Text List)
   - Logic  : WHERE price = 15 OR price = 45 OR price = 25 bar bar na likhe IN() 
              diye ek line-e list deya hoy.
   - Output : Sudhu 15, 45, 25 damer product ebong 'Electronics' ba 'Fashion' category-r 
              product-gulo filter hoye ashbe.
*/

SELECT * FROM products WHERE price IN (15, 45, 25);

SELECT * FROM products WHERE category IN ('Electronics', 'Fashion');


/*
   Query 3(b): NOT IN Operator (List-er Value-gulo Bad Diye Baki Sob)
   - Logic  : List-er moddhe thaka value-gulo chara table-er baki sob row dekhabe.
   - Output : 15, 45, 25 damer product bad diye baki sob; ebong 'Electronics' o 'Fashion' 
              category bad diye baki sob category-r product ashbe.
*/

SELECT * FROM products WHERE price NOT IN (15, 45, 25);

SELECT * FROM products WHERE category NOT IN ('Electronics', 'Fashion');


-- ============================================================================
-- *** Step 4: EXISTS and NOT EXISTS (Subquery Condition Check) ***
-- ============================================================================

/*
   Query 4(a): EXISTS when Subquery is FALSE (stock = 0)
   - Logic     : Inner subquery check korbe table-e 'stock = 0' emon ontoto 1-ti product-o 
                 ache kina.
   - Important : EXISTS-er vitore SELECT 1 lekhar mane 1-ti row khoja noy. Subquery joto 
                 row-i return koruk na keno, ontoto 1-ti row paoa gele EXISTS = TRUE hoye 
                 jay. Ar kono row na paoa gele EXISTS = FALSE hoy.
   - Result    : Jehetu stock = 0 kono product nei, tai subquery 0 row (FALSE) return korbe. 
                 Fole outer query-teo kono data ashbe na (Total 0 rows).
*/

SELECT * FROM products WHERE EXISTS (
    SELECT 1 FROM products WHERE stock = 0
);


/*
   Query 4(b): EXISTS when Subquery is TRUE (stock > 100)
   - Logic  : Inner subquery check korbe table-e 'stock > 100' emon ontoto 1-ti product 
              ache kina. Jehetu onek product-er stock > 100, tai EXISTS() TRUE hobe!
   - Note   : Ekhane inner o outer table-er moddhe kono WHERE link/join na thakay 
              (Non-correlated subquery), EXISTS TRUE hole outer query-r SOB row 
              return kore dey.
*/

SELECT * FROM products WHERE EXISTS (
    SELECT 1 FROM products WHERE stock > 100
);


/*
   Query 4(c): NOT EXISTS (Subquery-te Data NA Thakle TRUE Hobe)
   - Logic  : Subquery check korche 'stock = 0' ache kina -> Nai (FALSE). 
              Jehetu NOT EXISTS use kora hoyeche, tai (NOT FALSE = TRUE) hoye jabe!
   - Result : Condition TRUE howay products table-er sob row return korbe.
*/

SELECT * FROM products WHERE NOT EXISTS (
    SELECT 1 FROM products WHERE stock = 0
);
