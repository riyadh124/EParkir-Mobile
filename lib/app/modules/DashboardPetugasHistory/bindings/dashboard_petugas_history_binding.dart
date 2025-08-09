import 'package:get/get.dart';

import '../controllers/dashboard_petugas_history_controller.dart';

class DashboardPetugasHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardPetugasHistoryController>(
      () => DashboardPetugasHistoryController(),
    );
  }
}
