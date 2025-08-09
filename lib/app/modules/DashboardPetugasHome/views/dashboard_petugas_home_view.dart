import 'package:e_ticket_apps/app/modules/DashboardPetugas/controllers/dashboard_petugas_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../controllers/dashboard_petugas_home_controller.dart';

class DashboardPetugasHomeView extends GetView<DashboardPetugasHomeController> {
  const DashboardPetugasHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DashboardPetugasHomeController());

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          "Petugas Parkir",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green.shade700,
        actions: [
          IconButton(
            onPressed: c.logout,
            icon: const Icon(
              Icons.logout,
              color: Colors.red,
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Obx(() => ListTile(
                  leading: const Icon(Icons.person, size: 40),
                  title: Text(c.userName.value,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  subtitle: Text(c.userEmail.value),
                )),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed:
                  c.isScanning.value ? null : () => c.startScanQR(context),
              // onPressed: c.isScanning.value
              //     ? null
              //     : () => c.checkoutTicket("PKR-44700"),
              icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
              label: const Text(
                "Scan QR Checkout",
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
