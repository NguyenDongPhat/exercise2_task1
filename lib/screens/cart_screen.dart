import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart", style: TextStyle(color: Colors.red)), 
        leading: IconButton(icon: Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context))
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (ctx, i) {
                final item = cart.items.values.toList()[i];
                return ListTile(
                  title: Text(item.name, style: TextStyle(color: Colors.red)),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: Icon(Icons.remove), onPressed: () => cart.updateQuantity(item.id, -1)),
                    Text("${item.quantity}"),
                    IconButton(icon: Icon(Icons.add), onPressed: () => cart.updateQuantity(item.id, 1)),
                    Text("₹${item.price * item.quantity}")
                  ]),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey[300]!))),
            child: Column(
              children: [
                _buildRow("Items Total", "₹${cart.subTotal}"),
                _buildRow("Offer Discount", "-₹${cart.discount}"),
                _buildRow("Taxes (8%)", "₹${cart.tax.toStringAsFixed(2)}"),
                _buildRow("Delivery Charges", "₹${cart.deliveryFee}"),
                Divider(),
                _buildRow("Total Pay", "₹${cart.totalPay.toStringAsFixed(2)}", isBold: true),
                SizedBox(height: 10),
                Row(children: [
                  Expanded(
                    child: Container(
                      height: 50, 
                      color: Colors.grey[200], 
                      child: Center(child: Text("₹${cart.totalPay.toStringAsFixed(2)}", style: TextStyle(color: Colors.red)))
                    )
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () async {
                        if (cart.items.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Giỏ hàng đang trống!")));
                          return;
                        }
                        
                        final userEmail = Provider.of<AuthProvider>(context, listen: false).user?.email ?? "Khách vãng lai";

                        await cart.checkOut(userEmail);

                        if (!context.mounted) return;
                        Navigator.pushNamed(context, '/payment-success');
                      },
                      child: Container(
                        height: 50, 
                        color: Colors.green[700], 
                        child: Center(child: Text("Proceed To Pay", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))
                      ),
                    ),
                  ),
                ])
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
      ]),
    );
  }
}