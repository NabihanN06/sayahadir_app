import 'package:sayahadir_app/controllers/enroll_controller.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EnrollScreen extends StatelessWidget {
  EnrollScreen({super.key});

  final EnrollController controller = Get.put(EnrollController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Daftar Wajah',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (!controller.isCameraInitialized.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            CameraPreview(controller.cameraController),
            
            // Overlay Hitam Transparan
            Container(
              color: Colors.black.withOpacity(0.2),
            ),

            // Bingkai Scan Wajah (Sama dengan Attendance)
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.7,
                height: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(150),
                ),
              ),
            ),

            // Instruksi Teks (Diturunkan posisinya)
            Positioned(
              top: MediaQuery.of(context).size.height * 0.75, // Lebih turun
              left: 0,
              right: 0,
              child: const Center(
                child: Text(
                  "Posisikan wajah di dalam bingkai",
                  style: TextStyle(
                    color: Colors.white, 
                    fontWeight: FontWeight.w500,
                    shadows: [Shadow(blurRadius: 5, color: Colors.black)],
                  ),
                ),
              ),
            ),

            // Tombol Capture (Sama dengan Attendance Screen)
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: controller.captureAndEnrollFace,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      color: Colors.black,
                      size: 32,
                    ),
                  ),
                ),
              ),
            ),

            // Loading Overlay
            if (controller.isProcessing.value)
              Container(
                color: Colors.black87,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(color: Colors.white),
                      const SizedBox(height: 24),
                      Text(
                        controller.feedbackMessage.value,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}