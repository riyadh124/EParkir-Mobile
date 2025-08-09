import 'package:e_ticket_apps/app/modules/Dashboard/views/dashboard_view.dart';
import 'package:e_ticket_apps/app/modules/DashboardPetugasHome/views/dashboard_petugas_home_view.dart';
import 'package:e_ticket_apps/app/modules/Register/views/register_view.dart';
import 'package:e_ticket_apps/app/modules/home/views/home_view.dart';
import 'package:e_ticket_apps/app/service/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final box = GetStorage();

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

  void submitLogin() async {
    if (formKey.currentState!.validate()) {
      // Validasi sukses, lanjutkan login

      print('Email: ${emailController.text}');
      print('Password: ${passwordController.text}');

      var response = await loginUser(
        email: emailController.text,
        password: passwordController.text,
      );

      // Response dari server
      try {
        print("response Login: $response");
        if (response['message'] == 'Login berhasil') {
          Get.snackbar('Berhasil', 'Login berhasil',
              backgroundColor: Colors.green, colorText: Colors.white);
          box.write('token', response['token']);
          box.write('user', response['user']);

          if (response['user']['role'] != 'user') {
            Get.offAll(() => DashboardPetugasHomeView());
          } else {
            Get.offAll(() => DashboardView());
          }
        } else {
          Get.snackbar('Gagal', response['message'].toString(),
              backgroundColor: Colors.red, colorText: Colors.white);
        }
      } catch (e) {
        Get.snackbar('Gagal', e.toString(),
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } else {
      // Jika validasi gagal
      Get.snackbar('Gagal', 'Email atau password tidak valid',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void redirectRegister() {
    Get.to(() => RegisterView());
  }
}
