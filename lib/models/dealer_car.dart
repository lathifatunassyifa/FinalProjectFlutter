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
    return DealerCar(
      dealerCarId: json['dealerCarId'] ?? 0,
      dealerId: json['dealerId'] ?? 0,
      carId: json['carId'] ?? 0,
      status: json['status'],
      receivedDate: json['receivedDate'],
    );
  }
}
