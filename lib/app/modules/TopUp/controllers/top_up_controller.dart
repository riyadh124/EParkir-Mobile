import 'package:e_ticket_apps/app/modules/Profil/controllers/profil_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http_parser/http_parser.dart';

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class TopUpController extends GetxController {
  //TODO: Implement TopUpController

  final amountController = TextEditingController();
  final isLoading = false.obs;
  final selectedImage = Rx<File?>(null);

  String? token;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> pickProofImage() async {
    final picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery);
    if (result != null) {
      selectedImage.value = File(result.path);
    }
  }

  Future<void> submitTopup() async {
    final amount = int.tryParse(amountController.text);
    if (amount == null || selectedImage.value == null) {
      Get.snackbar('Gagal', 'Masukkan jumlah & pilih gambar.',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;

    var token = GetStorage().read('token');
    if (token == null) {
      Get.snackbar("Gagal", "Token tidak ditemukan",
          backgroundColor: Colors.red.shade100);
      return;
    }

    final uri = Uri.parse(
        'https://deepskyblue-clam-224533.hostingersite.com/api/topup');
    final request = http.MultipartRequest('POST', uri)
      ..headers.addAll({
        'Authorization': 'Bearer $token',
        // 'Accept': 'application/json',
      })
      ..fields['amount'] = amount.toString()
      ..files.add(await http.MultipartFile.fromPath(
        'proof', // ⬅️ Nama form field WAJIB 'proof'
        selectedImage.value!.path,
        contentType: MediaType('image', 'jpeg'), // atau 'png' jika .png
      ));

    final response = await request.send();
    final resBody = await response.stream.bytesToString();

    print("Status: ${response.statusCode}");
    print("Response Topup: $resBody");

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.back();
      Get.snackbar('Sukses', 'Topup berhasil dikirim.',
          backgroundColor: Colors.green.shade700, colorText: Colors.white);

      ProfilController profilController = Get.find();
      profilController.loadUserProfile();
      profilController.loadHistory();

      isLoading.value = false;
    } else {
      Get.snackbar('Gagal', 'Topup gagal: $resBody',
          backgroundColor: Colors.red, colorText: Colors.white);
      isLoading.value = false;
    }
  }
}
