import 'package:e_ticket_apps/app/data/UserProfile.dart';
import 'package:e_ticket_apps/app/modules/Profil/controllers/profil_controller.dart';
import 'package:e_ticket_apps/app/service/data_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DashboardPetugasProfileController extends GetxController {
  //TODO: Implement DashboardPetugasProfileController
  GetStorage box = GetStorage();

  final isLoading = false.obs;
  final historyItems = <BalanceHistoryItem>[].obs;

  final userProfile = Rxn<UserProfile>();
  final isLoadingProfile = false.obs;

  void loadUserProfile() async {
    try {
      isLoadingProfile.value = true;
      final result = await getUserProfile();
      userProfile.value = result;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingProfile.value = false;
    }
  }

  void loadHistory() async {
    try {
      isLoading.value = true;
      final data = await getBalanceHistory();
      historyItems.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  String formatRupiah(int amount) {
    return "Rp " +
        amount.toString().replaceAllMapped(
              RegExp(r'\B(?=(\d{3})+(?!\d))'),
              (match) => '.',
            );
  }

  @override
  void onInit() {
    super.onInit();
    final user = box.read('user');
    print("User: $user");
    loadHistory();
    loadUserProfile();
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
