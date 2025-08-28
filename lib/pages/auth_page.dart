import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_web_password_system/pages/home_page.dart';
import 'package:flutter_web_password_system/pages/login_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // 如果使用者已經登入
          if (snapshot.hasData) {
            return const HomePage();
          } else {
            // 如果使用者未登入
            return const LoginPage();
          }
        },
      ),
    );
  }
}
