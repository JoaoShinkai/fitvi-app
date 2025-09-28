import 'dart:convert';

import 'package:fitvi_app/model/user_model.dart';
import 'package:fitvi_app/repository/i_user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final IUserRepository _userRepository;

  LoginController(this._userRepository);

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  RxBool isLoading = false.obs;

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }

  void login() async {
    if (email.text.isEmpty) {
      Get.snackbar(
        "O campo email é obrigatório",
        "message",
        backgroundColor: Colors.red.shade500,
      );
      return;
    }

    if (password.text.isEmpty) {
      Get.snackbar(
        "O campo senha é obrigatório",
        "message",
        backgroundColor: Colors.red.shade500,
      );
      return;
    }

    try {
      isLoading.value = true;

      final result = await _userRepository.login(email.text, password.text);

      await UserSecureStorage().setToken(result.authorization.token);
      await UserSecureStorage().setUser(result.user);

      Get.offAllNamed('/trainings');
    } catch (err) {
      print(err);
    } finally {
      isLoading.value = false;
    }
  }
}

class UserSecureStorage {
  final _storage = const FlutterSecureStorage();

  Future<void> setToken(String token) async {
    await _storage.write(key: 'token', value: token);
  }

  Future<void> setUser(UserModel user) async {
    await _storage.write(key: 'user', value: user.toJson());
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<UserModel?> getUser() async {
    final value = await _storage.read(key: 'user');

    if (value != null) {
      final map = jsonDecode(value); // agora será um Map
      return UserModel.fromJson(map);
    }

    return null;
  }
}
