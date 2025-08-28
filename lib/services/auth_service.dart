import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 註冊新使用者
  Future<User?> signUp(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      // 處理錯誤,例如 email 格式不正確、密碼太弱等
      print('註冊失敗:${e.message}');
      return null;
    }
  }

  // 登入使用者
  Future<User?> signIn(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      print('登入失敗:${e.message}');
      return null;
    }
  }

  // 登出
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // 取得當前使用者
  Stream<User?> get user {
    return _auth.authStateChanges();
  }
}
