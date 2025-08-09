import 'package:e_ticket_apps/app/modules/History/views/history_view.dart';
import 'package:e_ticket_apps/app/modules/Profil/views/profil_view.dart';
import 'package:e_ticket_apps/app/modules/home/views/home_view.dart';
import 'package:e_ticket_apps/app/modules/scan/views/scan_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  RxInt selectedIndex = 0.obs;
  List<Widget> pages = [
    HomeView(),
    ScanView(),
    ProfilView(),
  ];

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    // Initialize TabController
    tabController = TabController(length: pages.length, vsync: this);
    super.onInit();
  }

  @override
  void onClose() {
    // Dispose TabController when the controller is closed
    tabController.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
  }
}
