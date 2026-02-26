abstract final class ApiConstants {
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String products = '/products';
  static const String categories = '$products/categories';
  static String productById(int id) => '$products/$id';
  static String productsByCategory(String name) => '$products/category/$name';
}
