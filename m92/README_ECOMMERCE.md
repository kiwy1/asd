# E-Commerce Product Catalog - Variant 2

A complete Flutter e-commerce application with SQLite database featuring hierarchical categories, product reviews, ratings, shopping cart, and favorites management.

## Features

### Database Schema (5 Tables)

1. **categories** - Hierarchical category system with self-referencing
   - `id`, `name`, `description`, `icon`, `parent_id`
   - Supports parent-child relationships for nested categories

2. **products** - Product catalog with full details
   - `id`, `name`, `description`, `price`, `discount_price`, `category_id`
   - `image_url`, `stock_quantity`, `rating`, `review_count`, `is_featured`

3. **reviews** - Customer reviews and ratings
   - `id`, `product_id`, `user_name`, `rating` (1-5), `comment`, `created_at`
   - Automatic rating calculation for products

4. **cart_items** - Shopping cart management
   - `id`, `product_id`, `quantity`, `added_at`

5. **favorites** - User favorites/wishlist
   - `product_id` (primary key), `added_at`

### Core Functionality

#### Product Management (CRUD)
- ✅ Create, Read, Update, Delete products
- ✅ Category assignment and filtering
- ✅ Stock quantity tracking
- ✅ Featured products highlighting
- ✅ Discount pricing support

#### Hierarchical Categories
- ✅ Parent-child category relationships
- ✅ Recursive category tree traversal
- ✅ Category hierarchy view with product counts
- ✅ Filter products by category

#### Reviews & Ratings
- ✅ Add product reviews with 1-5 star ratings
- ✅ Automatic product rating calculation using AVG()
- ✅ Review count tracking
- ✅ Display reviews with timestamps
- ✅ Trigger-like rating updates

#### Shopping Cart
- ✅ Add/update/remove items
- ✅ Quantity controls
- ✅ Complex JOIN queries for cart with product details
- ✅ Total price calculation with discounts
- ✅ Clear cart functionality
- ✅ Stock validation

#### Favorites Management
- ✅ Add/remove favorites
- ✅ View all favorite products
- ✅ Toggle favorite status with visual feedback

#### Advanced Search & Filtering
- ✅ Text search (name and description)
- ✅ Filter by category
- ✅ Price range filter
- ✅ Minimum rating filter
- ✅ Featured products filter
- ✅ Complex WHERE clauses with multiple conditions

#### Sorting Options
- ✅ Sort by name, price, or rating
- ✅ Ascending/descending order
- ✅ Persistent sort preferences

### UI Components

#### Product Grid View
- ✅ Responsive 2-column grid layout
- ✅ Product cards with images
- ✅ Price display with discount badges
- ✅ Rating stars visualization
- ✅ Quick add to cart button
- ✅ Favorite toggle button
- ✅ Featured product badges

#### Product Detail Screen
- ✅ Full product information
- ✅ Large product image
- ✅ Discount percentage display
- ✅ Stock availability indicator
- ✅ Rating and review summary
- ✅ Reviews list with user names and dates
- ✅ Add review functionality
- ✅ Quantity selector
- ✅ Add to cart with quantity

#### Shopping Cart Screen
- ✅ Cart items list with product details
- ✅ Quantity increment/decrement controls
- ✅ Individual item removal
- ✅ Total items count
- ✅ Total price calculation
- ✅ Clear all cart button
- ✅ Empty cart state

#### Categories Tree View
- ✅ Hierarchical category display
- ✅ Indented subcategories
- ✅ Product count per category
- ✅ Category icons
- ✅ Category selection filtering

#### Favorites Screen
- ✅ Grid view of favorite products
- ✅ Same product card design
- ✅ Quick access from app bar
- ✅ Empty favorites state

### Technical Requirements Implemented

#### Complex SQL Queries

1. **Complex WHERE Clause**
   ```sql
   SELECT * FROM products
   WHERE (name LIKE ? OR description LIKE ?)
     AND category_id = ?
     AND COALESCE(discount_price, price) >= ?
     AND COALESCE(discount_price, price) <= ?
     AND rating >= ?
     AND is_featured = 1
   ORDER BY price DESC
   ```

2. **JOIN for Cart Total**
   ```sql
   SELECT SUM(ci.quantity * COALESCE(p.discount_price, p.price)) as total
   FROM cart_items ci
   INNER JOIN products p ON ci.product_id = p.id
   ```

3. **AVG() for Rating Calculation**
   ```sql
   SELECT AVG(rating) as avg_rating, COUNT(*) as review_count
   FROM reviews
   WHERE product_id = ?
   ```

4. **Hierarchical Category Query (Recursive CTE)**
   ```sql
   WITH RECURSIVE category_tree AS (
     SELECT c.id, c.name, c.parent_id, 0 as level,
            CAST(c.id AS TEXT) as path
     FROM categories c
     WHERE c.parent_id IS NULL
     
     UNION ALL
     
     SELECT c.id, c.name, c.parent_id, ct.level + 1,
            ct.path || '/' || CAST(c.id AS TEXT)
     FROM categories c
     INNER JOIN category_tree ct ON c.parent_id = ct.id
   )
   SELECT ct.*, COUNT(p.id) as product_count
   FROM category_tree ct
   LEFT JOIN products p ON ct.id = p.category_id
   GROUP BY ct.id
   ORDER BY ct.path
   ```

5. **Cart Items with Product Details (Complex JOIN)**
   ```sql
   SELECT ci.*, p.*
   FROM cart_items ci
   INNER JOIN products p ON ci.product_id = p.id
   ORDER BY ci.added_at DESC
   ```

6. **Statistics Queries**
   - Products per category with GROUP BY
   - Average price calculation
   - Top rated products with ORDER BY and LIMIT

### Project Structure

```
lib/
├── database/
│   ├── database_helper.dart    # SQLite database operations
│   └── sample_data.dart         # Initial data seeding
├── models/
│   ├── category.dart            # Category model
│   ├── product.dart             # Product model
│   ├── review.dart              # Review model
│   ├── cart_item.dart           # Cart item model
│   └── favorite.dart            # Favorite model
├── providers/
│   ├── product_provider.dart    # Product state management
│   └── cart_provider.dart       # Cart state management
├── screens/
│   ├── home_screen.dart         # Main product grid
│   ├── product_detail_screen.dart # Product details
│   ├── cart_screen.dart         # Shopping cart
│   └── favorites_screen.dart    # Favorites list
├── widgets/
│   ├── product_card.dart        # Product card component
│   ├── rating_stars.dart        # Rating display widget
│   └── category_tree.dart       # Category hierarchy widget
└── main.dart                    # App entry point
```

## Installation & Setup

### Prerequisites
- Flutter SDK (3.10.8 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0        # SQLite database
  path: ^1.8.3           # Path manipulation
  provider: ^6.1.1       # State management
  intl: ^0.19.0          # Date formatting
```

### Running the Application

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Run the app**
   ```bash
   flutter run
   ```

3. **For web**
   ```bash
   flutter run -d chrome
   ```

4. **For specific device**
   ```bash
   flutter devices
   flutter run -d <device-id>
   ```

### Sample Data

The application automatically initializes with sample data on first run:
- 12 hierarchical categories (3 levels deep)
- 20 products across different categories
- 8 sample reviews
- Various price points and discounts
- Featured products marked

## Database Features Demonstrated

### 1. Self-Referencing Foreign Keys
Categories table uses `parent_id` to reference itself for hierarchy.

### 2. Constraints
- `CHECK` constraint on review ratings (1-5)
- `FOREIGN KEY` constraints with CASCADE delete
- `NOT NULL` constraints on required fields

### 3. Indexes
Performance optimization indexes on:
- `products.category_id`
- `products.rating`
- `products.price`
- `reviews.product_id`

### 4. Aggregate Functions
- `AVG()` for rating calculation
- `COUNT()` for review counts and product counts
- `SUM()` for cart total calculation
- `GROUP BY` for statistics

### 5. Advanced Queries
- Recursive CTEs for hierarchical data
- Complex JOINs (INNER, LEFT)
- Subqueries with COALESCE
- Multi-condition WHERE clauses
- ORDER BY with multiple columns

## UI/UX Features

### Material Design 3
- Modern card-based design
- Elevation and shadows
- Rounded corners
- Color scheme theming

### Interactive Elements
- Search bar with real-time filtering
- Filter dialog with multiple options
- Sort dialog with radio buttons
- Quantity steppers
- Star rating input
- Pull-to-refresh support

### Visual Feedback
- Loading indicators
- Empty state messages
- Success/error snackbars
- Badge counters
- Discount badges
- Featured badges
- Stock indicators

### Navigation
- Drawer for category navigation
- Bottom navigation for cart
- Screen transitions
- Back navigation
- Deep linking support

## Performance Optimizations

1. **Database Indexes** - Fast lookups on common queries
2. **Lazy Loading** - Load data only when needed
3. **State Management** - Efficient updates with Provider
4. **Image Caching** - Network image caching
5. **Debounced Search** - Prevent excessive queries
6. **Optimized Queries** - Use of indexes and proper JOINs

## Future Enhancements

- [ ] User authentication
- [ ] Order history
- [ ] Payment integration
- [ ] Product images from local assets
- [ ] Pagination for large datasets
- [ ] Advanced search with filters
- [ ] Product comparison
- [ ] Wishlist sharing
- [ ] Push notifications
- [ ] Dark mode support

## Technical Highlights

### Complex SQL Queries ✅
- Recursive CTE for category hierarchy
- Multi-table JOINs
- Aggregate functions (AVG, COUNT, SUM)
- Complex WHERE clauses
- Subqueries and COALESCE

### State Management ✅
- Provider pattern
- Change notifications
- Efficient rebuilds
- Separation of concerns

### Database Design ✅
- Normalized schema
- Foreign key constraints
- Indexes for performance
- Proper data types
- Check constraints

### UI/UX ✅
- Responsive design
- Material Design 3
- Intuitive navigation
- Visual feedback
- Empty states
- Error handling

## Testing the Application

### Features to Test

1. **Product Browsing**
   - View all products
   - Search products
   - Filter by category
   - Sort products
   - View product details

2. **Shopping Cart**
   - Add items to cart
   - Update quantities
   - Remove items
   - View cart total
   - Clear cart

3. **Favorites**
   - Add to favorites
   - Remove from favorites
   - View favorites list

4. **Reviews**
   - Add review
   - View reviews
   - See rating updates

5. **Categories**
   - Browse category tree
   - Filter by category
   - View product counts

## Troubleshooting

### Database Issues
If you encounter database errors, delete the app data and reinstall to reset the database.

### Build Issues
```bash
flutter clean
flutter pub get
flutter run
```

### Hot Reload Issues
If hot reload doesn't work, try hot restart (Ctrl+Shift+\\ in VS Code).

## Credits

Created as part of the Mobile Development course - Variant 2: E-Commerce Product Catalog with SQLite.

## License

This project is for educational purposes.
