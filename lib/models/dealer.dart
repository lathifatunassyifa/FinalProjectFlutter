class Dealer {
  final int dealerId;
  final String? dealerName;

  Dealer({
    required this.dealerId,
    this.dealerName,
  });

  factory Dealer.fromJson(Map<String, dynamic> json) {
    return Dealer(
      dealerId: json['dealerId'] is int
          ? json['dealerId']
          : (json['dealerId'] ?? 0), // default ke 0 jika null
      dealerName: json['dealerName'],
    );
  }
}