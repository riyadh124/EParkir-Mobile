import 'package:e_ticket_apps/app/service/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  //TODO: Implement RegisterController

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final vehicleNumberController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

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

  void submitRegister() async {
    if (formKey.currentState!.validate()) {
      // Simulasi pendaftaran
      var response = await registerUser(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        vehicleNumber: vehicleNumberController.text,
      );

      // Response dari server
      print("response Register: $response");

      if (response['message'] == 'Registrasi berhasil') {
        Get.snackbar('Berhasil', 'Akun berhasil dibuat, silahkan login',
            backgroundColor: Colors.green, colorText: Colors.white);
        Get.offAllNamed('/login');
      } else {
        Get.snackbar('Gagal', response['errors'].toString(),
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    }
  }
}
