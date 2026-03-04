import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class ProductService {
  static final List<Product> _allProducts = [
    Product(
      id: '1',
      name: 'iPhone 15 Pro Max',
      description: 'สมาร์ทโฟนรุ่นใหม่ล่าสุด กล้อง Pro 48MP',
      price: 47999,
      image: 'assets/images/iphone15.jpg',
      category: 'Smartphone',
      rating: 4.9,
      reviewCount: 1245,
    ),
    Product(
      id: '2',
      name: 'Samsung Galaxy S24 Ultra',
      description: 'S Pen ในตัว กล้อง 200MP',
      price: 45999,
      image: 'assets/images/s24ultra.jpg',
      category: 'Smartphone',
      rating: 4.8,
      reviewCount: 987,
    ),
    Product(
      id: '3',
      name: 'MacBook Air M3',
      description: 'ชิป M3 ใหม่ 18 ชม. แบตเตอรี่',
      price: 52999,
      image: 'assets/images/macbook.jpg',
      category: 'Laptop',
      rating: 4.9,
      reviewCount: 1567,
    ),
    Product(
      id: '4',
      name: 'iPad Pro M4',
      description: 'จอ OLED 120Hz ชิป M4',
      price: 38999,
      image: 'assets/images/ipadpro.jpg',
      category: 'Tablet',
      rating: 4.7,
      reviewCount: 823,
    ),
    Product(
      id: '5',
      name: 'AirPods Pro 2',
      description: 'ตัดเสียงรบกวน 2 เท่า',
      price: 8990,
      image: 'assets/images/airpods.jpg',
      category: 'Accessories',
      rating: 4.8,
      reviewCount: 2345,
    ),
    Product(
      id: '6',
      name: 'Apple Watch Ultra 2',
      description: 'GPS แม่นยำ 36 ชม. แบต',
      price: 28990,
      image: 'assets/images/watch.jpg',
      category: 'Wearables',
      rating: 4.6,
      reviewCount: 765,
    ),
    Product(
      id: '7',
      name: 'Sony WH-1000XM5',
      description: 'หูฟังตัดเสียงรบกวนที่ดีที่สุด',
      price: 14990,
      image: 'assets/images/sony.jpg',
      category: 'Headphones',
      rating: 4.9,
      reviewCount: 1987,
    ),
    Product(
      id: '8',
      name: 'Dell XPS 13',
      description: 'UltraBook บางเบา สเปคแรง',
      price: 42999,
      image: 'assets/images/xps13.jpg',
      category: 'Laptop',
      rating: 4.7,
      reviewCount: 543,
    ),
  ];

  static List<Product> getAllProducts() => List.from(_allProducts);

  static List<Product> searchProducts(String query) {
    return _allProducts
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()) ||
            product.description.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  static List<Product> filterByCategory(String category) {
    if (category == 'ทั้งหมด') return List.from(_allProducts);
    return _allProducts.where((p) => p.category == category).toList();
  }

  // Favorite Management
  static Future<void> toggleFavorite(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList('favorites') ?? [];

    if (favorites.contains(productId)) {
      favorites.remove(productId);
    } else {
      favorites.add(productId);
    }

    await prefs.setStringList('favorites', favorites);
  }

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites') ?? [];
  }

  static bool isFavorite(String productId) {
    // ใน production ต้อง check จาก SharedPreferences
    // ที่นี่ใช้ mock data
    return ['1', '5', '7'].contains(productId);
  }
}
