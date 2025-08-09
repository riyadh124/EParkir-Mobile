import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class DashboardPetugasHistoryController extends GetxController {
  //TODO: Implement DashboardPetugasHistoryController
  final checkoutLogs = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCheckoutLogs();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> fetchCheckoutLogs() async {
    try {
      final token = GetStorage().read('token');
      final response = await http.get(
        Uri.parse(
            'https://deepskyblue-clam-224533.hostingersite.com/api/admin/parking/history'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );
      final data = jsonDecode(response.body);
      checkoutLogs.assignAll(data['data']);
      print("checkoutLogs: $checkoutLogs");
    } catch (e) {
      print("err: $e");

      Get.snackbar("Error", "Gagal mengambil riwayat checkout");
    }
  }
}
