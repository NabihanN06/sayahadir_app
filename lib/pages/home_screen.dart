import 'package:sayahadir_app/controllers/history_controller.dart';
import 'package:sayahadir_app/services/user_service.dart';
import 'package:sayahadir_app/widgets/attendance_history.dart';
import 'package:sayahadir_app/widgets/main_card.dart';
import 'package:sayahadir_app/widgets/profile_info.dart';
import 'package:sayahadir_app/widgets/theme_toggle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final UserService userService = Get.find<UserService>();
  final HistoryController _historyController = Get.put(HistoryController());

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark 
          ? const Color(0xFF121212) 
          : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'SayaHadir!',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          ThemeToggle(), 
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 16),
            child: GestureDetector(
              onTap: () {
                Get.bottomSheet(
                  ProfileInfo(userService: userService),
                  backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                );
              },
              child: CircleAvatar(
                radius: 18,
                backgroundColor: isDark
                    ? Colors.white.withOpacity(0.15)
                    : Theme.of(context).primaryColor.withOpacity(0.1),
                child: Icon(
                  Icons.person_rounded,
                  color: isDark 
                      ? Colors.white 
                      : Theme.of(context).primaryColor,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await _historyController.loadData();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              
              const SizedBox(height: 24),
              
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: isDark 
                          ? Colors.black.withOpacity(0.4) 
                          : Colors.grey.withOpacity(0.15),
                      blurRadius: 20,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Maincard(userService: userService),
              ),
              
              const SizedBox(height: 32),
              
              const AttendanceHistory(),
              
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}