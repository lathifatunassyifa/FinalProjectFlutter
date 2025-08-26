import 'package:flutter/material.dart';

import '../models/car.dart';
import '../models/dealer.dart';
import '../models/guest.dart';
import '../models/testdrive.dart';
import '../services/api_service.dart';


class TestDriveProvider with ChangeNotifier {
  final ApiService _api = ApiService();

  /// State data
  List<Car> _cars = [];
  List<Dealer> _dealers = [];
  Guest? _guest;
  bool _isLoading = false;
  bool _isDealerLoading = false; // Tambahkan ini

  /// Getter
  List<Car> get cars => _cars;
  List<Dealer> get dealers => _dealers;
  Guest? get guest => _guest;
  bool get isLoading => _isLoading;
  bool get isDealerLoading => _isDealerLoading; // Tambahkan ini

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setDealerLoading(bool value) { // Tambahkan ini
    _isDealerLoading = value;
    notifyListeners();
  }

  /// Fetch all cars
  Future<void> fetchCars() async {
    _setLoading(true);
    try {
      _cars = await _api.getCars();
      debugPrint("Cars fetched: ${_cars.map((c) => c.model).toList()}");
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching cars: $e");
    }
    _setLoading(false);
  }

  /// Fetch dealers for given carId
  Future<void> fetchDealers(int carId) async {
    _setDealerLoading(true);
    try {
      debugPrint("Fetching dealers for carId: $carId");
      _dealers = await _api.getDealersByCar(carId);
      debugPrint("Dealers fetched: ${_dealers.map((d) => d.dealerName).toList()}");
      notifyListeners();
    } catch (e) {
      debugPrint("Error fetching dealers: $e");
      _dealers = []; // Reset dealers jika error
      notifyListeners();
    }
    _setDealerLoading(false);
  }

  /// Register guest
  Future<void> registerGuest(Guest g) async {
  try {
    _setLoading(true);
    final created = await _api.createGuest(g);
    if (created != null) {
      _guest = created;
    } else {
      debugPrint("Guest creation failed, response null");
    }
  } catch (e) {
    debugPrint("Error creating guest: $e");
  } finally {
    _setLoading(false);
  }
}


  /// Submit test drive
  Future<void> submitTestDrive(TestDrive td) async {
    _setLoading(true);
    try {
      await _api.createTestDrive(td);
      notifyListeners();
    } catch (e) {
      debugPrint("Error creating test drive: $e");
    }
    _setLoading(false);
  }
}

// ...existing code...
// Dealer class removed. Use Dealer from models/dealer.dart

class DealerCar {
  final int dealerCarId;
  final int dealerId;
  final int carId;
  final String? status;
  final String? receivedDate;

  DealerCar({
    required this.dealerCarId,
    required this.dealerId,
    required this.carId,
    this.status,
    this.receivedDate,
  });

  factory DealerCar.fromJson(Map<String, dynamic> json) {
    debugPrint("Parsing DealerCar: $json");
    return DealerCar(
      dealerCarId: json['dealerCarId'] ?? 0,
      dealerId: json['dealerId'] ?? 0,
      carId: json['carId'] ?? 0,
      status: json['status'],
      receivedDate: json['receivedDate'],
    );
  }
}

