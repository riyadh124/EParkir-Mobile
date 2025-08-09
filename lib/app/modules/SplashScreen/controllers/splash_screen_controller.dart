import 'package:e_ticket_apps/app/modules/Dashboard/views/dashboard_view.dart';
import 'package:e_ticket_apps/app/modules/DashboardPetugas/views/dashboard_petugas_view.dart';
import 'package:e_ticket_apps/app/modules/DashboardPetugasHome/views/dashboard_petugas_home_view.dart';
import 'package:e_ticket_apps/app/modules/Login/views/login_view.dart';
import 'package:e_ticket_apps/app/modules/home/views/home_view.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashScreenController extends GetxController {
  //TODO: Implement SplashScreenController
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();

    var token = box.read('token');
    var user = box.read('user');

    print("Token: $token");
    print("user: $user");

    Future.delayed(Duration(seconds: 3), () {
      if (token != null) {
        // Jika token ada, arahkan ke halaman Home
        if (user != null) {
          var role = user['role'];
          if (role != 'user') {
            Get.offAll(() => DashboardPetugasHomeView());
          } else {
            Get.offAll(() => DashboardView());
          }
        } else {
          Get.offAll(() => LoginView());
        }
      } else {
        // Jika token tidak ada, arahkan ke halaman Login
        Get.offAll(() => LoginView());
      }
    });
  }

  redirectHome() {
    Get.offAll(() => LoginView());
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
