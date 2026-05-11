import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:giuaky_tranvanluan_nguyendongphat/screens/home_screen.dart';
import 'firebase_options.dart'; // File này do FlutterFire CLI tự tạo ra ở Bước 2
import 'providers/auth_provider.dart'; // Thêm dòng này
// Import các file của bạn
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/login_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/payment_success_screen.dart';
import 'screens/menu_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()), // Thêm provider này
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Restaurant App',
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(), // THÊM DÒNG NÀY
        '/menu': (context) => MenuScreen(), // THÊM DÒNG NÀY
        '/cart': (context) => CartScreen(),
        '/payment-success': (context) => PaymentSuccessScreen(),
      },
    );
  }
}