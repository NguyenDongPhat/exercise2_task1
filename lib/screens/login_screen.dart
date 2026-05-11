import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLogin = true; // Biến để switch giữa Đăng nhập / Đăng ký

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

void _submit() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showSnackBar("Vui lòng nhập đầy đủ thông tin");
      return;
    }

    String? error;
    if (isLogin) {
      error = await authProvider.signIn(email, password);
    } else {
      error = await authProvider.signUp(email, password);
    }

    // THÊM DÒNG NÀY: Kiểm tra context trước khi dùng sau lệnh await
    if (!mounted) return;

    if (error != null) {
      _showSnackBar(error);
    } else {
      _showSnackBar(isLogin ? "Đăng nhập thành công!" : "Đăng ký thành công!");
      // Chuyển trang
      Navigator.pushReplacementNamed(context, '/home'); 
    }
  }

  void _forgotPassword() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      _showSnackBar("Vui lòng nhập email vào ô trống trước khi bấm Quên mật khẩu");
      return;
    }
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    String? error = await authProvider.resetPassword(email);
    if (error != null) {
      _showSnackBar(error);
    } else {
      _showSnackBar("Đã gửi email khôi phục mật khẩu. Vui lòng kiểm tra hộp thư!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Restaurant App", style: TextStyle(fontSize: 28, color: Colors.red, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(isLogin ? "Sign In" : "Sign Up", style: TextStyle(fontSize: 20, color: Colors.grey[700])),
            SizedBox(height: 30),
            TextField(controller: emailController, decoration: InputDecoration(hintText: "Test@gmail.com")),
            TextField(controller: passwordController, decoration: InputDecoration(hintText: "********"), obscureText: true),
            
            if (isLogin) // Chỉ hiện Quên MK ở màn Đăng nhập
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _forgotPassword,
                  child: Text("Forgot Password?", style: TextStyle(color: Colors.orange)),
                ),
              ),
            
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isLogin = !isLogin; // Đổi trạng thái UI
                });
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300], minimumSize: Size(double.infinity, 50)),
              child: Text(isLogin ? "Go to Sign Up" : "Back to Sign In", style: TextStyle(color: Colors.black)),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800], minimumSize: Size(double.infinity, 50)),
              child: Text(isLogin ? "Login" : "Sign Up", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}