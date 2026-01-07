import 'dart:math' as math;
import 'package:sayahadir_app/controllers/history_controller.dart';
import 'package:sayahadir_app/controllers/theme_controller.dart';
import 'package:sayahadir_app/utils/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class AttendanceHistory extends GetView<HistoryController> {
  const AttendanceHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return controller.obx(
      (state) => Obx(() {
        bool isDark = themeController.themeMode == ThemeMode.dark;
        final colorScheme = Theme.of(context).colorScheme;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : colorScheme.surface,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: isDark 
                        ? Colors.black.withOpacity(0.4) 
                        : colorScheme.shadow.withOpacity(0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                    child: Text(
                      'Riwayat Kehadiran',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state!.length,
                      separatorBuilder: (context, index) => Divider(
                        height: 1,
                        indent: 72,
                        endIndent: 20,
                        color: colorScheme.outlineVariant.withOpacity(0.3),
                      ),
                      itemBuilder: (context, index) {
                        final data = state[index];
                        final isMasuk = data.type.toLowerCase() == 'masuk';

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          onTap: () => _showDetailSheet(context, data, isDark),
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: isMasuk 
                                  ? Colors.green.withOpacity(0.1) 
                                  : colorScheme.secondary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              isMasuk ? Icons.login_rounded : Icons.logout_rounded,
                              color: isMasuk ? Colors.green : colorScheme.secondary,
                              size: 22,
                            ),
                          ),
                          title: Text(
                            data.type,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            Helper.formatDateTime(data.timeStamp.toDate()),
                            style: TextStyle(
                              fontSize: 12,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            size: 22,
                            color: colorScheme.onSurfaceVariant.withOpacity(0.5),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
      onLoading: const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      ),
      onEmpty: const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text('Belum ada riwayat'),
        ),
      ),
    );
  }

  void _showDetailSheet(BuildContext context, dynamic data, bool isDark) {
    final colorScheme = Theme.of(context).colorScheme;
    final LatLng location = LatLng(data.location.latitude, data.location.longitude);
    
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 45, height: 5,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Detail Kehadiran", 
              style: TextStyle(
                fontSize: 20, 
                fontWeight: FontWeight.bold, 
                color: colorScheme.onSurface
              )
            ),
            const SizedBox(height: 24),
            
            // --- FITUR FLUTTER MAP TETAP DI SINI ---
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 200,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: location,
                    initialZoom: 15.0,
                    interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.sayahadir.app',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: location,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.location_on, color: Colors.red, size: 40),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // ---------------------------------------

            const SizedBox(height: 24),
            _buildDetailRow(context, Icons.straighten_rounded, "Jarak ke Lokasi", "${data.distanceToTargetMeters.toStringAsFixed(2)} meter"),
            const SizedBox(height: 16),
            _buildDetailRow(context, Icons.map_outlined, "Koordinat", "${location.latitude.toStringAsFixed(6)}, ${location.longitude.toStringAsFixed(6)}"),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton.icon(
                onPressed: () => Helper.openMap(data.location),
                icon: const Icon(Icons.directions_rounded),
                label: const Text("Buka Google Maps", style: TextStyle(fontWeight: FontWeight.bold)),
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String label, String value) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.1), 
            borderRadius: BorderRadius.circular(12)
          ),
          child: Icon(icon, size: 20, color: colorScheme.primary),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant)),
            Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: colorScheme.onSurface)),
          ],
        ),
      ],
    );
  }
}