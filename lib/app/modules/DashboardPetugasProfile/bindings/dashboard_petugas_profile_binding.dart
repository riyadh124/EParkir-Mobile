import 'package:get/get.dart';

import '../controllers/dashboard_petugas_profile_controller.dart';

class DashboardPetugasProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardPetugasProfileController>(
      () => DashboardPetugasProfileController(),
    );
  }
}
