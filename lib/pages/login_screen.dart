import 'package:sayahadir_app/controllers/auth_controller.dart';
import 'package:sayahadir_app/core/routes.dart';
import 'package:sayahadir_app/utils/helper.dart';
import 'package:sayahadir_app/utils/validator.dart';
import 'package:sayahadir_app/widgets/theme_toggle.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        actions: [ThemeToggle()],
        actionsPadding: const EdgeInsets.only(right: 16),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: authController.loginFormKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.lock_person_rounded,
                  size: 80,
                  color: isDark ? Colors.blueAccent : Theme.of(context).primaryColor,
                ),
                const SizedBox(height: 24),
                Text(
                  'Selamat Datang',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Silakan masuk ke akun Anda',
                  style: TextStyle(
                    // Memastikan teks deskripsi tidak terlalu redup di mode gelap
                    color: isDark ? Colors.white70 : Colors.black54,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 48),

                _buildTextField(
                  context,
                  controller: authController.emailController,
                  label: 'Email',
                  icon: Icons.email_outlined,
                  validator: (v) => Validator.email(v),
                ),
                const SizedBox(height: 20),

                Obx(() => _buildTextField(
                  context,
                  controller: authController.passwordController,
                  label: 'Password',
                  icon: Icons.lock_outline_rounded,
                  isObscure: authController.isPasswordHidden,
                  validator: (v) => Validator.password(v),
                  suffix: IconButton(
                    onPressed: authController.togglePasswordVisibility,
                    icon: Icon(
                      authController.isPasswordHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: isDark ? Colors.white70 : null,
                    ),
                  ),
                )),
                const SizedBox(height: 32),

                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: authController.isLoading ? null : authController.login,
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: authController.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Masuk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                )),
                const SizedBox(height: 24),
                RichText(
                  text: TextSpan(
                    text: 'Belum punya akun? ',
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                    children: [
                      TextSpan(
                        text: 'Daftar Sekarang',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.blueAccent : Theme.of(context).primaryColor,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () => Get.toNamed(AppRouter.register),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isObscure = false,
    String? Function(String?)? validator,
    Widget? suffix,
  }) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isObscure,
      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDark ? Colors.white60 : Colors.black54),
        prefixIcon: Icon(icon, color: isDark ? Colors.white70 : Colors.black45),
        suffixIcon: suffix,
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
  }
}