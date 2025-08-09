import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/dashboard_petugas_history_controller.dart';

class DashboardPetugasHistoryView
    extends GetView<DashboardPetugasHistoryController> {
  DashboardPetugasHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DashboardPetugasHistoryController());

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text("Riwayat Checkout"),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: Obx(() => ListView.builder(
            itemCount: c.checkoutLogs.length,
            itemBuilder: (ctx, i) {
              final item = c.checkoutLogs[i];
              return ListTile(
                leading: const Icon(Icons.local_parking),
                title: Text("Plat: ${item['vehicle_number']}"),
                subtitle: Text("Zona: ${item['zone']}"),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Rp ${item['total_payment']}"),
                    Text(item['payment_method'] == 'cash' ? "Tunai" : "Saldo",
                        style: TextStyle(
                          color: item['payment_method'] == 'cash'
                              ? Colors.orange
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
              );
            },
          )),
    );
  }
}
