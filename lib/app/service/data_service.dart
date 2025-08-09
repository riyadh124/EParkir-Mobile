import 'dart:convert';
import 'package:e_ticket_apps/app/data/UserProfile.dart';
import 'package:e_ticket_apps/app/modules/Profil/controllers/profil_controller.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

GetStorage box = GetStorage();

const String baseUrl = 'https://deepskyblue-clam-224533.hostingersite.com/api';
var token = box.read('token');

Future<List<Map<String, dynamic>>> getNearbyParkingSpots({
  required double latitude,
  required double longitude,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/spots/nearby'),
    headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    },
    body: jsonEncode({
      'latitude': latitude,
      'longitude': longitude,
    }),
  );

  if (response.statusCode == 200) {
    final body = jsonDecode(response.body);
    return List<Map<String, dynamic>>.from(body['data']);
  } else {
    throw Exception('Gagal mengambil data: ${response.body}');
  }
}

Future<List<BalanceHistoryItem>> getBalanceHistory() async {
  final response = await http.get(
    Uri.parse(
        'https://deepskyblue-clam-224533.hostingersite.com/api/balance/history'), // sesuaikan IP
    headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final jsonBody = jsonDecode(response.body);
    List<dynamic> data = jsonBody['data'];
    return data.map((e) => BalanceHistoryItem.fromJson(e)).toList();
  } else {
    throw Exception('Gagal mengambil data riwayat saldo');
  }
}

Future<UserProfile> getUserProfile() async {
  final uri = Uri.parse(
      'https://deepskyblue-clam-224533.hostingersite.com/api/user/profile');

  final response = await http.get(
    uri,
    headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final body = jsonDecode(response.body);
    return UserProfile.fromJson(body['data']);
  } else {
    throw Exception("Gagal mengambil data user: ${response.body}");
  }
}
