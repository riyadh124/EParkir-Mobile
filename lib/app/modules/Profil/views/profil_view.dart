import 'package:e_ticket_apps/app/modules/Login/views/login_view.dart';
import 'package:e_ticket_apps/app/modules/TopUp/views/top_up_view.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/profil_controller.dart';

class ProfilView extends GetView<ProfilController> {
  ProfilView({super.key});
  final ProfilController c = Get.put(ProfilController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header hijau
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            decoration: const BoxDecoration(
              color: Colors.green, // Warna hijau
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Obx(() {
              final profile = c.userProfile.value;
              if (c.isLoadingProfile.value) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: Colors.white,
                ));
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("EParkir",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      SizedBox(
                        child: IconButton(
                          icon: const Icon(Icons.logout, color: Colors.red),
                          onPressed: () {
                            c.box.erase();
                            Get.offAll(() => LoginView());
                          },
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text("Nama: ${profile!.name}",
                      style: const TextStyle(color: Colors.white70)),
                  Text("Kendaraan: ${profile.vehicleNumber}",
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 16),
                  const Text("Available Balance:",
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 4),
                  Text(
                    "Rp ${NumberFormat.decimalPattern('id_ID').format(profile.balance)}",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Arahkan ke halaman top-up
                        Get.to(() => TopUpView());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Top Up Saldo"),
                    ),
                  )
                ],
              );
            }),
          ),

          // List Riwayat Transaksi
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                    child: CircularProgressIndicator(
                  color: Colors.green,
                ));
              }

              if (controller.historyItems.isEmpty) {
                return const Center(child: Text("Belum ada transaksi."));
              }

              return RefreshIndicator(
                onRefresh: () async {
                  controller.loadHistory();
                  controller.loadUserProfile();
                },
                child: ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: controller.historyItems.length,
                  itemBuilder: (context, index) {
                    final item = controller.historyItems[index];
                    final color = item.type == 'usage'
                        ? Colors.red
                        : item.status == 'pending'
                            ? Colors.orange
                            : item.status == 'approved'
                                ? Colors.green
                                : Colors.grey;

                    final amountPrefix = item.amount < 0 ? "- " : "+ ";

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: color.withOpacity(0.15),
                        child: Icon(
                          item.type == 'topup'
                              ? Icons.account_balance_wallet
                              : Icons.local_parking,
                          color: color,
                        ),
                      ),
                      title: Text(item.description),
                      subtitle: Text(c.formatTime(item.date)),
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          item.paymentMethod != null
                              ? Text(
                                  item.paymentMethod == "cash"
                                      ? "Tunai"
                                      : "E-Wallet",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )
                              : SizedBox(),
                          Text(
                            "${item.amount < 0 ? '-' : '+'} ${c.formatRupiah(item.amount.abs())}",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            item.status.toUpperCase(),
                            style: TextStyle(
                              color: color,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required IconData icon,
    required Color color,
    required String title,
    required String date,
    required String amount,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(title),
      subtitle: Text(date),
      trailing:
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
