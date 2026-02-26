import '../database/database_helper.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../models/review.dart';

class SampleData {
  static Future<void> initializeSampleData() async {
    final db = DatabaseHelper.instance;
    
    // Check if data already exists
    final existingProducts = await db.getProducts();
    if (existingProducts.isNotEmpty) {
      return; // Data already initialized
    }

    // Create Categories (Hierarchical)
    
    // Root categories
    final electronicsId = await db.createCategory(Category(
      name: 'Electronics',
      description: 'Electronic devices and accessories',
      icon: 'electronics',
    ));

    final clothingId = await db.createCategory(Category(
      name: 'Clothing',
      description: 'Fashion and apparel',
      icon: 'clothing',
    ));

    final homeId = await db.createCategory(Category(
      name: 'Home & Garden',
      description: 'Home improvement and garden supplies',
      icon: 'home',
    ));

    final booksId = await db.createCategory(Category(
      name: 'Books',
      description: 'Books and educational materials',
      icon: 'books',
    ));

    // Electronics subcategories
    final laptopsId = await db.createCategory(Category(
      name: 'Laptops',
      description: 'Laptop computers',
      icon: 'laptop',
      parentId: electronicsId,
    ));

    final phonesId = await db.createCategory(Category(
      name: 'Smartphones',
      description: 'Mobile phones',
      icon: 'phone',
      parentId: electronicsId,
    ));

    final tabletsId = await db.createCategory(Category(
      name: 'Tablets',
      description: 'Tablet devices',
      icon: 'tablet',
      parentId: electronicsId,
    ));

    // Clothing subcategories
    final menClothingId = await db.createCategory(Category(
      name: 'Men',
      description: 'Men\'s clothing',
      icon: 'men',
      parentId: clothingId,
    ));

    final womenClothingId = await db.createCategory(Category(
      name: 'Women',
      description: 'Women\'s clothing',
      icon: 'women',
      parentId: clothingId,
    ));

    final kidsClothingId = await db.createCategory(Category(
      name: 'Kids',
      description: 'Children\'s clothing',
      icon: 'kids',
      parentId: clothingId,
    ));

    // Home subcategories
    final furnitureId = await db.createCategory(Category(
      name: 'Furniture',
      description: 'Home furniture',
      icon: 'furniture',
      parentId: homeId,
    ));

    final kitchenId = await db.createCategory(Category(
      name: 'Kitchen',
      description: 'Kitchen appliances and tools',
      icon: 'kitchen',
      parentId: homeId,
    ));

    // Create Products
    
    // Electronics - Laptops
    final laptop1Id = await db.createProduct(Product(
      name: 'MacBook Pro 16"',
      description: 'Powerful laptop with M2 chip, 16GB RAM, 512GB SSD. Perfect for professionals and creators.',
      price: 2499.99,
      discountPrice: 2299.99,
      categoryId: laptopsId,
      imageUrl: 'https://via.placeholder.com/400/0000FF/FFFFFF?text=MacBook+Pro',
      stockQuantity: 15,
      isFeatured: true,
    ));

    final laptop2Id = await db.createProduct(Product(
      name: 'Dell XPS 15',
      description: 'High-performance laptop with Intel i7, 16GB RAM, 1TB SSD. Great for work and gaming.',
      price: 1899.99,
      categoryId: laptopsId,
      imageUrl: 'https://via.placeholder.com/400/FF0000/FFFFFF?text=Dell+XPS',
      stockQuantity: 20,
    ));

    final laptop3Id = await db.createProduct(Product(
      name: 'Lenovo ThinkPad X1',
      description: 'Business laptop with Intel i5, 8GB RAM, 256GB SSD. Durable and reliable.',
      price: 1299.99,
      discountPrice: 1099.99,
      categoryId: laptopsId,
      imageUrl: 'https://via.placeholder.com/400/00FF00/FFFFFF?text=ThinkPad',
      stockQuantity: 12,
    ));

    // Electronics - Smartphones
    final phone1Id = await db.createProduct(Product(
      name: 'iPhone 15 Pro',
      description: 'Latest iPhone with A17 chip, 128GB storage, titanium design.',
      price: 999.99,
      categoryId: phonesId,
      imageUrl: 'https://via.placeholder.com/400/FFD700/FFFFFF?text=iPhone+15',
      stockQuantity: 30,
      isFeatured: true,
    ));

    final phone2Id = await db.createProduct(Product(
      name: 'Samsung Galaxy S24',
      description: 'Flagship Android phone with 256GB storage, amazing camera.',
      price: 899.99,
      discountPrice: 799.99,
      categoryId: phonesId,
      imageUrl: 'https://via.placeholder.com/400/8B00FF/FFFFFF?text=Galaxy+S24',
      stockQuantity: 25,
      isFeatured: true,
    ));

    final phone3Id = await db.createProduct(Product(
      name: 'Google Pixel 8',
      description: 'Pure Android experience with excellent camera and AI features.',
      price: 699.99,
      categoryId: phonesId,
      imageUrl: 'https://via.placeholder.com/400/FF69B4/FFFFFF?text=Pixel+8',
      stockQuantity: 18,
    ));

    // Electronics - Tablets
    await db.createProduct(Product(
      name: 'iPad Air',
      description: 'Versatile tablet with M1 chip, 64GB storage.',
      price: 599.99,
      discountPrice: 549.99,
      categoryId: tabletsId,
      imageUrl: 'https://via.placeholder.com/400/87CEEB/FFFFFF?text=iPad+Air',
      stockQuantity: 22,
    ));

    await db.createProduct(Product(
      name: 'Samsung Galaxy Tab S9',
      description: 'Premium Android tablet with S Pen included.',
      price: 799.99,
      categoryId: tabletsId,
      imageUrl: 'https://via.placeholder.com/400/FFA500/FFFFFF?text=Tab+S9',
      stockQuantity: 15,
    ));

    // Clothing - Men
    await db.createProduct(Product(
      name: 'Men\'s Denim Jacket',
      description: 'Classic blue denim jacket, 100% cotton.',
      price: 79.99,
      discountPrice: 59.99,
      categoryId: menClothingId,
      imageUrl: 'https://via.placeholder.com/400/4169E1/FFFFFF?text=Denim+Jacket',
      stockQuantity: 50,
    ));

    await db.createProduct(Product(
      name: 'Men\'s Casual Shirt',
      description: 'Comfortable cotton shirt for everyday wear.',
      price: 39.99,
      categoryId: menClothingId,
      imageUrl: 'https://via.placeholder.com/400/20B2AA/FFFFFF?text=Casual+Shirt',
      stockQuantity: 60,
    ));

    // Clothing - Women
    await db.createProduct(Product(
      name: 'Women\'s Summer Dress',
      description: 'Elegant floral summer dress, perfect for any occasion.',
      price: 89.99,
      discountPrice: 69.99,
      categoryId: womenClothingId,
      imageUrl: 'https://via.placeholder.com/400/FF1493/FFFFFF?text=Summer+Dress',
      stockQuantity: 35,
      isFeatured: true,
    ));

    await db.createProduct(Product(
      name: 'Women\'s Blazer',
      description: 'Professional blazer for business or formal events.',
      price: 129.99,
      categoryId: womenClothingId,
      imageUrl: 'https://via.placeholder.com/400/2F4F4F/FFFFFF?text=Blazer',
      stockQuantity: 28,
    ));

    // Clothing - Kids
    await db.createProduct(Product(
      name: 'Kids T-Shirt Set',
      description: 'Set of 5 colorful t-shirts for children.',
      price: 29.99,
      categoryId: kidsClothingId,
      imageUrl: 'https://via.placeholder.com/400/FF6347/FFFFFF?text=Kids+Tshirt',
      stockQuantity: 45,
    ));

    // Home - Furniture
    await db.createProduct(Product(
      name: 'Modern Sofa',
      description: 'Comfortable 3-seater sofa with premium fabric.',
      price: 899.99,
      discountPrice: 749.99,
      categoryId: furnitureId,
      imageUrl: 'https://via.placeholder.com/400/8B4513/FFFFFF?text=Modern+Sofa',
      stockQuantity: 8,
    ));

    await db.createProduct(Product(
      name: 'Office Desk',
      description: 'Spacious desk perfect for home office.',
      price: 299.99,
      categoryId: furnitureId,
      imageUrl: 'https://via.placeholder.com/400/A0522D/FFFFFF?text=Office+Desk',
      stockQuantity: 12,
    ));

    // Home - Kitchen
    await db.createProduct(Product(
      name: 'Coffee Maker',
      description: 'Programmable coffee maker with 12-cup capacity.',
      price: 79.99,
      discountPrice: 59.99,
      categoryId: kitchenId,
      imageUrl: 'https://via.placeholder.com/400/D2691E/FFFFFF?text=Coffee+Maker',
      stockQuantity: 30,
    ));

    await db.createProduct(Product(
      name: 'Blender Pro',
      description: 'High-power blender for smoothies and more.',
      price: 149.99,
      categoryId: kitchenId,
      imageUrl: 'https://via.placeholder.com/400/DC143C/FFFFFF?text=Blender',
      stockQuantity: 25,
    ));

    // Books
    await db.createProduct(Product(
      name: 'Programming in Dart',
      description: 'Complete guide to Dart programming language.',
      price: 49.99,
      categoryId: booksId,
      imageUrl: 'https://via.placeholder.com/400/4B0082/FFFFFF?text=Dart+Book',
      stockQuantity: 40,
    ));

    await db.createProduct(Product(
      name: 'Flutter Development',
      description: 'Master Flutter app development with practical examples.',
      price: 54.99,
      discountPrice: 44.99,
      categoryId: booksId,
      imageUrl: 'https://via.placeholder.com/400/00CED1/FFFFFF?text=Flutter+Book',
      stockQuantity: 35,
      isFeatured: true,
    ));

    // Add some sample reviews
    await db.createReview(Review(
      productId: laptop1Id,
      userName: 'John Doe',
      rating: 5,
      comment: 'Amazing laptop! Super fast and the display is gorgeous.',
    ));

    await db.createReview(Review(
      productId: laptop1Id,
      userName: 'Jane Smith',
      rating: 4,
      comment: 'Great performance but a bit pricey.',
    ));

    await db.createReview(Review(
      productId: phone1Id,
      userName: 'Mike Johnson',
      rating: 5,
      comment: 'Best phone I\'ve ever owned. Camera is incredible!',
    ));

    await db.createReview(Review(
      productId: phone2Id,
      userName: 'Sarah Williams',
      rating: 5,
      comment: 'Love the display and battery life.',
    ));

    await db.createReview(Review(
      productId: phone2Id,
      userName: 'David Brown',
      rating: 4,
      comment: 'Excellent phone with great features.',
    ));

    await db.createReview(Review(
      productId: laptop2Id,
      userName: 'Emily Davis',
      rating: 4,
      comment: 'Solid laptop for the price. Good build quality.',
    ));

    await db.createReview(Review(
      productId: laptop3Id,
      userName: 'Robert Miller',
      rating: 5,
      comment: 'Perfect for business use. Very reliable.',
    ));

    await db.createReview(Review(
      productId: phone3Id,
      userName: 'Lisa Anderson',
      rating: 5,
      comment: 'Clean Android experience. Highly recommend!',
    ));

    print('Sample data initialized successfully!');
  }
}
