import 'dart:convert';

import 'package:e_ticket_apps/app/data/ActiveParking.dart';
import 'package:e_ticket_apps/app/modules/Profil/controllers/profil_controller.dart';
import 'package:e_ticket_apps/app/service/data_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanController extends GetxController {
  //TODO: Implement ScanController
  Rx<ActiveParking?> activeParking = Rx<ActiveParking?>(null);
  RxBool isLoading = false.obs;

  Future<void> fetchActiveParking() async {
    try {
      isLoading.value = true;

      final token = await GetStorage().read('token');
      final response = await http.get(
        Uri.parse(
            'https://deepskyblue-clam-224533.hostingersite.com/api/parking/active'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final jsonResponse = json.decode(response.body);

      print("jsonResponse: $jsonResponse");

      if (response.statusCode == 200 && jsonResponse['data'] != null) {
        activeParking.value = ActiveParking.fromJson(jsonResponse['data']);
      } else {
        activeParking.value = null;
      }
    } catch (e) {
      print('Error fetching active parking: $e');
      activeParking.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() async {
    super.onInit();
    await fetchUserBalance();
    fetchActiveParking();
  }

  String formatDateTime(DateTime dt) {
    return DateFormat('dd MMM yyyy, HH:mm').format(dt);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  final userBalance = 0.obs;

  Future<void> fetchUserBalance() async {
    // panggil /api/user/profile dan ambil balance
    try {
      final result = await getUserProfile();
      userBalance.value = result.balance;
      // userBalance.value = 0;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {}
  }

  RxBool isScanning = false.obs;

  void startScanQR(BuildContext context) {
    checkinToParking('2');
    // isScanning.value = true;

    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   builder: (_) => SizedBox(
    //     height: 350,
    //     child: Stack(
    //       children: [
    //         MobileScanner(
    //           fit: BoxFit.cover,
    //           onDetect: (capture) {
    //             final code = capture.barcodes.first.rawValue;
    //             if (code != null) {
    //               Get.back();
    //               isScanning.value = false;
    //               checkinToParking(code);
    //             }
    //           },
    //         ),
    //         const Center(
    //           child: Icon(Icons.qr_code_2, size: 80, color: Colors.white),
    //         )
    //       ],
    //     ),
    //   ),
    // ).whenComplete(() => isScanning.value = false);
  }

  // Future<void> scanQR(context) async {
  //   String barcodeScanRes;
  //   // Platform messages may fail, so we use a try/catch PlatformException.
  //   try {
  //     barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
  //         '#ff6666', 'Cancel', true, ScanMode.QR);
  //     print(barcodeScanRes);
  //   } on PlatformException {
  //     barcodeScanRes = 'Failed to get platform version.';
  //   }

  //   // If the widget was removed from the tree while the asynchronous platform
  //   // message was in flight, we want to discard the reply rather than calling
  //   // setState to update our non-existent appearance.

  //   print("barcodeScanRes : $barcodeScanRes");
  // }

  final isCheckingIn = false.obs;

  Future<void> checkinToParking(String scannedSpotId) async {
    try {
      isCheckingIn.value = true;

      final token = await GetStorage().read('token'); // ambil token login user

      final response = await http.post(
        Uri.parse(
            'https://deepskyblue-clam-224533.hostingersite.com/api/parking/checkin'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'spot_id': scannedSpotId,
        }),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Berhasil", "Check-in parkir berhasil!",
            backgroundColor: Colors.green, colorText: Colors.white);
        // Refresh data aktif
        await fetchActiveParking();
        Get.back(); // Kembali ke halaman utama
      } else {
        Get.snackbar("Gagal", result['message'] ?? 'Gagal check-in',
            backgroundColor: Colors.red, colorText: Colors.white);
        fetchActiveParking();
      }
    } catch (e) {
      Get.snackbar("Error", "Terjadi kesalahan saat check-in",
          backgroundColor: Colors.red, colorText: Colors.white);
      fetchActiveParking();
    } finally {
      isCheckingIn.value = false;
    }
  }
}
