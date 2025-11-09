import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/device_model.dart';

class DeviceViewModel extends ChangeNotifier {
  List<DeviceModel> _devices = [];
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<DeviceModel> get devices => _devices;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // API endpoint
  static const String apiUrl = 'https://api.restful-api.dev/objects';

  // Fetch devices from API
  Future<void> fetchDevices() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        _devices = jsonData.map((json) =>
            DeviceModel.fromJson(json)).toList();
        _errorMessage = null;
      } else {
        _errorMessage = 'Failed to load devices. Status code:${response.statusCode}';
        _devices = [];
      }
    } catch (e) {
      _errorMessage = 'Error fetching devices: $e';
      _devices = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Refresh devices
  Future<void> refreshDevices() async {
    await fetchDevices();
  }

  // Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}