import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../providers/cart_provider.dart';
import '../../services/firestore_service.dart';

class MenuScreen extends StatelessWidget {
  final FirestoreService _db = FirestoreService();

  @override
  Widget build(BuildContext context) {
    final String categoryName = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white, elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back_ios, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text(categoryName, style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [IconButton(icon: Icon(Icons.shopping_cart, color: Colors.black), onPressed: () => Navigator.pushNamed(context, '/cart'))],
      ),
      // LẤY DỮ LIỆU TỪ FIREBASE
      body: StreamBuilder<QuerySnapshot>(
        stream: _db.getFoodsByCategory(categoryName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) return Center(child: Text("Hiện chưa có món ăn cho loại này"));

          final filteredFoods = snapshot.data!.docs;

          return ListView.builder(
            padding: EdgeInsets.all(10),
            itemCount: filteredFoods.length,
            itemBuilder: (ctx, i) {
              final food = filteredFoods[i].data() as Map<String, dynamic>;
              return Card(
                margin: EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(food['image'] ?? 'assets/images/placeholder-food.png', height: 150, width: double.infinity, fit: BoxFit.contain),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(food['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red[900])),
                              Text(food['category'].toString().toLowerCase(), style: TextStyle(color: Colors.orange[800])),
                            ],
                          ),
                          Text("₹ ${food['price']}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green[700])),
                        ],
                      ),
                      Divider(),
                      TextButton(
                        onPressed: () {
                          Provider.of<CartProvider>(context, listen: false).addItem(filteredFoods[i].id, food['name'], (food['price'] as num).toDouble());
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đã thêm ${food['name']} vào giỏ hàng!"), duration: Duration(seconds: 1)));
                        },
                        child: Text("ADD TO CART", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}