import 'dart:async';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'models.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._internal();

  AppDatabase._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _openDb();
    return _db!;
  }

  Future<Database> _openDb() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final dbPath = p.join(docsDir.path, 'orders.db');

    return openDatabase(
      dbPath,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            price REAL NOT NULL,
            stock INTEGER NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER NOT NULL,
            total_amount REAL NOT NULL DEFAULT 0,
            status TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE order_items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            order_id INTEGER NOT NULL,
            product_id INTEGER NOT NULL,
            quantity INTEGER NOT NULL,
            price REAL NOT NULL,
            FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,
            FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE RESTRICT
          )
        ''');

        await db.execute('CREATE INDEX idx_order_items_order_id ON order_items(order_id)');
        await db.execute('CREATE INDEX idx_order_items_product_id ON order_items(product_id)');
        await db.execute('CREATE INDEX idx_orders_user_id ON orders(user_id)');
        await db.execute('CREATE INDEX idx_products_name ON products(name)');

        await db.insert('products', const Product(name: 'Laptop', price: 1200, stock: 10).toMap());
        await db.insert('products', const Product(name: 'Mouse', price: 25, stock: 100).toMap());
        await db.insert('products', const Product(name: 'Keyboard', price: 55, stock: 50).toMap());
      },
    );
  }

  Future<Order> createOrder({
    required int userId,
    required List<OrderItemInput> items,
  }) async {
    if (items.isEmpty) {
      throw ArgumentError('Order must contain at least one item');
    }

    final db = await database;

    return db.transaction<Order>((txn) async {
      // Отримати всі продукти, які беруть участь у замовленні.
      final productIds = items.map((e) => e.productId).toSet().toList();
      final placeholders = List.filled(productIds.length, '?').join(',');

      final productRows = await txn.query(
        'products',
        where: 'id IN ($placeholders)',
        whereArgs: productIds,
      );

      final productsById = {
        for (final row in productRows) row['id'] as int: Product.fromMap(row),
      };

      // Перевірка, що всі продукти існують.
      for (final item in items) {
        final product = productsById[item.productId];
        if (product == null) {
          throw Exception('Product with id ${item.productId} not found');
        }
        if (product.stock < item.quantity) {
          throw Exception('Not enough stock for product ${product.name}');
        }
      }

      final now = DateTime.now();
      final orderId = await txn.insert('orders', {
        'user_id': userId,
        'total_amount': 0.0,
        'status': 'pending',
        'created_at': now.toIso8601String(),
      });

      double totalAmount = 0;

      for (final item in items) {
        final product = productsById[item.productId]!;
        final linePrice = product.price * item.quantity;
        totalAmount += linePrice;

        final newStock = product.stock - item.quantity;
        await txn.update(
          'products',
          product.copyWith(stock: newStock).toMap(),
          where: 'id = ?',
          whereArgs: [product.id],
        );

        await txn.insert('order_items', {
          'order_id': orderId,
          'product_id': product.id,
          'quantity': item.quantity,
          'price': product.price,
        });

        productsById[item.productId] = product.copyWith(stock: newStock);
      }

      await txn.update(
        'orders',
        {'total_amount': totalAmount},
        where: 'id = ?',
        whereArgs: [orderId],
      );

      final orderRow = (await txn.query(
        'orders',
        where: 'id = ?',
        whereArgs: [orderId],
      ))
          .first;

      return Order.fromMap(orderRow);
    });
  }

  Future<void> addItemsToOrder({
    required int orderId,
    required List<OrderItemInput> items,
  }) async {
    if (items.isEmpty) return;
    final db = await database;

    await db.transaction((txn) async {
      final orderRows = await txn.query(
        'orders',
        where: 'id = ?',
        whereArgs: [orderId],
      );
      if (orderRows.isEmpty) {
        throw Exception('Order $orderId not found');
      }

      final productIds = items.map((e) => e.productId).toSet().toList();
      final placeholders = List.filled(productIds.length, '?').join(',');
      final productRows = await txn.query(
        'products',
        where: 'id IN ($placeholders)',
        whereArgs: productIds,
      );
      final productsById = {
        for (final row in productRows) row['id'] as int: Product.fromMap(row),
      };

      for (final item in items) {
        final product = productsById[item.productId];
        if (product == null) {
          throw Exception('Product with id ${item.productId} not found');
        }
        if (product.stock < item.quantity) {
          throw Exception('Not enough stock for product ${product.name}');
        }
      }

      double addedAmount = 0;

      for (final item in items) {
        final product = productsById[item.productId]!;
        final linePrice = product.price * item.quantity;
        addedAmount += linePrice;

        final newStock = product.stock - item.quantity;
        await txn.update(
          'products',
          product.copyWith(stock: newStock).toMap(),
          where: 'id = ?',
          whereArgs: [product.id],
        );

        await txn.insert('order_items', {
          'order_id': orderId,
          'product_id': product.id,
          'quantity': item.quantity,
          'price': product.price,
        });

        productsById[item.productId] = product.copyWith(stock: newStock);
      }

      final currentOrder = Order.fromMap(orderRows.first);
      await txn.update(
        'orders',
        {'total_amount': currentOrder.totalAmount + addedAmount},
        where: 'id = ?',
        whereArgs: [orderId],
      );
    });
  }

  Future<int> updateOrdersStatus({
    required List<int> orderIds,
    required String newStatus,
  }) async {
    if (orderIds.isEmpty) return 0;
    final db = await database;
    final placeholders = List.filled(orderIds.length, '?').join(',');
    return db.update(
      'orders',
      {'status': newStatus},
      where: 'id IN ($placeholders)',
      whereArgs: orderIds,
    );
  }

  Future<int> deleteOldOrders(DateTime before) async {
    final db = await database;
    return db.delete(
      'orders',
      where: 'created_at < ?',
      whereArgs: [before.toIso8601String()],
    );
  }

  Future<List<Order>> getAllOrders() async {
    final db = await database;
    final rows = await db.query(
      'orders',
      orderBy: 'created_at DESC',
    );
    return rows.map(Order.fromMap).toList();
  }

  Future<List<OrderItem>> getItemsForOrder(int orderId) async {
    final db = await database;
    final rows = await db.query(
      'order_items',
      where: 'order_id = ?',
      whereArgs: [orderId],
    );
    return rows.map(OrderItem.fromMap).toList();
  }

  Future<Product> getProductById(int id) async {
    final db = await database;
    final rows = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (rows.isEmpty) {
      throw Exception('Product $id not found');
    }
    return Product.fromMap(rows.first);
  }

  Future<List<Product>> getAllProducts() async {
    final db = await database;
    final rows = await db.query('products', orderBy: 'name ASC');
    return rows.map(Product.fromMap).toList();
  }

  Future<Map<String, Object?>> getSalesStats() async {
    final db = await database;

    final totalRes = await db.rawQuery(
      'SELECT SUM(total_amount) as total_revenue, COUNT(*) as orders_count FROM orders WHERE status = ?',
      ['completed'],
    );

    final row = totalRes.first;
    return {
      'total_revenue': (row['total_revenue'] as num?)?.toDouble() ?? 0.0,
      'orders_count': row['orders_count'] ?? 0,
    };
  }

  Future<List<Map<String, Object?>>> getTopProducts({int limit = 5}) async {
    final db = await database;
    return db.rawQuery('''
      SELECT p.id, p.name, SUM(oi.quantity) as total_sold
      FROM order_items oi
      JOIN orders o ON o.id = oi.order_id
      JOIN products p ON p.id = oi.product_id
      WHERE o.status = ?
      GROUP BY p.id, p.name
      ORDER BY total_sold DESC
      LIMIT ?
    ''', [
      'completed',
      limit,
    ]);
  }
}

