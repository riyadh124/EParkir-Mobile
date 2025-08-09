import 'package:e_ticket_apps/app/service/data_service.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class ParkingLocation {
  final String name;
  final LatLng position;
  final String address;
  final double? distance;

  ParkingLocation({
    required this.name,
    required this.position,
    required this.address,
    this.distance,
  });
}

class HomeController extends GetxController {
  //TODO: Implement HomeController
  final isLatLongExist = false.obs;
  final mapController = MapController();
  LatLng? currentPosition;

  RxBool isparkingSpotsLoading = false.obs;
  final parkingSpots = <ParkingLocation>[];

  @override
  void onInit() {
    super.onInit();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition();
    currentPosition = LatLng(position.latitude, position.longitude);
    isLatLongExist.value = true;

    print("${position.latitude},${position.longitude}");

    if (currentPosition != null) {
      loadNearbySpots();
    } else {
      currentPosition = LatLng(-1.2379267, 116.8528517);
      loadNearbySpots();
    }
    testAddress(currentPosition!);
    // Pindahkan map setelah build selesai
    Future.delayed(const Duration(milliseconds: 300), () {
      if (currentPosition != null) {
        mapController.move(currentPosition!, 17.0);
      }
    });
  }

  Future<String> getAddressFromLatLng(LatLng latLng) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latLng.latitude, latLng.longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return "${place.street}, ${place.locality}, ${place.administrativeArea}";
      }
      return "Address not found";
    } catch (e) {
      print("Error getting address: $e");
      return "Error retrieving address";
    }
  }

  void testAddress(LatLng coordinate) async {
    LatLng latlng = coordinate;
    final address = await getAddressFromLatLng(latlng);
    print("Address: $address");
  }

  Future<void> moveTo(LatLng position) async {
    mapController.move(position, 18.0);
  }

  final selectedParking = Rxn<ParkingLocation>();
  final routePoints = <LatLng>[].obs;

  void resetFocus() {
    if (currentPosition != null) {
      mapController.move(currentPosition!, 17.0);
      selectedParking.value = null;
    }
  }

  void resetRoute() {
    routePoints.clear(); // hilangkan rute jika ada
  }

  void selectParking(ParkingLocation spot) {
    selectedParking.value = spot;
    if (currentPosition == null) return;

    routePoints.value = [currentPosition!, spot.position];

    // Hitung center titik tengah antara dua lokasi
    final centerLat = (currentPosition!.latitude + spot.position.latitude) / 2;
    final centerLng =
        (currentPosition!.longitude + spot.position.longitude) / 2;
    final center = LatLng(centerLat, centerLng);

    // Hitung jarak untuk tentukan zoom (opsional disesuaikan)
    final distance = const Distance().as(
      LengthUnit.Meter,
      currentPosition!,
      spot.position,
    );

    // Semakin jauh, semakin kecil zoom-nya
    double zoom = 16;
    if (distance > 1000) {
      zoom = 13;
    } else if (distance > 500) {
      zoom = 14;
    } else if (distance > 200) {
      zoom = 15;
    }

    mapController.move(center, zoom);
  }

  var currentZoom = 16.0.obs;

  void zoomIn() {
    currentZoom.value += 1;
    mapController.move(mapController.camera.center, currentZoom.value);
  }

  void zoomOut() {
    currentZoom.value -= 1;
    mapController.move(mapController.camera.center, currentZoom.value);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void loadNearbySpots() async {
    isparkingSpotsLoading.value = true;

    try {
      final spots = await getNearbyParkingSpots(
        latitude: currentPosition!.latitude,
        longitude: currentPosition!.longitude,
      );

      for (var spot in spots) {
        print('${spot['name']} - ${spot['distance'].toStringAsFixed(2)} km');
        parkingSpots.add(
          ParkingLocation(
            name: spot['name'],
            position: LatLng(double.parse(spot['latitude']),
                double.parse(spot['longitude'])),
            address: spot['address'],
            distance: spot['distance'] != null ? spot['distance'] : null,
          ),
        );
      }

      isparkingSpotsLoading.value = false;
    } catch (e) {
      isparkingSpotsLoading.value = false;
      print('Error: $e');
    }
  }
}
