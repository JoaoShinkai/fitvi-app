import 'package:fitvi_app/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);
const _fieldFill = Color(0xFFE8FDF8);

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() {
          if (controller.isCheckingSession.value) {
            return const _LoginSkeleton();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                // Logo
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: _primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.fitness_center,
                      color: Colors.white, size: 36),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Fitvi",
                  style: TextStyle(
                    color: _primary,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Bem vindo de volta",
                  style:
                      TextStyle(color: Colors.grey.shade500, fontSize: 14),
                ),
                const SizedBox(height: 40),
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
                        prefixIcon: const Icon(Icons.lock_outline,
                            color: _primary),
                        floatingLabelStyle:
                            const TextStyle(color: _primary),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.passwordVisible.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.grey.shade500,
                          ),
                          onPressed: () =>
                              controller.passwordVisible.toggle(),
                        ),
                        border: const OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: _fieldFill),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(12)),
                          borderSide: BorderSide(color: _fieldFill),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderRadius:
                              BorderRadius.all(Radius.circular(12)),
                          borderSide:
                              BorderSide(color: _primary, width: 1.5),
                        ),
                      ),
                    )),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Esqueceu a senha?",
                      style: TextStyle(
                          color: _primary, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Botão acessar
                Obx(() => ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.login,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        backgroundColor: _primary,
                        disabledBackgroundColor:
                            _primary.withValues(alpha: 0.6),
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
                              "Acessar",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    )),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => Get.toNamed('/signup'),
                  child: const Text.rich(
                    TextSpan(
                      text: "Não tem uma conta? ",
                      style: TextStyle(color: Colors.grey),
                      children: [
                        TextSpan(
                          text: "Criar conta",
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
          );
        }),
      ),
    );
  }
}

// ── Skeleton ──────────────────────────────────────────────────────────────────

class _LoginSkeleton extends StatefulWidget {
  const _LoginSkeleton();

  @override
  State<_LoginSkeleton> createState() => _LoginSkeletonState();
}

class _LoginSkeletonState extends State<_LoginSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
    _shimmer = CurvedAnimation(parent: _anim, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (_, __) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              // Logo placeholder
              _bone(width: 72, height: 72, radius: 20),
              const SizedBox(height: 16),
              _bone(width: 80, height: 22, radius: 8),
              const SizedBox(height: 10),
              _bone(width: 160, height: 14, radius: 8),
              const SizedBox(height: 40),
              // Campo email
              _bone(width: double.infinity, height: 56, radius: 12),
              const SizedBox(height: 16),
              // Campo senha
              _bone(width: double.infinity, height: 56, radius: 12),
              const SizedBox(height: 16),
              // Link esqueceu senha
              Align(
                alignment: Alignment.centerRight,
                child: _bone(width: 130, height: 14, radius: 8),
              ),
              const SizedBox(height: 20),
              // Botão
              _bone(width: double.infinity, height: 52, radius: 12),
              const SizedBox(height: 20),
              // Criar conta
              _bone(width: 180, height: 14, radius: 8),
            ],
          ),
        );
      },
    );
  }

  Widget _bone({
    required double width,
    required double height,
    required double radius,
  }) {
    final t = _shimmer.value;
    final baseColor = Colors.grey.shade200;
    final highlightColor = Colors.grey.shade100;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment(-1 + 2 * t - 0.5, 0),
          end: Alignment(-1 + 2 * t + 0.5, 0),
          colors: [baseColor, highlightColor, baseColor],
        ),
      ),
    );
  }
}
