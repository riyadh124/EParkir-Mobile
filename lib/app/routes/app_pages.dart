import 'package:get/get.dart';

import '../modules/ActiveTicket/bindings/active_ticket_binding.dart';
import '../modules/ActiveTicket/views/active_ticket_view.dart';
import '../modules/Dashboard/bindings/dashboard_binding.dart';
import '../modules/Dashboard/views/dashboard_view.dart';
import '../modules/DashboardPetugas/bindings/dashboard_petugas_binding.dart';
import '../modules/DashboardPetugas/views/dashboard_petugas_view.dart';
import '../modules/DashboardPetugasHistory/bindings/dashboard_petugas_history_binding.dart';
import '../modules/DashboardPetugasHistory/views/dashboard_petugas_history_view.dart';
import '../modules/DashboardPetugasHome/bindings/dashboard_petugas_home_binding.dart';
import '../modules/DashboardPetugasHome/views/dashboard_petugas_home_view.dart';
import '../modules/DashboardPetugasProfile/bindings/dashboard_petugas_profile_binding.dart';
import '../modules/DashboardPetugasProfile/views/dashboard_petugas_profile_view.dart';
import '../modules/History/bindings/history_binding.dart';
import '../modules/History/views/history_view.dart';
import '../modules/Login/bindings/login_binding.dart';
import '../modules/Login/views/login_view.dart';
import '../modules/Profil/bindings/profil_binding.dart';
import '../modules/Profil/views/profil_view.dart';
import '../modules/Register/bindings/register_binding.dart';
import '../modules/Register/views/register_view.dart';
import '../modules/SplashScreen/bindings/splash_screen_binding.dart';
import '../modules/SplashScreen/views/splash_screen_view.dart';
import '../modules/TopUp/bindings/top_up_binding.dart';
import '../modules/TopUp/views/top_up_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/scan/bindings/scan_binding.dart';
import '../modules/scan/views/scan_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: _Paths.PROFIL,
      page: () => ProfilView(),
      binding: ProfilBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.ACTIVE_TICKET,
      page: () => const ActiveTicketView(),
      binding: ActiveTicketBinding(),
    ),
    GetPage(
      name: _Paths.TOP_UP,
      page: () => TopUpView(),
      binding: TopUpBinding(),
    ),
    GetPage(
      name: _Paths.HISTORY,
      page: () => const HistoryView(),
      binding: HistoryBinding(),
    ),
    GetPage(
      name: _Paths.SCAN,
      page: () => ScanView(),
      binding: ScanBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_PETUGAS,
      page: () => const DashboardPetugasView(),
      binding: DashboardPetugasBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_PETUGAS_HOME,
      page: () => DashboardPetugasHomeView(),
      binding: DashboardPetugasHomeBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_PETUGAS_HISTORY,
      page: () => DashboardPetugasHistoryView(),
      binding: DashboardPetugasHistoryBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD_PETUGAS_PROFILE,
      page: () => DashboardPetugasProfileView(),
      binding: DashboardPetugasProfileBinding(),
    ),
  ];
}
