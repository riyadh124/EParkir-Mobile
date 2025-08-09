import 'package:get/get.dart';

import '../controllers/active_ticket_controller.dart';

class ActiveTicketBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ActiveTicketController>(
      () => ActiveTicketController(),
    );
  }
}
