import 'package:fitvi_app/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends GetView<LoginController> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Login",
                        style: TextStyle(
                          color: Color(0xFF1abc9c),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Bem vindo de volta, faço login para acessar sua conta",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade500),
                      )
                    ],
                  ),
                ),
                TextField(
                  controller: controller.email,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Color.fromARGB(255, 232, 252, 248),
                    hintText: "Email",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 232, 252, 248),
                      ), // quando não está focado
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFF1abc9c),
                      ), // quando não está focado
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: controller.password,
                  decoration: const InputDecoration(
                    fillColor: Color.fromARGB(255, 232, 252, 248),
                    filled: true,
                    hintText: "Senha",
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 232, 252, 248),
                      ), // quando não está focado
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xFF1abc9c),
                      ), // quando não está focado
                    ),
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Esqueceu a senha?",
                      style: TextStyle(
                        color: Color(0xFF1abc9c),
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 30),
                Obx(() {
                  return ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.login(),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      backgroundColor: const Color(0xFF1abc9c),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : const Text(
                            "Acessar",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                  );
                }),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => Get.toNamed('/signup'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Criar conta",
                    style: TextStyle(
                      color: Color(0xFF1abc9c),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Ou acesse com",
                  style: TextStyle(color: Colors.grey.shade400),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.facebook),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.apple),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F4FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.email),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
