import 'package:get/get.dart';

import '../controllers/dashboard_petugas_home_controller.dart';

class DashboardPetugasHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardPetugasHomeController>(
      () => DashboardPetugasHomeController(),
    );
  }
}
