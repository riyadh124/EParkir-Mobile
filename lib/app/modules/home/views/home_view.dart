import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});
  final HomeController c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (!c.isLatLongExist.value || c.currentPosition == null) {
          return const Center(
              child: CircularProgressIndicator(
            color: Colors.green,
          ));
        }

        return Stack(
          children: [
            FlutterMap(
              mapController: c.mapController,
              options: MapOptions(
                initialCenter: c.currentPosition!,
                initialZoom: 16,
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: c.currentPosition!,
                      width: 60,
                      height: 60,
                      child: const Icon(Icons.drive_eta,
                          color: Colors.green, size: 40),
                    ),
                    ...c.parkingSpots.map(
                      (spot) => Marker(
                        point: spot.position,
                        width: 50,
                        height: 50,
                        child: GestureDetector(
                          onTap: () => c.selectParking(spot),
                          child: const Icon(Icons.local_parking,
                              color: Colors.green, size: 36),
                        ),
                      ),
                    ),
                  ],
                ),
                PolylineLayer(
                  polylines: [
                    if (c.routePoints.length == 2)
                      Polyline(
                        points: c.routePoints,
                        strokeWidth: 4.0,
                        color: Colors.blue,
                      ),
                  ],
                ),
              ],
            ),

            // Tombol GPS kanan atas
            Positioned(
              top: 40,
              right: 16,
              child: FloatingActionButton.small(
                onPressed: () => c.resetFocus(),
                backgroundColor: Colors.white,
                child: const Icon(Icons.my_location, color: Colors.blue),
              ),
            ),

            // Tombol Reset Route kanan atas
            Positioned(
              top: 90,
              right: 16,
              child: FloatingActionButton.small(
                onPressed: () => c.resetRoute(),
                backgroundColor: Colors.white,
                child: const Icon(Icons.replay_outlined, color: Colors.blue),
              ),
            ),

            Positioned(
              top: 200,
              right: 16,
              child: Column(
                children: [
                  FloatingActionButton.small(
                    heroTag: "zoom-in",
                    onPressed: () => c.zoomIn(),
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.zoom_in, color: Colors.black),
                  ),
                  const SizedBox(height: 8),
                  FloatingActionButton.small(
                    heroTag: "zoom-out",
                    onPressed: () => c.zoomOut(),
                    backgroundColor: Colors.white,
                    child: const Icon(Icons.zoom_out, color: Colors.black),
                  ),
                ],
              ),
            ),

            // List location
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -3),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Tempat Parkir Terdekat",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 10),
                    c.isparkingSpotsLoading.value
                        ? const Center(
                            child:
                                CircularProgressIndicator(color: Colors.green))
                        : Column(
                            children: [
                              SizedBox(
                                height: 220,
                                child: Scrollbar(
                                  thumbVisibility: true,
                                  child: ListView(
                                    children: c.parkingSpots.map((spot) {
                                      bool isSelected =
                                          c.selectedParking.value?.name ==
                                              spot.name;
                                      return ListTile(
                                        tileColor: isSelected
                                            ? Colors.green.withOpacity(0.1)
                                            : null,
                                        leading: Text(
                                          spot.distance != null
                                              ? "${round(spot.distance!, decimals: 1)} KM"
                                              : "0 KM",
                                          style: const TextStyle(
                                              color: Colors.green,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        title: Text(spot.name),
                                        subtitle: Text(spot.address),
                                        trailing: isSelected
                                            ? const Icon(Icons.check_circle,
                                                color: Colors.green)
                                            : null,
                                        onTap: () => c.selectParking(spot),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),

                              // Tombol Google Maps
                              if (c.selectedParking.value != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 12),
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      final spot = c.selectedParking.value!;
                                      final url =
                                          'https://www.google.com/maps/search/?api=1&query=${spot.position.latitude},${spot.position.longitude}';
                                      launchUrl(Uri.parse(url));
                                    },
                                    icon: const Icon(Icons.map),
                                    label: const Text("Buka di Google Maps"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 24, vertical: 12),
                                    ),
                                  ),
                                )
                            ],
                          )
                  ],
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
