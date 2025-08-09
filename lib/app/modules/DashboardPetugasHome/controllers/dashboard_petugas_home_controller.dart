import 'dart:convert';

import 'package:e_ticket_apps/app/modules/DashboardPetugasHistory/controllers/dashboard_petugas_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';

class DashboardPetugasHomeController extends GetxController {
  //TODO: Implement DashboardPetugasHomeController
  final box = GetStorage();

  final userName = ''.obs;
  final userEmail = ''.obs;
  final isScanning = false.obs;

  @override
  void onInit() {
    super.onInit();
    final user = box.read('user') ?? {};
    userName.value = user['name'] ?? 'Petugas';
    userEmail.value = user['email'] ?? '-';
  }

  void logout() {
    box.erase();
    Get.offAllNamed('/login');
  }

  void startScanQR(BuildContext context) {
    isScanning.value = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => SizedBox(
        height: 350,
        child: Stack(
          children: [
            MobileScanner(
              fit: BoxFit.cover,
              onDetect: (capture) {
                final code = capture.barcodes.first.rawValue;
                if (code != null) {
                  Get.back();
                  isScanning.value = false;
                  checkoutTicket(code);
                }
              },
            ),
            const Center(
              child: Icon(Icons.qr_code_2, size: 80, color: Colors.white),
            )
          ],
        ),
      ),
    ).whenComplete(() => isScanning.value = false);
  }

  void checkoutTicket(String ticketId) {
    // 🔄 panggil API ke backend Laravel di sini
    Get.snackbar("QR Terdeteksi", "Ticket ID: $ticketId",
        backgroundColor: Colors.green.shade100, colorText: Colors.black);

    checkout(ticketId);
  }

  final isLoading = false.obs;
  final checkoutLogs = <Map<String, dynamic>>[].obs;

  Future<void> checkout(String ticketId,
      {String paymentType = 'balance'}) async {
    try {
      isLoading.value = true;
      final token = GetStorage().read('token');

      final response = await http.post(
        Uri.parse(
            'https://deepskyblue-clam-224533.hostingersite.com/api/admin/parking/checkout'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'ticket_id': ticketId,
          'payment_type': paymentType,
        }),
      );

      final body = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Get.snackbar("Sukses", body['message'] ?? 'Checkout berhasil',
            backgroundColor: Colors.green, colorText: Colors.white);

        DashboardPetugasHistoryController dashboardPetugasHistoryController =
            Get.find<DashboardPetugasHistoryController>();
        await dashboardPetugasHistoryController.fetchCheckoutLogs();
      } else if (response.statusCode == 422 && body['allow_cash'] == true) {
        // saldo tidak cukup
        Get.defaultDialog(
          title: "Saldo Tidak Cukup",
          middleText: "Gunakan pembayaran tunai?",
          textConfirm: "Bayar Tunai",
          textCancel: "Batal",
          onConfirm: () {
            Get.back();
            checkout(ticketId, paymentType: 'cash');
          },
        );
      } else {
        Get.snackbar("Gagal", body['message'] ?? 'Gagal checkout',
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan saat scan QR",
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
