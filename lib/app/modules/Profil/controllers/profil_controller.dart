import 'package:e_ticket_apps/app/data/UserProfile.dart';
import 'package:e_ticket_apps/app/service/data_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

class BalanceHistoryItem {
  final String type; // 'topup' atau 'usage'
  final int amount; // jumlah
  final String status; // approved, pending, rejected
  final String date; // waktu
  final String description; // deskripsi transaksi
  String? paymentMethod; // gambar bukti topup

  BalanceHistoryItem({
    required this.type,
    required this.amount,
    required this.status,
    required this.date,
    required this.description,
    this.paymentMethod,
  });

  factory BalanceHistoryItem.fromJson(Map<String, dynamic> json) {
    return BalanceHistoryItem(
      type: json['type'],
      amount: json['amount'],
      status: json['status'],
      date: json['date'],
      description: json['description'],
      paymentMethod: json['payment_method'],
    );
  }
}

class ProfilController extends GetxController {
  //TODO: Implement ProfilController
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


  String formatTime(String datetime) {
    final dt = DateTime.tryParse(datetime);
    if (dt == null) return "-";
    final dtUtc = DateTime.utc(
      dt.year,
      dt.month,
      dt.day,
      dt.hour,
      dt.minute,
      dt.second,
    );
    return DateFormat("dd MMM yyyy, HH:mm").format(dtUtc.toLocal());
  }
}
