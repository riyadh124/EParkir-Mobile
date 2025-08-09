import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = 'https://deepskyblue-clam-224533.hostingersite.com/api';

Future<Map<String, dynamic>> registerUser({
  required String name,
  required String email,
  required String password,
  required String vehicleNumber,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/register'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'name': name,
      'email': email,
      'password': password,
      'vehicle_number': vehicleNumber,
    }),
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    return jsonDecode(response.body);
  }
}

Future<Map<String, dynamic>> loginUser({
  required String email,
  required String password,
}) async {
  final response = await http.post(
    Uri.parse('$baseUrl/login'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'email': email,
      'password': password,
    }),
  );

  print("response Login body: ${response.body}");

  if (response.statusCode == 200) {
    return jsonDecode(response.body); // contains user + token
  } else {
    return jsonDecode(response.body); // contains user + token
  }
}
