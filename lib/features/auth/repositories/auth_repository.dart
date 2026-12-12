import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/user.dart';

class AuthRepository {
  final FlutterSecureStorage storage;

  AuthRepository({this.storage = const FlutterSecureStorage()});

  Future<User> login(String email, String password) async {
    if (email != 'student@kbtu.kz' || password != '123456') {
      throw Exception('Invalid email or password');
    }

    const token = 'demo-token';

    await storage.write(key: 'token', value: token);
    await storage.write(key: 'email', value: email);

    return User(email: email, token: token);
  }

  Future<User?> restoreSession() async {
    final token = await storage.read(key: 'token');
    final email = await storage.read(key: 'email');

    if (token == null || email == null) {
      return null;
    }

    return User(email: email, token: token);
  }

  Future<void> logout() async {
    await storage.delete(key: 'token');
    await storage.delete(key: 'email');
  }
}
