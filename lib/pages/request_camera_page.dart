import 'package:sayahadir_app/controllers/req_camera_controller.dart';
import 'package:sayahadir_app/widgets/theme_toggle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class RequestCameraPage extends StatelessWidget {
  final String nextRoute;
  RequestCameraPage({super.key, required this.nextRoute});

  final ReqCameraController controller = Get.put(ReqCameraController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark 
          ? const Color(0xFF121212) 
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        actions: [ThemeToggle()],
        actionsPadding: const EdgeInsets.only(right: 16),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ilustrasi Ikon dengan efek Circle Backdrop
              Obx(() {
                bool isGranted = controller.cameraPermissionStatus.value == PermissionStatus.granted;
                return Container(
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: isGranted 
                        ? Colors.green.withOpacity(0.1) 
                        : Theme.of(context).primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.camera_enhance_rounded,
                    size: 80,
                    color: isGranted ? Colors.green : Theme.of(context).primaryColor,
                  ),
                );
              }),
              const SizedBox(height: 48),
              
              const Text(
                "Akses Kamera",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              
              Obx(() => Text(
                controller.feedbackMessage.value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
                  fontSize: 16,
                  height: 1.5,
                ),
              )),
              const SizedBox(height: 60),
              
              // Tombol Aksi Modern
              Obx(() => SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: () => controller.next(nextRoute),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    controller.cameraPermissionStatus.value == PermissionStatus.granted
                        ? "Lanjutkan"
                        : "Berikan Izin Kamera",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}