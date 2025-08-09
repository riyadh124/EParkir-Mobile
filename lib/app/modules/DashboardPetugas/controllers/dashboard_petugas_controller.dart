import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DashboardPetugasController extends GetxController {
  //TODO: Implement DashboardPetugasController
   final tabIndex = 0.obs;
  final petugasName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final box = GetStorage();
    petugasName.value = box.read('user')['name'] ?? 'Petugas';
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
