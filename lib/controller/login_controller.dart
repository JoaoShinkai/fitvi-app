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
  RxBool passwordVisible = false.obs;
  RxBool isCheckingSession = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkExistingSession();
  }

  void _checkExistingSession() async {
    final token = await UserSecureStorage().getToken();
    if (token == null) {
      isCheckingSession.value = false;
      return;
    }

    try {
      final result = await _userRepository.me(token);
      await UserSecureStorage().setUser(result.user);
      Get.offAllNamed('/trainings');
    } catch (_) {
      // Token inválido ou expirado — permanece na tela de login
    } finally {
      isCheckingSession.value = false;
    }
  }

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
        "",
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
      return;
    }

    if (password.text.isEmpty) {
      Get.snackbar(
        "O campo senha é obrigatório",
        "",
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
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
      Get.snackbar(
        "Erro ao fazer login",
        err.toString(),
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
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
      final map = jsonDecode(value);
      return UserModel.fromJson(map);
    }

    return null;
  }
}
