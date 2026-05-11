import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Lấy danh sách Loại món ăn
  Stream<QuerySnapshot> getCuisines() {
    return _db.collection('CUISINES').snapshots();
  }

  // Lấy danh sách Món ăn theo loại
  Stream<QuerySnapshot> getFoodsByCategory(String category) {
    return _db.collection('FOODS').where('category', isEqualTo: category).snapshots();
  }

  // Chức năng thần kỳ: Tự động đẩy dữ liệu mẫu lên Firebase (Chỉ chạy 1 lần)
  Future<void> uploadSampleData() async {
    final cuisines = [
      {"name": "Chinese", "image": "assets/images/chinese.png"},
      {"name": "South Indian", "image": "assets/images/south-indian.png"},
      {"name": "Beverages", "image": "assets/images/beverages.png"},
      {"name": "North India", "image": "assets/images/north-indian.png"},
      {"name": "Desserts", "image": "assets/images/desserts.png"},
      {"name": "Pizza", "image": "assets/images/pizza.png"},
      {"name": "Mexican", "image": "assets/images/mexican.png"},
    ];

    final foods = [
      // --- CHINESE ---
      {"id": "c1", "name": "Noodles", "category": "Chinese", "price": 100.0, "image": "assets/images/chinese.png"},
      {"id": "c2", "name": "Dim Sum", "category": "Chinese", "price": 150.0, "image": "assets/images/placeholder-food.png"},
      {"id": "c3", "name": "Spring Rolls", "category": "Chinese", "price": 85.0, "image": "assets/images/placeholder-food.png"},
      {"id": "c4", "name": "Kung Pao Chicken", "category": "Chinese", "price": 220.0, "image": "assets/images/placeholder-food.png"},

      // --- SOUTH INDIAN ---
      {"id": "s1", "name": "Masala Dosa", "category": "South Indian", "price": 150.0, "image": "assets/images/south-indian.png"},
      {"id": "s2", "name": "Idli Sambar", "category": "South Indian", "price": 60.0, "image": "assets/images/placeholder-food.png"},
      {"id": "s3", "name": "Medu Vada", "category": "South Indian", "price": 70.0, "image": "assets/images/placeholder-food.png"},
      {"id": "s4", "name": "Onion Uttapam", "category": "South Indian", "price": 120.0, "image": "assets/images/placeholder-food.png"},

      // --- BEVERAGES ---
      {"id": "b1", "name": "Margarita", "category": "Beverages", "price": 200.0, "image": "assets/images/beverages.png"},
      {"id": "b2", "name": "Cold Coffee", "category": "Beverages", "price": 90.0, "image": "assets/images/placeholder-food.png"},
      {"id": "b3", "name": "Mango Shake", "category": "Beverages", "price": 110.0, "image": "assets/images/placeholder-food.png"},
      {"id": "b4", "name": "Fresh Lime Soda", "category": "Beverages", "price": 50.0, "image": "assets/images/placeholder-food.png"},

      // --- NORTH INDIA ---
      {"id": "n1", "name": "Chicken Biryani", "category": "North India", "price": 300.0, "image": "assets/images/biryani.png"},
      {"id": "n2", "name": "Paneer Butter Masala", "category": "North India", "price": 250.0, "image": "assets/images/north-indian.png"},
      {"id": "n3", "name": "Garlic Naan", "category": "North India", "price": 45.0, "image": "assets/images/placeholder-food.png"},
      {"id": "n4", "name": "Dal Makhani", "category": "North India", "price": 180.0, "image": "assets/images/placeholder-food.png"},

      // --- DESSERTS ---
      {"id": "d1", "name": "Cherry Cupcake", "category": "Desserts", "price": 126.0, "image": "assets/images/desserts.png"},
      {"id": "d2", "name": "Ice Cream Sundae", "category": "Desserts", "price": 180.0, "image": "assets/images/ice-creams.png"},
      {"id": "d3", "name": "Chocolate Brownie", "category": "Desserts", "price": 160.0, "image": "assets/images/placeholder-food.png"},
      {"id": "d4", "name": "Gulab Jamun", "category": "Desserts", "price": 80.0, "image": "assets/images/placeholder-food.png"},

      // --- PIZZA ---
      {"id": "p1", "name": "Pepperoni Pizza", "category": "Pizza", "price": 350.0, "image": "assets/images/pizza.png"},
      {"id": "p2", "name": "Margherita Slice", "category": "Pizza", "price": 120.0, "image": "assets/images/pizza (1).png"},
      {"id": "p3", "name": "BBQ Chicken Pizza", "category": "Pizza", "price": 400.0, "image": "assets/images/placeholder-food.png"},
      {"id": "p4", "name": "Veggie Supreme", "category": "Pizza", "price": 320.0, "image": "assets/images/placeholder-food.png"},

      // --- MEXICAN ---
      {"id": "m1", "name": "Fajita Burrito", "category": "Mexican", "price": 825.0, "image": "assets/images/mexican.png"},
      {"id": "m2", "name": "Beef Tacos", "category": "Mexican", "price": 250.0, "image": "assets/images/placeholder-food.png"},
      {"id": "m3", "name": "Cheese Quesadilla", "category": "Mexican", "price": 200.0, "image": "assets/images/placeholder-food.png"},
      {"id": "m4", "name": "Loaded Nachos", "category": "Mexican", "price": 280.0, "image": "assets/images/placeholder-food.png"},
    ];

    // Push Cuisines
    for (var c in cuisines) {
      // Thêm .toString() vào sau c['name']
      await _db.collection('CUISINES').doc(c['name'].toString()).set(c);
    }
    
    // Push Foods
    for (var f in foods) {
      // Thêm .toString() vào sau f['id']
      await _db.collection('FOODS').doc(f['id'].toString()).set(f);
    }
    
  }

  // Hàm lưu Đơn hàng lên Firebase
  Future<void> placeOrder(String userId, double total, List<dynamic> items) {
    return _db.collection('ORDERS').add({
      'userId': userId,
      'total': total,
      'items': items,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}