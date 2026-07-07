import 'package:fitvi_app/controller/login_controller.dart';
import 'package:fitvi_app/repository/i_user_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final IUserRepository _userRepository;

  SignUpController(this._userRepository);

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  RxBool isLoading = false.obs;
  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;

  @override
  void onClose() {
    name.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.onClose();
  }

  Future<void> register() async {
    if (name.text.isEmpty) {
      Get.snackbar(
        "O campo nome é obrigatório",
        "",
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
      return;
    }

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

    if (confirmPassword.text.isEmpty) {
      Get.snackbar(
        "O campo confirmar senha é obrigatório",
        "",
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
      return;
    }

    if (password.text != confirmPassword.text) {
      Get.snackbar(
        "As senhas não coincidem",
        "",
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final result = await _userRepository.register(
        name.text,
        email.text,
        password.text,
      );

      await UserSecureStorage().setToken(result.authorization.token);
      await UserSecureStorage().setUser(result.user);

      Get.offAllNamed('/trainings');
    } catch (err) {
      Get.snackbar(
        "Erro ao cadastrar",
        err.toString(),
        backgroundColor: Colors.red.shade500,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
