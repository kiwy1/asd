# Quick Start Guide - E-Commerce Product Catalog

## Get Started in 3 Steps

### Step 1: Install Dependencies
```bash
flutter pub get
```

### Step 2: Run the Application
```bash
flutter run
```

### Step 3: Explore the Features!

The app will automatically load with sample data including:
- 20+ products across multiple categories
- Hierarchical category tree
- Sample reviews and ratings
- Featured products with discounts

## Main Features Overview

### 🏠 Home Screen
- **Product Grid**: Browse all products in a beautiful 2-column grid
- **Search Bar**: Search products by name or description
- **Filters**: Filter by price range, rating, and more
- **Sort**: Sort by name, price, or rating
- **Category Drawer**: Navigate hierarchical categories

### 🛍️ Product Details
- View full product information
- See ratings and reviews
- Add reviews (1-5 stars)
- Select quantity
- Add to cart
- Mark as favorite

### 🛒 Shopping Cart
- View all cart items
- Adjust quantities with +/- buttons
- Remove individual items
- See total price (with discounts)
- Clear entire cart

### ❤️ Favorites
- Quick access to favorite products
- Toggle favorites with heart icon
- Same grid view as home screen

### 📂 Categories
- Hierarchical category tree
- Product count per category
- Filter products by category
- Parent-child relationships

## Quick Tips

### Search & Filter
1. Type in the search bar for instant results
2. Tap "Filters" to set price range and minimum rating
3. Use the category drawer to filter by category
4. Tap "Sort" to change sorting order

### Adding Products to Cart
- **From Product Card**: Tap "Add to Cart" button
- **From Product Details**: Select quantity, then "Add to Cart"

### Managing Cart
- Use +/- buttons to adjust quantity
- Tap trash icon to remove item
- Use "Clear All" to empty cart

### Reviews
1. Open any product detail page
2. Tap "Add Review" button
3. Enter your name
4. Select star rating
5. Write your comment
6. Submit

## Sample Data Included

### Categories
- Electronics (Laptops, Smartphones, Tablets)
- Clothing (Men, Women, Kids)
- Home & Garden (Furniture, Kitchen)
- Books

### Products
- MacBook Pro, Dell XPS, ThinkPad
- iPhone 15, Samsung Galaxy, Google Pixel
- iPad Air, Galaxy Tab
- Denim Jacket, Summer Dress, etc.
- Furniture, Kitchen appliances
- Programming books

### Features Demonstrated
✅ Hierarchical categories (3 levels deep)
✅ Products with discounts (up to 20% off)
✅ Featured products (marked with star)
✅ Reviews with ratings (8 sample reviews)
✅ Stock management
✅ Price filtering
✅ Rating filtering
✅ Complex search queries

## Database Operations Demonstrated

All implemented in `lib/database/database_helper.dart`:

1. **Complex WHERE Clauses** - Multi-condition filtering
2. **JOIN Queries** - Cart with product details
3. **Recursive CTE** - Category hierarchy traversal
4. **AVG() Function** - Automatic rating calculation
5. **Aggregate Functions** - COUNT, SUM, AVG
6. **Self-Referencing FK** - Category parent-child
7. **Triggers (Manual)** - Rating updates on review add

## File Structure Quick Reference

```
lib/
├── database/
│   ├── database_helper.dart    # All SQL queries here
│   └── sample_data.dart         # Initial data
├── models/                      # Data models
├── providers/                   # State management
├── screens/                     # UI screens
├── widgets/                     # Reusable components
└── main.dart                    # Entry point
```

## Common Tasks

### Add a New Product
```dart
final product = Product(
  name: 'New Product',
  description: 'Description',
  price: 99.99,
  categoryId: 1,
  imageUrl: 'https://...',
  stockQuantity: 10,
);
await productProvider.addProduct(product);
```

### Add a Review
```dart
final review = Review(
  productId: 1,
  userName: 'John',
  rating: 5,
  comment: 'Great product!',
);
await productProvider.addReview(review);
```

### Filter Products
```dart
productProvider.setCategory(1);           // Filter by category
productProvider.setPriceRange(10, 100);   // Price range
productProvider.setMinRating(4.0);        // Min rating
productProvider.setSearchQuery('laptop'); // Search
```

## Troubleshooting

### App won't start?
```bash
flutter clean
flutter pub get
flutter run
```

### Database errors?
Delete app data and reinstall to reset database.

### Hot reload not working?
Try hot restart: `Ctrl+Shift+\` (VS Code)

## Next Steps

1. ✅ Run the app and explore
2. ✅ Add products to cart
3. ✅ Try search and filters
4. ✅ Add reviews to products
5. ✅ Browse category tree
6. ✅ Manage favorites
7. ✅ Check out the code structure

## Support

Check `README_ECOMMERCE.md` for detailed documentation.

Enjoy exploring the E-Commerce Product Catalog! 🎉
