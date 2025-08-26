class Car {
  final int? carId;
  final String model;
  final int year;
  final String color;

  Car({
    this.carId,
    required this.model,
    required this.year,
    required this.color,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      carId: json['CarId'] ?? json['carId'],
      model: json['Model'] ?? json['model'],
      year: (json['Year'] ?? json['year']) is int
          ? (json['Year'] ?? json['year'])
          : int.tryParse((json['Year'] ?? json['year']).toString()) ?? 0,
      color: json['Color'] ?? json['color'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CarId': carId,
      'Model': model,
      'Year': year,
      'Color': color,
    };
  }
}
