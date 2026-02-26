import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/review.dart';
import '../models/cart_item.dart';
import '../models/favorite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ecommerce.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const intType = 'INTEGER NOT NULL';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';

    // Categories table with self-referencing foreign key
    await db.execute('''
      CREATE TABLE categories (
        id $idType,
        name $textType,
        description $textType,
        icon $textType,
        parent_id INTEGER,
        FOREIGN KEY (parent_id) REFERENCES categories (id) ON DELETE CASCADE
      )
    ''');

    // Products table
    await db.execute('''
      CREATE TABLE products (
        id $idType,
        name $textType,
        description $textType,
        price $realType,
        discount_price REAL,
        category_id $intType,
        image_url $textType,
        stock_quantity $intType,
        rating REAL DEFAULT 0.0,
        review_count INTEGER DEFAULT 0,
        is_featured INTEGER DEFAULT 0,
        FOREIGN KEY (category_id) REFERENCES categories (id) ON DELETE CASCADE
      )
    ''');

    // Reviews table
    await db.execute('''
      CREATE TABLE reviews (
        id $idType,
        product_id $intType,
        user_name $textType,
        rating $intType,
        comment $textType,
        created_at $textType,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE,
        CHECK (rating >= 1 AND rating <= 5)
      )
    ''');

    // Cart items table
    await db.execute('''
      CREATE TABLE cart_items (
        id $idType,
        product_id $intType,
        quantity $intType,
        added_at $textType,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
      )
    ''');

    // Favorites table
    await db.execute('''
      CREATE TABLE favorites (
        product_id INTEGER PRIMARY KEY,
        added_at $textType,
        FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better query performance
    await db.execute('CREATE INDEX idx_products_category ON products(category_id)');
    await db.execute('CREATE INDEX idx_products_rating ON products(rating)');
    await db.execute('CREATE INDEX idx_products_price ON products(price)');
    await db.execute('CREATE INDEX idx_reviews_product ON reviews(product_id)');
  }

  // ==================== CATEGORY OPERATIONS ====================

  Future<int> createCategory(Category category) async {
    final db = await database;
    return await db.insert('categories', category.toMap());
  }

  Future<List<Category>> getCategories() async {
    final db = await database;
    final result = await db.query('categories', orderBy: 'name ASC');
    return result.map((map) => Category.fromMap(map)).toList();
  }

  Future<List<Category>> getRootCategories() async {
    final db = await database;
    final result = await db.query(
      'categories',
      where: 'parent_id IS NULL',
      orderBy: 'name ASC',
    );
    return result.map((map) => Category.fromMap(map)).toList();
  }

  Future<List<Category>> getSubcategories(int parentId) async {
    final db = await database;
    final result = await db.query(
      'categories',
      where: 'parent_id = ?',
      whereArgs: [parentId],
      orderBy: 'name ASC',
    );
    return result.map((map) => Category.fromMap(map)).toList();
  }

  // Hierarchical category query using recursive CTE (Common Table Expression)
  Future<List<Map<String, dynamic>>> getCategoryHierarchy(int? rootId) async {
    final db = await database;
    
    // Get all categories with their product counts
    final query = '''
      WITH RECURSIVE category_tree AS (
        SELECT c.id, c.name, c.description, c.icon, c.parent_id, 0 as level,
               CAST(c.id AS TEXT) as path
        FROM categories c
        WHERE ${rootId == null ? 'c.parent_id IS NULL' : 'c.id = ?'}
        
        UNION ALL
        
        SELECT c.id, c.name, c.description, c.icon, c.parent_id, ct.level + 1,
               ct.path || '/' || CAST(c.id AS TEXT)
        FROM categories c
        INNER JOIN category_tree ct ON c.parent_id = ct.id
      )
      SELECT ct.*, COUNT(p.id) as product_count
      FROM category_tree ct
      LEFT JOIN products p ON ct.id = p.category_id
      GROUP BY ct.id
      ORDER BY ct.path
    ''';
    
    return await db.rawQuery(query, rootId == null ? [] : [rootId]);
  }

  // ==================== PRODUCT OPERATIONS ====================

  Future<int> createProduct(Product product) async {
    final db = await database;
    return await db.insert('products', product.toMap());
  }

  Future<Product?> getProduct(int id) async {
    final db = await database;
    final maps = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return Product.fromMap(maps.first);
  }

  Future<List<Product>> getProducts({
    String? searchQuery,
    int? categoryId,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    bool? isFeatured,
    String sortBy = 'name',
    bool sortAsc = true,
  }) async {
    final db = await database;
    
    // Build complex WHERE clause
    List<String> conditions = [];
    List<dynamic> args = [];

    if (searchQuery != null && searchQuery.isNotEmpty) {
      conditions.add('(name LIKE ? OR description LIKE ?)');
      args.add('%$searchQuery%');
      args.add('%$searchQuery%');
    }

    if (categoryId != null) {
      conditions.add('category_id = ?');
      args.add(categoryId);
    }

    if (minPrice != null) {
      conditions.add('COALESCE(discount_price, price) >= ?');
      args.add(minPrice);
    }

    if (maxPrice != null) {
      conditions.add('COALESCE(discount_price, price) <= ?');
      args.add(maxPrice);
    }

    if (minRating != null) {
      conditions.add('rating >= ?');
      args.add(minRating);
    }

    if (isFeatured != null && isFeatured) {
      conditions.add('is_featured = 1');
    }

    final whereClause = conditions.isNotEmpty ? conditions.join(' AND ') : null;
    final orderByClause = '$sortBy ${sortAsc ? 'ASC' : 'DESC'}';

    final result = await db.query(
      'products',
      where: whereClause,
      whereArgs: args.isNotEmpty ? args : null,
      orderBy: orderByClause,
    );

    return result.map((map) => Product.fromMap(map)).toList();
  }

  Future<int> updateProduct(Product product) async {
    final db = await database;
    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // ==================== REVIEW OPERATIONS ====================

  Future<int> createReview(Review review) async {
    final db = await database;
    
    // Insert review
    final reviewId = await db.insert('reviews', review.toMap());
    
    // Recalculate product rating
    await _updateProductRating(review.productId);
    
    return reviewId;
  }

  Future<List<Review>> getProductReviews(int productId) async {
    final db = await database;
    final result = await db.query(
      'reviews',
      where: 'product_id = ?',
      whereArgs: [productId],
      orderBy: 'created_at DESC',
    );
    return result.map((map) => Review.fromMap(map)).toList();
  }

  Future<void> _updateProductRating(int productId) async {
    final db = await database;
    
    // Calculate average rating using AVG() function
    final result = await db.rawQuery('''
      SELECT AVG(rating) as avg_rating, COUNT(*) as review_count
      FROM reviews
      WHERE product_id = ?
    ''', [productId]);

    final avgRating = result.first['avg_rating'] as double? ?? 0.0;
    final reviewCount = result.first['review_count'] as int? ?? 0;

    await db.update(
      'products',
      {
        'rating': avgRating,
        'review_count': reviewCount,
      },
      where: 'id = ?',
      whereArgs: [productId],
    );
  }

  // ==================== CART OPERATIONS ====================

  Future<int> addToCart(int productId, int quantity) async {
    final db = await database;
    
    // Check if product already in cart
    final existing = await db.query(
      'cart_items',
      where: 'product_id = ?',
      whereArgs: [productId],
    );

    if (existing.isNotEmpty) {
      // Update quantity
      final currentQty = existing.first['quantity'] as int;
      return await db.update(
        'cart_items',
        {'quantity': currentQty + quantity},
        where: 'product_id = ?',
        whereArgs: [productId],
      );
    } else {
      // Insert new item
      return await db.insert('cart_items', {
        'product_id': productId,
        'quantity': quantity,
        'added_at': DateTime.now().toIso8601String(),
      });
    }
  }

  Future<List<CartItem>> getCartItems() async {
    final db = await database;
    
    // Complex JOIN query to get cart items with product details
    final result = await db.rawQuery('''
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
    ''');

    return result.map((map) {
      final product = Product.fromMap({
        'id': map['p_id'],
        'name': map['p_name'],
        'description': map['p_description'],
        'price': map['p_price'],
        'discount_price': map['p_discount_price'],
        'category_id': map['p_category_id'],
        'image_url': map['p_image_url'],
        'stock_quantity': map['p_stock_quantity'],
        'rating': map['p_rating'],
        'review_count': map['p_review_count'],
        'is_featured': map['p_is_featured'],
      });

      return CartItem(
        id: map['id'] as int?,
        productId: map['product_id'] as int,
        quantity: map['quantity'] as int,
        addedAt: DateTime.parse(map['added_at'] as String),
        product: product,
      );
    }).toList();
  }

  Future<double> getCartTotal() async {
    final db = await database;
    
    // Calculate total using JOIN and aggregation
    final result = await db.rawQuery('''
      SELECT SUM(ci.quantity * COALESCE(p.discount_price, p.price)) as total
      FROM cart_items ci
      INNER JOIN products p ON ci.product_id = p.id
    ''');

    return result.first['total'] as double? ?? 0.0;
  }

  Future<int> updateCartItemQuantity(int cartItemId, int quantity) async {
    final db = await database;
    
    if (quantity <= 0) {
      return await db.delete('cart_items', where: 'id = ?', whereArgs: [cartItemId]);
    }
    
    return await db.update(
      'cart_items',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [cartItemId],
    );
  }

  Future<int> removeFromCart(int cartItemId) async {
    final db = await database;
    return await db.delete('cart_items', where: 'id = ?', whereArgs: [cartItemId]);
  }

  Future<int> clearCart() async {
    final db = await database;
    return await db.delete('cart_items');
  }

  // ==================== FAVORITES OPERATIONS ====================

  Future<int> addToFavorites(int productId) async {
    final db = await database;
    return await db.insert('favorites', {
      'product_id': productId,
      'added_at': DateTime.now().toIso8601String(),
    });
  }

  Future<int> removeFromFavorites(int productId) async {
    final db = await database;
    return await db.delete(
      'favorites',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
  }

  Future<bool> isFavorite(int productId) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'product_id = ?',
      whereArgs: [productId],
    );
    return result.isNotEmpty;
  }

  Future<List<Product>> getFavoriteProducts() async {
    final db = await database;
    
    final result = await db.rawQuery('''
      SELECT p.*
      FROM favorites f
      INNER JOIN products p ON f.product_id = p.id
      ORDER BY f.added_at DESC
    ''');

    return result.map((map) => Product.fromMap(map)).toList();
  }

  // ==================== STATISTICS ====================

  Future<Map<String, dynamic>> getStatistics() async {
    final db = await database;
    
    // Products per category
    final productsPerCategory = await db.rawQuery('''
      SELECT c.name, COUNT(p.id) as count
      FROM categories c
      LEFT JOIN products p ON c.id = p.category_id
      GROUP BY c.id, c.name
      ORDER BY count DESC
    ''');

    // Average price
    final avgPriceResult = await db.rawQuery('''
      SELECT AVG(COALESCE(discount_price, price)) as avg_price
      FROM products
    ''');
    final avgPrice = avgPriceResult.first['avg_price'] as double? ?? 0.0;

    // Top rated products
    final topRated = await db.rawQuery('''
      SELECT *
      FROM products
      WHERE review_count > 0
      ORDER BY rating DESC, review_count DESC
      LIMIT 10
    ''');

    // Total products
    final totalProducts = await db.rawQuery('SELECT COUNT(*) as count FROM products');
    
    // Total categories
    final totalCategories = await db.rawQuery('SELECT COUNT(*) as count FROM categories');

    return {
      'products_per_category': productsPerCategory,
      'average_price': avgPrice,
      'top_rated': topRated.map((m) => Product.fromMap(m)).toList(),
      'total_products': totalProducts.first['count'] as int,
      'total_categories': totalCategories.first['count'] as int,
    };
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
