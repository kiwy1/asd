import 'package:flutter/material.dart';

import 'database.dart';
import 'models.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Order System (SQLite)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const OrdersScreen(),
    );
  }
}

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final _db = AppDatabase.instance;

  late Future<void> _initFuture;
  List<Order> _orders = [];
  Map<String, Object?> _stats = const {
    'total_revenue': 0.0,
    'orders_count': 0,
  };
  List<Map<String, Object?>> _topProducts = const [];

  @override
  void initState() {
    super.initState();
    _initFuture = _loadData();
  }

  Future<void> _loadData() async {
    await _db.database; // ініціалізує БД
    _orders = await _db.getAllOrders();
    _stats = await _db.getSalesStats();
    _topProducts = await _db.getTopProducts();
  }

  Future<void> _refresh() async {
    await _loadData();
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _createSampleOrder() async {
    final products = await _db.getAllProducts();
    if (products.length < 2) return;

    try {
      await _db.createOrder(
        userId: 1,
        items: [
          OrderItemInput(productId: products[0].id!, quantity: 1),
          OrderItemInput(productId: products[1].id!, quantity: 2),
        ],
      );
      await _refresh();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Помилка створення замовлення: $e')),
      );
    }
  }

  Future<void> _markAllCompleted() async {
    final ids = _orders.map((e) => e.id!).toList();
    if (ids.isEmpty) return;
    await _db.updateOrdersStatus(orderIds: ids, newStatus: 'completed');
    await _refresh();
  }

  Future<void> _deleteOld() async {
    final oneWeekAgo = DateTime.now().subtract(const Duration(days: 7));
    await _db.deleteOldOrders(oneWeekAgo);
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('DB error: ${snapshot.error}')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Система замовлень'),
            actions: [
              IconButton(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildStatsCard(),
                const SizedBox(height: 16),
                _buildTopProductsCard(),
                const SizedBox(height: 16),
                _buildOrdersList(),
              ],
            ),
          ),
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FloatingActionButton.extended(
                heroTag: 'create',
                onPressed: _createSampleOrder,
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Нове замовлення'),
              ),
              const SizedBox(height: 12),
              FloatingActionButton.extended(
                heroTag: 'complete',
                onPressed: _markAllCompleted,
                icon: const Icon(Icons.check_circle),
                label: const Text('Завершити всі'),
              ),
              const SizedBox(height: 12),
              FloatingActionButton.extended(
                heroTag: 'delete',
                backgroundColor: Colors.redAccent,
                onPressed: _deleteOld,
                icon: const Icon(Icons.delete),
                label: const Text('Видалити старі'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsCard() {
    final totalRevenue = (_stats['total_revenue'] as num?)?.toDouble() ?? 0.0;
    final ordersCount = _stats['orders_count'] ?? 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Статистика продажів',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Завершені замовлення: $ordersCount'),
                Text('Загальний дохід: ${totalRevenue.toStringAsFixed(2)}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProductsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Найпопулярніші продукти',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (_topProducts.isEmpty)
              const Text('Ще немає проданих товарів')
            else
              ..._topProducts.map((row) {
                final name = row['name'] as String? ?? '';
                final sold = row['total_sold'] ?? 0;
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(name),
                  trailing: Text('x$sold'),
                );
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList() {
    if (_orders.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Замовлень поки немає'),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Список замовлень',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._orders.map((order) {
          return Card(
            child: ListTile(
              title: Text(
                'Замовлення #${order.id} — ${order.status}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                'Сума: ${order.totalAmount.toStringAsFixed(2)}\n'
                'Користувач: ${order.userId} | '
                '${order.createdAt.toLocal()}',
              ),
              isThreeLine: true,
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => OrderDetailsScreen(order: order),
                  ),
                );
                await _refresh();
              },
            ),
          );
        }),
      ],
    );
  }
}

class OrderDetailsScreen extends StatefulWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  final _db = AppDatabase.instance;

  late Future<void> _loadFuture;
  List<OrderItem> _items = [];
  final Map<int, Product> _products = {};

  @override
  void initState() {
    super.initState();
    _loadFuture = _load();
  }

  Future<void> _load() async {
    _items = await _db.getItemsForOrder(widget.order.id!);
    for (final item in _items) {
      if (!_products.containsKey(item.productId)) {
        _products[item.productId] = await _db.getProductById(item.productId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Деталі замовлення')),
            body: Center(child: Text('Помилка: ${snapshot.error}')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text('Замовлення #${widget.order.id}'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Статус: ${widget.order.status}'),
                Text(
                  'Сума: ${widget.order.totalAmount.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('Користувач: ${widget.order.userId}'),
                Text('Створено: ${widget.order.createdAt.toLocal()}'),
                const SizedBox(height: 16),
                const Text(
                  'Товари',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      final product = _products[item.productId];
                      final name = product?.name ?? 'Product ${item.productId}';
                      final lineTotal = item.price * item.quantity;
                      return ListTile(
                        title: Text(name),
                        subtitle: Text(
                          'Ціна: ${item.price.toStringAsFixed(2)} x ${item.quantity}',
                        ),
                        trailing: Text(lineTotal.toStringAsFixed(2)),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}