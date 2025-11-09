import 'dart:convert';
import 'package:http/http.dart' as http;

class EditDevice {
  final String baseUrl = 'https://api.restful-api.dev/objects';

  Future<List<dynamic>> getDevices() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal memuat data');
    }
  }

  //  POST
  Future<Map<String, dynamic>> addDevice(Map<String, dynamic> deviceData) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(deviceData),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal menambah device');
    }
  }

  //  PUT
  Future<Map<String, dynamic>> updateDevice(String id, Map<String, dynamic> deviceData) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(deviceData),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Gagal update device');
    }
  }

  //  DELETE
  Future<bool> deleteDevice(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception('Gagal menghapus device');
    }
  }
}
