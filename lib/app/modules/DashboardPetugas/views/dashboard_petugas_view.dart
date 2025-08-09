import 'package:e_ticket_apps/app/modules/DashboardPetugasHistory/views/dashboard_petugas_history_view.dart';
import 'package:e_ticket_apps/app/modules/DashboardPetugasHome/views/dashboard_petugas_home_view.dart';
import 'package:e_ticket_apps/app/modules/DashboardPetugasProfile/views/dashboard_petugas_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_petugas_controller.dart';

class DashboardPetugasView extends GetView<DashboardPetugasController> {
  const DashboardPetugasView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DashboardPetugasController());

    return Obx(() => Scaffold(
          body: IndexedStack(
            index: c.tabIndex.value,
            children: [
              DashboardPetugasHomeView(),
              DashboardPetugasHistoryView(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.white,
            currentIndex: c.tabIndex.value,
            onTap: (index) => c.tabIndex.value = index,
            selectedItemColor: Colors.green.shade700,
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard), label: 'Dashboard'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.list_alt), label: 'Riwayat'),
            ],
          ),
        ));
  }
}
