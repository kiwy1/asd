# SQL Queries Reference - E-Commerce Catalog

This document showcases all the complex SQL queries implemented in this project.

## Table of Contents
1. [Schema Creation](#schema-creation)
2. [Complex WHERE Clauses](#complex-where-clauses)
3. [JOIN Operations](#join-operations)
4. [Aggregate Functions](#aggregate-functions)
5. [Hierarchical Queries](#hierarchical-queries)
6. [Statistics Queries](#statistics-queries)

---

## Schema Creation

### Categories Table (Self-Referencing)
```sql
CREATE TABLE categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  icon TEXT NOT NULL,
  parent_id INTEGER,
  FOREIGN KEY (parent_id) REFERENCES categories (id) ON DELETE CASCADE
)
```

**Key Features:**
- Self-referencing foreign key (`parent_id`)
- Enables hierarchical category structure
- CASCADE delete removes all subcategories

### Products Table
```sql
CREATE TABLE products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  price REAL NOT NULL,
  discount_price REAL,
  category_id INTEGER NOT NULL,
  image_url TEXT NOT NULL,
  stock_quantity INTEGER NOT NULL,
  rating REAL DEFAULT 0.0,
  review_count INTEGER DEFAULT 0,
  is_featured INTEGER DEFAULT 0,
  FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
)
```

### Reviews Table (with Constraints)
```sql
CREATE TABLE reviews (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  product_id INTEGER NOT NULL,
  user_name TEXT NOT NULL,
  rating INTEGER NOT NULL,
  comment TEXT NOT NULL,
  created_at TEXT NOT NULL,
  FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE,
  CHECK (rating >= 1 AND rating <= 5)
)
```

**Key Features:**
- `CHECK` constraint ensures rating is between 1-5
- Timestamp for sorting by date

### Performance Indexes
```sql
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_rating ON products(rating);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_reviews_product ON reviews(product_id);
```

---

## Complex WHERE Clauses

### Multi-Condition Product Search
```sql
SELECT * FROM products
WHERE (name LIKE '%laptop%' OR description LIKE '%laptop%')  -- Text search
  AND category_id = 1                                         -- Category filter
  AND COALESCE(discount_price, price) >= 100                 -- Min price
  AND COALESCE(discount_price, price) <= 1000                -- Max price
  AND rating >= 4.0                                           -- Min rating
  AND is_featured = 1                                         -- Featured only
ORDER BY price DESC
```

**Demonstrates:**
- `LIKE` for text search (case-insensitive)
- Multiple `AND` conditions
- `COALESCE()` to handle NULL discount prices
- `OR` for searching multiple fields
- Filtering with comparison operators
- Sorting results

### Price Range with Discount Handling
```sql
SELECT * FROM products
WHERE COALESCE(discount_price, price) BETWEEN 50 AND 500
ORDER BY COALESCE(discount_price, price) ASC
```

**Key Concept:**
`COALESCE(discount_price, price)` returns the first non-NULL value, so we always get the effective price.

---

## JOIN Operations

### Cart Items with Product Details (INNER JOIN)
```sql
SELECT 
  ci.id,
  ci.product_id,
  ci.quantity,
  ci.added_at,
  p.id as p_id,
  p.name as p_name,
  p.description as p_description,
  p.price as p_price,
  p.discount_price as p_discount_price,
  p.category_id as p_category_id,
  p.image_url as p_image_url,
  p.stock_quantity as p_stock_quantity,
  p.rating as p_rating,
  p.review_count as p_review_count,
  p.is_featured as p_is_featured
FROM cart_items ci
INNER JOIN products p ON ci.product_id = p.id
ORDER BY ci.added_at DESC
```

**Demonstrates:**
- `INNER JOIN` to combine cart items with product data
- Column aliasing to avoid naming conflicts
- Selecting specific columns from multiple tables
- Ordering by timestamp

### Favorites with Product Details
```sql
SELECT p.*
FROM favorites f
INNER JOIN products p ON f.product_id = p.id
ORDER BY f.added_at DESC
```

**Usage:**
Gets complete product information for all favorited items.

### Category with Product Count (LEFT JOIN)
```sql
SELECT c.*, COUNT(p.id) as product_count
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name
ORDER BY product_count DESC
```

**Demonstrates:**
- `LEFT JOIN` to include categories even without products
- `COUNT()` aggregate function
- `GROUP BY` for aggregation

---

## Aggregate Functions

### Calculate Product Rating (AVG)
```sql
SELECT 
  AVG(rating) as avg_rating, 
  COUNT(*) as review_count
FROM reviews
WHERE product_id = ?
```

**Demonstrates:**
- `AVG()` to calculate average rating
- `COUNT()` to count total reviews
- Result is used to update product table

### Cart Total Calculation (SUM)
```sql
SELECT SUM(ci.quantity * COALESCE(p.discount_price, p.price)) as total
FROM cart_items ci
INNER JOIN products p ON ci.product_id = p.id
```

**Demonstrates:**
- `SUM()` with calculation
- Multiplication in SELECT
- `COALESCE()` for NULL handling
- JOIN with aggregate

### Products per Category
```sql
SELECT c.name, COUNT(p.id) as count
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name
ORDER BY count DESC
```

### Average Price Calculation
```sql
SELECT AVG(COALESCE(discount_price, price)) as avg_price
FROM products
```

---

## Hierarchical Queries

### Recursive CTE for Category Tree
```sql
WITH RECURSIVE category_tree AS (
  -- Base case: root categories (no parent)
  SELECT 
    c.id, 
    c.name, 
    c.description, 
    c.icon, 
    c.parent_id, 
    0 as level,
    CAST(c.id AS TEXT) as path
  FROM categories c
  WHERE c.parent_id IS NULL
  
  UNION ALL
  
  -- Recursive case: child categories
  SELECT 
    c.id, 
    c.name, 
    c.description, 
    c.icon, 
    c.parent_id, 
    ct.level + 1,
    ct.path || '/' || CAST(c.id AS TEXT)
  FROM categories c
  INNER JOIN category_tree ct ON c.parent_id = ct.id
)
SELECT 
  ct.*, 
  COUNT(p.id) as product_count
FROM category_tree ct
LEFT JOIN products p ON ct.id = p.category_id
GROUP BY ct.id
ORDER BY ct.path
```

**Demonstrates:**
- `WITH RECURSIVE` Common Table Expression
- Base case and recursive case
- Path tracking for sorting
- Level tracking for indentation
- Combining recursive CTE with joins
- Ordering by hierarchical path

**How it works:**
1. Base case selects root categories (parent_id IS NULL)
2. Recursive case joins categories to their parents
3. Each level increments the level counter
4. Path builds a sortable string representation
5. Final query adds product counts

### Get Subcategories
```sql
SELECT *
FROM categories
WHERE parent_id = ?
ORDER BY name ASC
```

### Get Root Categories
```sql
SELECT *
FROM categories
WHERE parent_id IS NULL
ORDER BY name ASC
```

---

## Statistics Queries

### Top Rated Products
```sql
SELECT *
FROM products
WHERE review_count > 0
ORDER BY rating DESC, review_count DESC
LIMIT 10
```

**Demonstrates:**
- Multiple column sorting
- `LIMIT` for top N results
- Filter by review count

### Products by Price Range Statistics
```sql
SELECT 
  CASE 
    WHEN COALESCE(discount_price, price) < 50 THEN 'Under $50'
    WHEN COALESCE(discount_price, price) < 100 THEN '$50-$100'
    WHEN COALESCE(discount_price, price) < 500 THEN '$100-$500'
    ELSE 'Over $500'
  END as price_range,
  COUNT(*) as product_count,
  AVG(rating) as avg_rating
FROM products
GROUP BY price_range
ORDER BY MIN(COALESCE(discount_price, price))
```

**Demonstrates:**
- `CASE` statement for categorization
- `GROUP BY` with computed column
- Multiple aggregates
- Ordering by aggregate function

### Category Performance
```sql
SELECT 
  c.name as category_name,
  COUNT(p.id) as total_products,
  AVG(p.rating) as avg_rating,
  SUM(p.review_count) as total_reviews,
  AVG(COALESCE(p.discount_price, p.price)) as avg_price
FROM categories c
LEFT JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name
HAVING COUNT(p.id) > 0
ORDER BY total_products DESC
```

**Demonstrates:**
- Multiple aggregate functions
- `HAVING` clause for filtering groups
- Complex statistics calculation

---

## Advanced Query Patterns

### Subquery Example
```sql
SELECT *
FROM products
WHERE category_id IN (
  SELECT id 
  FROM categories 
  WHERE parent_id = 1
)
```

**Usage:** Get all products from subcategories of category 1.

### Correlated Subquery
```sql
SELECT 
  p.*,
  (SELECT AVG(rating) FROM reviews WHERE product_id = p.id) as calc_rating
FROM products p
```

**Note:** We use a trigger-like manual update instead for performance.

### EXISTS Pattern
```sql
SELECT *
FROM products p
WHERE EXISTS (
  SELECT 1 
  FROM reviews r 
  WHERE r.product_id = p.id AND r.rating = 5
)
```

**Usage:** Find products with at least one 5-star review.

### NOT IN Pattern
```sql
SELECT *
FROM products
WHERE id NOT IN (SELECT product_id FROM cart_items)
```

**Usage:** Find products not in cart.

---

## Query Optimization Tips

### 1. Use Indexes
```sql
-- Already created in schema
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_rating ON products(rating);
```

### 2. Limit Results
```sql
SELECT * FROM products
ORDER BY created_at DESC
LIMIT 20 OFFSET 0  -- Pagination
```

### 3. Select Only Needed Columns
```sql
-- Bad
SELECT * FROM products WHERE id = 1;

-- Good
SELECT id, name, price FROM products WHERE id = 1;
```

### 4. Use EXPLAIN QUERY PLAN
```sql
EXPLAIN QUERY PLAN
SELECT * FROM products 
WHERE category_id = 1 
ORDER BY price DESC;
```

---

## Transaction Examples

### Add Review with Rating Update
```sql
BEGIN TRANSACTION;

INSERT INTO reviews (product_id, user_name, rating, comment, created_at)
VALUES (1, 'John', 5, 'Great!', '2024-01-01T00:00:00');

UPDATE products
SET rating = (SELECT AVG(rating) FROM reviews WHERE product_id = 1),
    review_count = (SELECT COUNT(*) FROM reviews WHERE product_id = 1)
WHERE id = 1;

COMMIT;
```

### Clear Cart
```sql
BEGIN TRANSACTION;
DELETE FROM cart_items;
COMMIT;
```

---

## Common Table Expressions (CTE)

### Calculate Product Statistics
```sql
WITH product_stats AS (
  SELECT 
    category_id,
    COUNT(*) as product_count,
    AVG(rating) as avg_rating,
    AVG(price) as avg_price
  FROM products
  GROUP BY category_id
)
SELECT 
  c.name,
  ps.product_count,
  ps.avg_rating,
  ps.avg_price
FROM categories c
JOIN product_stats ps ON c.id = ps.category_id
ORDER BY ps.product_count DESC
```

---

## Data Modification Queries

### Insert Product
```sql
INSERT INTO products (
  name, description, price, discount_price, 
  category_id, image_url, stock_quantity, is_featured
) VALUES (
  'New Product', 'Description', 99.99, 79.99,
  1, 'https://...', 10, 1
)
```

### Update Product Rating
```sql
UPDATE products
SET rating = ?,
    review_count = ?
WHERE id = ?
```

### Delete Out of Stock Products
```sql
DELETE FROM products
WHERE stock_quantity = 0
```

### Update Stock After Purchase
```sql
UPDATE products
SET stock_quantity = stock_quantity - ?
WHERE id = ?
  AND stock_quantity >= ?  -- Ensure sufficient stock
```

---

## Window Functions (SQLite 3.25+)

### Rank Products by Rating within Category
```sql
SELECT 
  name,
  category_id,
  rating,
  RANK() OVER (PARTITION BY category_id ORDER BY rating DESC) as rank
FROM products
```

### Running Total of Cart
```sql
SELECT 
  id,
  product_id,
  quantity,
  SUM(quantity) OVER (ORDER BY added_at) as running_total
FROM cart_items
```

---

## Implementation Location

All these queries are implemented in:
```
lib/database/database_helper.dart
```

Each query is wrapped in a Dart method for easy use throughout the application.

---

## Key Takeaways

✅ **Complex Filtering** - Multiple WHERE conditions with COALESCE  
✅ **Joins** - INNER and LEFT joins for related data  
✅ **Aggregates** - AVG, COUNT, SUM for statistics  
✅ **Recursive CTE** - Hierarchical category traversal  
✅ **Indexes** - Performance optimization  
✅ **Constraints** - Data integrity (CHECK, FK)  
✅ **Transactions** - Atomic operations  
✅ **Subqueries** - Complex filtering logic  

This project demonstrates advanced SQLite features suitable for a production e-commerce application.
