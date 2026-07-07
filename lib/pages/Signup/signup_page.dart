import 'package:fitvi_app/controller/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);
const _fieldFill = Color(0xFFE8FDF8);

class SignUpPage extends GetView<SignUpController> {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 48),
              // Logo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: _primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.fitness_center, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 16),
              const Text(
                "Crie sua conta",
                style: TextStyle(
                  color: _primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Comece a criar e gerenciar seus treinos",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
              ),
              const SizedBox(height: 32),
              // Nome
              TextField(
                controller: controller.name,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: _fieldFill,
                  labelText: "Nome",
                  prefixIcon: Icon(Icons.person_outline, color: _primary),
                  floatingLabelStyle: TextStyle(color: _primary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _fieldFill),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _fieldFill),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _primary, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Email
              TextField(
                controller: controller.email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: _fieldFill,
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email_outlined, color: _primary),
                  floatingLabelStyle: TextStyle(color: _primary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _fieldFill),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _fieldFill),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                    borderSide: BorderSide(color: _primary, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Senha
              Obx(() => TextField(
                    controller: controller.password,
                    obscureText: !controller.passwordVisible.value,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: _fieldFill,
                      labelText: "Senha",
                      prefixIcon: const Icon(Icons.lock_outline, color: _primary),
                      floatingLabelStyle: const TextStyle(color: _primary),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.passwordVisible.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey.shade500,
                        ),
                        onPressed: () => controller.passwordVisible.toggle(),
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _fieldFill),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _fieldFill),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _primary, width: 1.5),
                      ),
                    ),
                  )),
              const SizedBox(height: 16),
              // Confirmar senha
              Obx(() => TextField(
                    controller: controller.confirmPassword,
                    obscureText: !controller.confirmPasswordVisible.value,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: _fieldFill,
                      labelText: "Confirmar senha",
                      prefixIcon: const Icon(Icons.lock_outline, color: _primary),
                      floatingLabelStyle: const TextStyle(color: _primary),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.confirmPasswordVisible.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey.shade500,
                        ),
                        onPressed: () => controller.confirmPasswordVisible.toggle(),
                      ),
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _fieldFill),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _fieldFill),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(color: _primary, width: 1.5),
                      ),
                    ),
                  )),
              const SizedBox(height: 28),
              // Botão cadastrar
              Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value ? null : controller.register,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: _primary,
                      disabledBackgroundColor: _primary.withValues(alpha: 0.6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            "Cadastrar",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  )),
              const SizedBox(height: 16),
              // Já tenho conta
              TextButton(
                onPressed: () => Get.back(),
                child: const Text.rich(
                  TextSpan(
                    text: "Já possui uma conta? ",
                    style: TextStyle(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Fazer login",
                        style: TextStyle(
                          color: _primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
