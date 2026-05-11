import 'package:flutter/material.dart';

class PaymentSuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Payment Complete", style: TextStyle(color: Colors.red)), // 
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Payment Successful", style: TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)), // 
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check, color: Colors.green, size: 100),
            ),
            SizedBox(height: 30),
            Text("Your payment has been approved!", style: TextStyle(color: Colors.green, fontSize: 16)), // 
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Quay về màn hình đầu tiên (Home/Login)
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                side: BorderSide(color: Colors.grey),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: Text("Back to Home", style: TextStyle(color: Colors.black, fontSize: 16)), // 
            )
          ],
        ),
      ),
    );
  }
}