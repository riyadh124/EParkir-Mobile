import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/active_ticket_controller.dart';

class ActiveTicketView extends GetView<ActiveTicketController> {
  const ActiveTicketView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ActiveTicketView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ActiveTicketView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
