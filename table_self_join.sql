-- ============================================================================
-- *** Topic: Table Self Join Query (Hierarchical / Tree Data Handling) ***
-- ============================================================================

/*
   1. Self Join Ki ebong Kokhon Dorkar Hoy?
      - Self Join : Jokhon ekti table-ke tar NIGER SATHEI (same table) JOIN kora hoy, 
                    tokhon take Self Join bole.
      - Kokhon Dorkar Hoy? : Jokhon ek-i table-er vitore Hierarchical ba Tree-structured 
                             data thake. Jemon:
                             * E-commerce Category -> Sub-Category -> Child Category
                             * Office Employee -> Team Lead -> Manager (same users table)
                             * Comment -> Reply -> Nested Reply

   2. Mental Model (Kivabe Chinta Korbe?):
      - SQL-e "SELF JOIN" name kono alada keyword nei; sadharon JOIN (ba LEFT JOIN) 
        use korei eta kora hoy.
      - Trick holo: Table Alias (e.g., R, S, C) bebohar kore ekta table-kei 2 ba 3 ta 
        alada virtual table hisebe kolpona kora:
        [categories R]  +  [categories S]  +  [categories C]

   3. Database Note:
      - Ei query-gulo tomar 'dql_sql_practice' database-e run korte parbe. (Jehetu 
        ekhane notun 'categories' table banano hocche, tai kono conflict hobe na).
*/


-- ============================================================================
-- *** Step 1: Create Practice Table (categories) ***
-- ============================================================================

/*
   Table Design Logic:
   - id        : Prottek category-r nijossho unique ID (Primary Key).
   - name      : Category-r nam (e.g., Electronics, Mobile, iPhone).
   - parent_id : Ei category-ti kar under-e ache tar 'id' ekhane thakbe.
                 * parent_id = NULL mane eta ekdom top-level Root Category (karo child na).
*/
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    parent_id INT
);


-- ============================================================================
-- *** Step 2: Insert Tree Data (13 Rows Matching Exact Hierarchy) ***
-- ============================================================================

/*
   Tree Structure Visualization:
   1. Electronics (id: 1, parent: NULL)
      |-- Mobile (id: 2, parent: 1)
      |    |-- Android Phone (id: 3, parent: 2)
      |    |-- iPhone (id: 4, parent: 2)
      |-- Laptop (id: 5, parent: 1)
           |-- Gaming Laptop (id: 6, parent: 5)

   2. Fashion (id: 7, parent: NULL)
      |-- Men (id: 8, parent: 7)
      |    |-- Shirt (id: 9, parent: 8)
      |    |-- Pant (id: 10, parent: 8)
      |-- Women (id: 11, parent: 7)
           |-- Saree (id: 12, parent: 11)
           |-- Salwar Kameez (id: 13, parent: 11)
*/

INSERT INTO categories (name, parent_id) VALUES
-- Root Category 1 & its branches (id 1 to 6)
('Electronics', NULL),      -- id = 1 (Root)
('Mobile', 1),              -- id = 2 (Sub-category of Electronics)
('Android Phone', 2),       -- id = 3 (Child of Mobile)
('iPhone', 2),              -- id = 4 (Child of Mobile)
('Laptop', 1),              -- id = 5 (Sub-category of Electronics)
('Gaming Laptop', 5),       -- id = 6 (Child of Laptop)

-- Root Category 2 & its branches (id 7 to 13)
('Fashion', NULL),          -- id = 7 (Root)
('Men', 7),                 -- id = 8 (Sub-category of Fashion)
('Shirt', 8),               -- id = 9 (Child of Men)
('Pant', 8),                -- id = 10 (Child of Men)
('Women', 7),               -- id = 11 (Sub-category of Fashion)
('Saree', 11),              -- id = 12 (Child of Women)
('Salwar Kameez', 11);      -- id = 13 (Child of Women)

-- Verify inserted 13 rows:
SELECT * FROM categories;


-- ============================================================================
-- *** Step 3: Self Join with 2 Steps (Parent + Sub-Category) ***
-- ============================================================================

/*
   Query 3: 2-Level Hierarchy (categories R + categories S)
   - Table Alias :
       * R = Root / Parent table hisebe dhora hoyeche
       * S = Sub / Child table hisebe dhora hoyeche
   - Join Logic  : ON R.id = S.parent_id
       * Mane: S table-er kono row-er 'parent_id' jodi R table-er kono row-er 'id'-er 
         sathe mile jay, tobe tara Parent-Child pair hisebe jora lagbe!
       * Example: R-e 'Electronics' (id = 1) ar S-e 'Mobile' (parent_id = 1) mile jabe.
   - Output Note : Total 13 ta row-er moddhe 2 ta row-er parent_id NULL (Electronics, Fashion), 
                   tai tara S table-e match korbe na. Baki 11 ta row match kore 'Total 11' 
                   parent-sub pair dekhabe!
*/
SELECT
    R.name AS root_category,
    S.name AS sub_category
FROM categories R
JOIN categories S
    ON R.id = S.parent_id;


-- ============================================================================
-- *** Step 4: Self Join with 3 Steps (Root -> Sub -> Child Category) ***
-- ============================================================================

/*
   Query 4: 3-Level Full Tree Path (categories R + categories S + categories C)
   - Table Alias :
       * R = Root Category (Level 1 - e.g., Electronics)
       * S = Sub Category  (Level 2 - e.g., Mobile)
       * C = Child Category (Level 3 - e.g., iPhone)
   - Join Chain Logic :
       1st Join (R -> S) : ON R.id = S.parent_id  (Root-er sathe Sub-category-r link)
       2nd Join (S -> C) : ON S.id = C.parent_id  (Sub-category-r sathe Child-er link)
   - Output Note : Jehetu sadharon JOIN (INNER JOIN) use kora hoyeche, tai sudhu sei 
                   7-ti complete path ashbe jader Root, Sub ebong Child 3-ta level-i 
                   ache (e.g., Electronics -> Mobile -> iPhone). Total 7 rows ashbe.
   - Pro Tip     : Jodi emon kono Sub-category-o dekhte chao jar niche kono Child nei, 
                   tobe 2nd JOIN-er jaygay 'LEFT JOIN categories C' use korlei hobe!
*/
SELECT
    R.name AS root_category,
    S.name AS sub_category,
    C.name AS child_category
FROM categories R
JOIN categories S
    ON R.id = S.parent_id
JOIN categories C
    ON S.id = C.parent_id;