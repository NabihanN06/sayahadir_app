import 'package:sayahadir_app/controllers/auth_controller.dart';
import 'package:sayahadir_app/widgets/theme_toggle.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, actions: [ThemeToggle()]),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Form(
            key: authController.registerFormKey,
            child: Column(
              children: [
                Icon(Icons.person_add_rounded, size: 80, color: isDark ? Colors.blueAccent : Theme.of(context).primaryColor),
                const SizedBox(height: 24),
                Text('Buat Akun', 
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: isDark ? Colors.white : Colors.black87)),
                const SizedBox(height: 40),
                
                _buildField(context, authController.nameController, 'Nama Lengkap', Icons.person_outline),
                const SizedBox(height: 20),
                _buildField(context, authController.emailController, 'Email', Icons.email_outlined, kType: TextInputType.emailAddress),
                const SizedBox(height: 20),
                
                Obx(() => _buildField(
                  context,
                  authController.passwordController, 'Password', Icons.lock_outline,
                  isObscure: authController.isPasswordHidden,
                  suffix: IconButton(
                    icon: Icon(authController.isPasswordHidden ? Icons.visibility_off : Icons.visibility, color: isDark ? Colors.white70 : null),
                    onPressed: authController.togglePasswordVisibility,
                  ),
                )),
                const SizedBox(height: 32),
                
                Obx(() => SizedBox(
                  width: double.infinity, height: 56,
                  child: FilledButton(
                    onPressed: authController.isLoading ? null : authController.register,
                    style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    child: authController.isLoading 
                      ? const CircularProgressIndicator(color: Colors.white) 
                      : const Text('Daftar Sekarang', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                )),
                const SizedBox(height: 24),
                RichText(
                  text: TextSpan(
                    text: 'Sudah punya akun? ',
                    style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
                    children: [
                      TextSpan(
                        text: 'Login',
                        style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.blueAccent : Theme.of(context).primaryColor),
                        recognizer: TapGestureRecognizer()..onTap = () => Get.back(),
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

  Widget _buildField(BuildContext context, TextEditingController ctrl, String label, IconData icon, {bool isObscure = false, Widget? suffix, TextInputType? kType}) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: ctrl, obscureText: isObscure, keyboardType: kType,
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