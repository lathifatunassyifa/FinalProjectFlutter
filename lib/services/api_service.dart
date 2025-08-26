import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/car.dart';
import '../models/dealer.dart';
import '../models/dealer_car.dart';
import '../models/guest.dart';
import '../models/testdrive.dart';

class ApiService {
  static const String baseUrl = "http://172.17.143.1:5214/api";

  /// GET Cars
  Future<List<Car>> getCars() async {
    final res = await http.get(Uri.parse("$baseUrl/car"));
    if (res.statusCode == 200) {
      Iterable list = json.decode(res.body);
      return list.map((e) => Car.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load cars");
    }
  }

  /// GET Dealers (resolve via DealerCar)
  Future<List<Dealer>> getDealersByCar(int carId) async {
    // 1. Ambil DealerCar list
    final res = await http.get(Uri.parse("$baseUrl/dealercar/by-car/$carId"));
    if (res.statusCode != 200) {
      throw Exception("Failed to load dealer cars for carId $carId");
    }

    Iterable list = json.decode(res.body);
    final dealerCars = list.map((e) => DealerCar.fromJson(e)).toList();

    // 2. Untuk setiap dealerId, ambil detail dealer
    List<Dealer> dealers = [];
    for (var dc in dealerCars) {
      final dealerRes = await http.get(Uri.parse("$baseUrl/dealer/${dc.dealerId}"));
      if (dealerRes.statusCode == 200) {
        dealers.add(Dealer.fromJson(json.decode(dealerRes.body)));
      }
    }
    return dealers;
  }

  /// POST Guest
  Future<Guest?> createGuest(Guest g) async {
  final res = await http.post(
    Uri.parse("$baseUrl/guest"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "fullName": g.fullName,
      "phone": g.phone,
      "email": g.email,
      "notes": g.notes,
    }),
  );

  if (res.statusCode == 200 || res.statusCode == 201) {
    try {
      final data = jsonDecode(res.body);
      if (data is Map<String, dynamic>) {
        return Guest.fromJson(data);
      } else {
        print("Unexpected response: $data");
        return null;
      }
    } catch (e) {
      print("Error parsing guest: $e");
      return null;
    }
  } else {
    throw Exception("Failed to create guest: ${res.body}");
  }
}


  /// POST TestDrive
  Future<TestDrive> createTestDrive(TestDrive td) async {
    final res = await http.post(
      Uri.parse("$baseUrl/testdrive"),
      headers: {"Content-Type": "application/json"},
      body: json.encode(td.toJson()),
    );
    if (res.statusCode == 200 || res.statusCode == 201) {
      return TestDrive.fromJson(json.decode(res.body));
    } else {
      throw Exception("Failed to create test drive");
    }
  }
}


