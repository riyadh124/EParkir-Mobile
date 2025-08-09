import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../controllers/scan_controller.dart';
import 'package:intl/intl.dart';

class ScanView extends GetView<ScanController> {
  ScanView({super.key});
  final ScanController c = Get.put(ScanController());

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Parkir Keluar"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Obx(() {
        final ticket = c.activeParking.value;

        if (ticket == null) {
          return RefreshIndicator(
            onRefresh: () async {
              await c.fetchUserBalance();
              await c.fetchActiveParking();
            },
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 80),
                const Text(
                  "Belum ada parkir aktif saat ini",
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Navigasi ke halaman scan QR masuk
                      // c.scanEntryQr(); // jika tersedia
                      c.startScanQR(context);
                    },
                    icon: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "Scan Barcode Pintu Masuk",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: RefreshIndicator(
            onRefresh: () async {
              await c.fetchUserBalance();
              await c.fetchActiveParking();
            },
            child: ListView(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Tunjukkan QR ini ke petugas saat keluar parkir",
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // QR Code
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 10,
                            color: Colors.black12,
                            offset: Offset(0, 4),
                          )
                        ],
                      ),
                      child: QrImageView(
                        data: ticket.ticketId,
                        version: QrVersions.auto,
                        size: 200.0,
                      ), 
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Info zona
                Text("Zone ${ticket.zone}",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green)),
                const SizedBox(height: 8),
                Text(ticket.location,
                    style:
                        const TextStyle(fontSize: 16, color: Colors.black54)),

                const SizedBox(height: 24),

                // Info pembayaran
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Jam Masuk"),
                          Text(formatTime(ticket.checkIn)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Jam Keluar"),
                          Text(formatTime(ticket.now)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Durasi Parkir"),
                          Text("${ticket.durationHours} jam"),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Total Bayar",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.black)),
                          Text("Rp ${ticket.totalPayment}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.green)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Obx(() {
                        if (c.userBalance.value < ticket.totalPayment) {
                          return const Text(
                            "⚠️ Saldo Anda tidak cukup untuk membayar parkir, harap topup saldo atau membayar tunai di loket petugas.",
                            style: TextStyle(
                                color: Colors.red, fontWeight: FontWeight.bold),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                // OutlinedButton.icon(
                //   onPressed: () {
                //     // Navigasi ke kamera
                //   },
                //   icon: const Icon(Icons.camera_alt_outlined),
                //   label: const Text("Ambil Foto Lokasi"),
                //   style: OutlinedButton.styleFrom(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 24, vertical: 14),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     foregroundColor: Colors.green,
                //   ),
                // )
              ],
            ),
          ),
        );
      }),
    );
  }
}
